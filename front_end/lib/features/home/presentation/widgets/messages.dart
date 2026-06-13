// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:ta3arof/core/services/message_manager.dart';
// import 'package:ta3arof/shared/widgets/animation.dart';

// class Messages extends StatefulWidget {
//   const Messages({super.key});

//   @override
//   State<Messages> createState() => _MessagesState();
// }

// class _MessagesState extends State<Messages> {
//   final List<String> messages = [
//     'خدمات الباقة المميزة مجانية لفنرة محدودة',
//     'قم بتوثيق حسابك لزيادة الموثوقية',
//     'premium'
//         ' استمتع بمزايا حصرية مع ',
//   ];

//   int selectedIndex = 0;
//   Timer? _timer;
//   bool isWidgetVisible = false;

//   @override
//   void initState() {
//     super.initState();
//     _startTimer();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       _maybeShowMessageFirstTime();
//     });
//   }

//   Future<void> _maybeShowMessageFirstTime() async {
//     if (await MessageManager.canShowDialog()) {
//       setState(() {
//         isWidgetVisible = true;
//       });
//     }
//   }

//   void _startTimer() {
//     _timer = Timer.periodic(const Duration(seconds: 15), (timer) {
//       if (!mounted) return;
//       selectedIndex++;
//       if (selectedIndex == messages.length) {
//         selectedIndex = 0;
//       }
//       setState(() {});
//     });
//   }

//   @override
//   void dispose() {
//     _timer?.cancel();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     return Visibility(
//       visible: isWidgetVisible,
//       child: Container(
//         width: double.infinity,
//         padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
//         color: theme.primaryColor,
//         child: Row(
//           children: [
//             const Spacer(),
//             FadeInUp(
//               key: GlobalKey(),
//               child: Text(
//                 messages[selectedIndex],
//                 style: theme.textTheme.bodySmall?.copyWith(color: Colors.white),
//               ),
//             ),
//             const Spacer(),
//             GestureDetector(
//               onTap: () {
//                 setState(() => isWidgetVisible = false);
//                 MessageManager.markDialogUnShown();
//               },
//               child: const Icon(Icons.close, color: Colors.white, size: 16),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
