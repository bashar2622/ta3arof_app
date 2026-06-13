import 'package:flutter/material.dart';
import 'package:ta3arof/core/constantse/api_end_points.dart';
import 'package:ta3arof/core/services/dependency_injection_service.dart';
import 'package:ta3arof/core/services/queue/queue_service.dart';
import 'package:ta3arof/core/utils/api/api_consumer.dart';
import 'package:ta3arof/core/utils/function/functions.dart';
import 'package:ta3arof/data/models/api_response_model.dart';
import 'package:ta3arof/features/notifiication/data/model/request_model.dart';
import 'package:ta3arof/features/notifiication/presentation/widget/shimmer.dart';
import 'package:ta3arof/shared/widgets/custom_button.dart';
import 'package:ta3arof/shared/widgets/cutom_empty_data.dart';

class Request extends StatefulWidget {
  const Request({super.key});

  @override
  State<Request> createState() => _RequestState();
}

class _RequestState extends State<Request> {
  final apiConsumer = sl<ApiConsumer>();
  @override
  void initState() {
    super.initState();
    getRequests();
  }

  Future<ApiResponse<List<RequestModel>>> getRequests() async {
    final response = await apiConsumer.get(EndPoint.userRequests);

    final data = ApiResponse<List<RequestModel>>.fromJson(
      response,
      (json) => (json as List).map((e) => RequestModel.fromJson(e)).toList(),
    );

    return data;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "طلبات التعارف",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: FutureBuilder(
          future: getRequests(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return NotificationShimmer();
            } else if (snapshot.connectionState == ConnectionState.done) {
              return ListView.builder(
                itemBuilder: (context, index) {
                  final request = snapshot.data!.data![index];
                  return RequestTile(
                    request: request,
                    name: request.sender!.name!,
                    image: request.sender!.avatar!,
                    time: Functions.formatTime(request.createdAt),
                  );
                },
                itemCount: snapshot.data!.data!.length,
              );
            }
            return CustomEmptyData(title: 'طلبات تعارف');
          },
        ),
      ),
    );
  }
}

class RequestTile extends StatelessWidget {
  final String name;
  final String image;
  final String time;
  final RequestModel request;

  const RequestTile({
    super.key,
    required this.name,
    required this.image,
    required this.time,
    required this.request,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          //    BoxShadow(color: Colors.black.withOpacity(.05), blurRadius: 10),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              /// Avatar
              CircleAvatar(
                radius: 26,
                backgroundImage: NetworkImage('${EndPoint.images}$image'),
              ),

              const SizedBox(width: 12),

              /// Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                      text: TextSpan(
                        style: const TextStyle(color: Colors.black),
                        children: [
                          TextSpan(text: 'قام $name بإرسال طلب تعارف لك'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      time,
                      style: TextStyle(color: Colors.grey[600], fontSize: 12),
                    ),
                  ],
                ),
              ),

              /// Action icon
            ],
          ),

          request.status == 'accepted'
              ? Text(
                  'قمت بقبول طلب التعارف ',
                  style: TextStyle(color: Colors.grey[600], fontSize: 12),
                )
              : request.status == 'blocked'
              ? Text(
                  'قمت برفض طلب التعارف ',
                  style: TextStyle(color: Colors.grey[600], fontSize: 12),
                )
              : Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Expanded(
                        child: CustomButton(
                          label: 'قبول',
                          onPressed: () {
                            sl<SyncService>().addTask(
                              request.id.toString(),
                              EndPoint.responseTa3arofRequest,
                              'POST',
                              {
                                'action': 'accepted',
                                'sender_id': request.sender!.id,
                              },
                            );
                            //'accepted', 'blocked'
                          },
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: CustomButton(
                          label: 'رفض',
                          onPressed: () {
                            sl<SyncService>().addTask(
                              request.id.toString(),
                              EndPoint.responseTa3arofRequest,
                              'POST',
                              {
                                'action': 'blocked',
                                'sender_id': request.reciever.id,
                              },
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
        ],
      ),
    );
  }
}
