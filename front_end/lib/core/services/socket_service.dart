import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:dart_pusher_channels/dart_pusher_channels.dart';
import 'package:ta3arof/core/constantse/api_end_points.dart';
import 'package:ta3arof/core/services/dependency_injection_service.dart';
import 'package:ta3arof/core/utils/storage/hive_token_storage.dart';

class LaravelEchoService extends ChangeNotifier {
  static final LaravelEchoService _instance = LaravelEchoService._internal();
  factory LaravelEchoService() => _instance;
  LaravelEchoService._internal();

  final Logger _logger = Logger();
  PusherChannelsClient? client;
  PresenceChannel? presenceChannel;

  // Global state for user statuses
  ValueNotifier<Map<int, Map<String, dynamic>>> usersStatus = ValueNotifier({});

  void connect() {
    if (client != null) return;

    // Note: Using 192.168.1.110 for ADB reverse compatibility
    final options = PusherChannelsOptions.fromHost(
      scheme: 'ws',
      host: EndPoint.ipv4,
      port: 8080,
      key: 'i2lzxk1v0zf4b1faqvnn',
      shouldSupplyMetadataQueries: true,
    );

    client = PusherChannelsClient.websocket(
      options: options,
      connectionErrorHandler: (exception, trace, refresh) {
        _logger.e("Socket Error: $exception");
      },
    );

    final String? token = sl<HiveStorageService>().readAccessToken;
    client!.connect();

    client!.lifecycleStream.listen((event) {
      _logger.i('Socket State: $event');

      if (event == PusherChannelsClientLifeCycleState.establishedConnection) {
        _setupPresenceChannel(token);
      }
    });
  }

  void _setupPresenceChannel(String? token) {
    try {
      presenceChannel = client!.presenceChannel(
        'presence-users-status',
        authorizationDelegate:
            EndpointAuthorizableChannelTokenAuthorizationDelegate.forPresenceChannel(
              authorizationEndpoint: Uri.parse(EndPoint.broadcast),
              headers: {
                'Authorization': 'Bearer $token',
                'Accept': 'application/json',
                'Content-Type': 'application/json',
              },
            ),
      );

      presenceChannel!.subscribe();

      // Handle Initial Subscription Success
      presenceChannel!.whenSubscriptionSucceeded().listen((_) {
        _logger.i("Presence Channel Subscribed Successfully");
        final membersMap = presenceChannel!.state?.members?.getAsMap();

        if (membersMap != null) {
          membersMap.forEach((String userId, dynamic info) {
            _updateLocalUserStatus(userId, true);
          });
        }
      });

      // Handle Member Joined
      presenceChannel!.whenMemberAdded().listen((member) {
        _logger.i("Member Joined: ${member.userId}");
        _updateLocalUserStatus(member.userId, true);
      });

      presenceChannel!.whenMemberRemoved().listen((member) {
        // محاولة استخراج الـ ID بمرونة أكبر
        final String? idToParse =
            member.userId ?? member.rootObject['user_id']?.toString();

        if (idToParse != null) {
          _logger.w("Member Left: $idToParse");
          _updateLocalUserStatus(idToParse, false);
        } else {
          // إذا كان لا يزال null، اطبع الـ object بالكامل لنعرف مكانه
          _logger.e(
            "Failed to get userId from member object: ${member.rootObject}",
          );
        }
      });

      // Handle Custom Event: UserStatusChanged (from Laravel Event broadcastAs)
      presenceChannel!.bind('UserStatusChanged').listen((event) {
        _logger.d("Status Event Received: ${event.data}");
        handleEvent(event.data);
      });
    } catch (e) {
      _logger.e("Error setting up presence channel: $e");
    }
  }

  void handleEvent(dynamic eventData) {
    final Map<String, dynamic> jsonData = eventData is String
        ? jsonDecode(eventData)
        : Map<String, dynamic>.from(eventData);

    final userId = jsonData['userId'] ?? jsonData['user_id'];
    final isOnline = jsonData['isOnline'] ?? jsonData['is_online'] ?? false;

    // استلام النص الجاهز "منذ دقيقتين" من السيرفر
    final lastSeen =
        jsonData['lastSeen'] ?? jsonData['last_seen'] ?? "منذ فترة";

    if (userId != null) {
      _updateLocalUserStatus(userId, isOnline, lastSeen: lastSeen);
    }
  }

  void _updateLocalUserStatus(
    dynamic userId,
    bool isOnline, {
    dynamic lastSeen,
  }) {
    final int parsedId = int.tryParse(userId.toString()) ?? 0;
    if (parsedId == 0) return;

    final currentMap = Map<int, Map<String, dynamic>>.from(usersStatus.value);

    // التأكد من بناء الخريطة كاملة
    currentMap[parsedId] = {
      'isOnline': isOnline,
      'lastSeen': isOnline ? "نشط الآن" : (lastSeen ?? "غير متصل"),
    };

    usersStatus.value = currentMap;
  }

  void disconnect() {
    client?.disconnect();
    client = null;
    presenceChannel = null;
    _logger.w("Socket Disconnected Manually");
  }

  // أضف هذه الدالة داخل كلاس LaravelEchoService
  PrivateChannel? subscribeToChat(
    int connectionId,
    String eventName,
    Function(dynamic) onMessageReceived,
  ) {
    if (client == null) return null;

    final String? token = sl<HiveStorageService>().readAccessToken;

    // تأكد من الـ prefix "private-" إذا كان لارافيل يستخدم PrivateChannel
    final String channelName = 'private-chat.$connectionId';

    final chatChannel = client!.privateChannel(
      channelName,
      authorizationDelegate:
          EndpointAuthorizableChannelTokenAuthorizationDelegate.forPrivateChannel(
            authorizationEndpoint: Uri.parse(EndPoint.broadcast),
            headers: {
              'Authorization': 'Bearer $token',
              'Accept': 'application/json',
            },
          ),
    );

    chatChannel.subscribe();

    //bind هنا هي التي تجعلنا نستقبل الرسالة
    chatChannel.bind(eventName).listen((event) {
      _logger.i("New message received from socket on channel: $channelName");
      onMessageReceived(event.data);
    });

    return chatChannel;
  }
}
