import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:ta3arof/features/network/network_cubit.dart';
import 'package:ta3arof/shared/extensions/context.dart';
import 'package:ta3arof/shared/widgets/animation.dart';

// class ConnectivityBanner extends StatelessWidget {
//   final bool isOffline;
//   final Widget child;

//   const ConnectivityBanner({
//     super.key,
//     required this.isOffline,
//     required this.child,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: [
//         child, // واجهة التطبيق الأصلية
//         if (isOffline)
//           Positioned(
//             top: MediaQuery.of(context).padding.top, // تحت الـ Notch تماماً
//             left: 20,
//             right: 20,
//             child: SlideFromLeft(
//               // استخدم الـ Animation اللي عندك
//               child: Material(
//                 elevation: 4,
//                 borderRadius: BorderRadius.circular(20),
//                 color: Colors.red.shade400,
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(
//                     vertical: 8,
//                     horizontal: 16,
//                   ),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       const Icon(Icons.wifi_off, color: Colors.white, size: 18),
//                       const SizedBox(width: 10),
//                       Text(
//                         "أنت تعمل بدون اتصال",
//                         style: context.theme.textTheme.bodyMedium?.copyWith(
//                           color: Colors.white,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ),
//       ],
//     );
//   }
// }

class OfflineBanner extends StatelessWidget {
  const OfflineBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: FadeInUp(
        duration: Duration(milliseconds: 1500),

        // duration: const Duration(milliseconds: 3000),
        // curve: Curves.easeInOut,
        child: SingleChildScrollView(
          // لمنع الـ Overflow أثناء حركة الـ Height
          child: Container(
            color: Colors.orange.shade400,
            height: 35, // يفتح ويغلق بنعومة
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.wifi_off_rounded,
                  size: context.appScale.icon(16),
                  color: Colors.white,
                ),
                const SizedBox(width: 8),
                Text(
                  "أنت تعمل حالياً بدون اتصال",
                  style: context.theme.textTheme.bodySmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
