// import 'dart:ui';

// import 'package:flutter/material.dart';
// import 'package:logger/logger.dart';
// import 'package:ta3arof/core/constantse/api_end_points.dart';
// import 'package:ta3arof/core/services/dependency_injection_service.dart';
// import 'package:ta3arof/core/utils/api/api_consumer.dart';
// import 'package:ta3arof/features/profile/data/models/visit_model.dart';

// class ProfileVisitorsScreen extends StatefulWidget {
//   const ProfileVisitorsScreen({super.key});

//   @override
//   State<ProfileVisitorsScreen> createState() => _ProfileVisitorsScreenState();
// }

// class _ProfileVisitorsScreenState extends State<ProfileVisitorsScreen> {

//   void removeVisitor(int index) {
//     final removed = visitors[index];

//     setState(() {
//       visitors.removeAt(index);
//     });

//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text("تمت إزالة ${removed.name}"),

//         action: SnackBarAction(
//           label: "تراجع",
//           onPressed: () {
//             setState(() {
//               visitors.insert(index, removed);
//             });
//           },
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xffF7F8FC),

//       appBar: AppBar(
//         elevation: 0,
//         backgroundColor: Colors.transparent,
//         centerTitle: true,
//         title: const Text(
//           "زوار بروفايلي",
//           style: TextStyle(fontWeight: FontWeight.bold),
//         ),
//       ),

//       body: visitors.isEmpty
//           ? _buildEmpty()
//           : ListView.builder(
//               padding: const EdgeInsets.all(16),

//               itemCount: visitors.length,

//               itemBuilder: (context, index) {
//                 final visit = visitors[index];

//                 return Dismissible(
//                   key: ValueKey(visit.id),

//                   direction: DismissDirection.endToStart,

//                   background: Container(
//                     margin: const EdgeInsets.only(bottom: 15),

//                     decoration: BoxDecoration(
//                       color: Colors.redAccent,
//                       borderRadius: BorderRadius.circular(24),
//                     ),

//                     alignment: Alignment.centerRight,

//                     padding: const EdgeInsets.symmetric(horizontal: 25),

//                     child: const Icon(
//                       Icons.delete_outline,
//                       color: Colors.white,
//                     ),
//                   ),

//                   onDismissed: (_) {
//                     removeVisitor(index);
//                   },

//                   child: Container(
//                     margin: const EdgeInsets.only(bottom: 15),

//                     decoration: BoxDecoration(
//                       color: Colors.white,

//                       borderRadius: BorderRadius.circular(24),

//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.black.withValues(alpha: 0.04),
//                           blurRadius: 15,
//                           offset: const Offset(0, 5),
//                         ),
//                       ],
//                     ),

//                     child: ListTile(
//                       contentPadding: const EdgeInsets.all(14),

//                       leading: Stack(
//                         alignment: Alignment.center,

//                         children: [
//                           Container(
//                             width: 62,
//                             height: 62,

//                             decoration: BoxDecoration(
//                               shape: BoxShape.circle,

//                               gradient: visit.isBlurred
//                                   ? null
//                                   : const LinearGradient(
//                                       colors: [
//                                         Color(0xff7F7FD5),
//                                         Color(0xff86A8E7),
//                                       ],
//                                     ),
//                             ),
//                           ),

//                           Hero(
//                             tag: visit.id,

//                             child: ClipRRect(
//                               borderRadius: BorderRadius.circular(100),

//                               child: visit.isBlurred
//                                   ? Stack(
//                                       alignment: Alignment.center,

//                                       children: [
//                                         Image.network(
//                                           EndPoint.images + visit.image,

//                                           width: 55,
//                                           height: 55,
//                                           fit: BoxFit.cover,
//                                         ),

//                                         BackdropFilter(
//                                           filter: ImageFilter.blur(
//                                             sigmaX: 8,
//                                             sigmaY: 8,
//                                           ),

//                                           child: Container(
//                                             width: 55,
//                                             height: 55,
//                                             color: Colors.black.withValues(
//                                               alpha: 0.1,
//                                             ),
//                                           ),
//                                         ),

//                                         const Icon(
//                                           Icons.lock,
//                                           color: Colors.white,
//                                         ),
//                                       ],
//                                     )
//                                   : Image.network(
//                                       EndPoint.images + visit.image,

//                                       width: 55,
//                                       height: 55,
//                                       fit: BoxFit.cover,
//                                     ),
//                             ),
//                           ),
//                         ],
//                       ),

//                       title: Row(
//                         children: [
//                           Expanded(
//                             child: Text(
//                               visit.name,

//                               style: TextStyle(
//                                 fontWeight: FontWeight.bold,

//                                 fontSize: 16,

//                                 color: visit.isBlurred
//                                     ? Colors.grey
//                                     : Colors.black,
//                               ),
//                             ),
//                           ),

//                           Container(
//                             padding: const EdgeInsets.symmetric(
//                               horizontal: 10,
//                               vertical: 5,
//                             ),

//                             decoration: BoxDecoration(
//                               color: Colors.grey.shade100,
//                               borderRadius: BorderRadius.circular(30),
//                             ),

//                             child: Text(
//                               visit.time,

//                               style: TextStyle(
//                                 fontSize: 11,
//                                 color: Colors.grey[600],
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),

//                       subtitle: Padding(
//                         padding: const EdgeInsets.only(top: 8),

//                         child: Text(
//                           visit.isBlurred
//                               ? "اشترك لرؤية هذا الزائر"
//                               : "قام بزيارة ملفك الشخصي",

//                           style: TextStyle(
//                             color: Colors.grey[600],
//                             height: 1.4,
//                           ),
//                         ),
//                       ),

//                       trailing: visit.isBlurred
//                           ? Container(
//                               padding: const EdgeInsets.all(8),

//                               decoration: BoxDecoration(
//                                 color: Colors.amber.withValues(alpha: 0.15),

//                                 shape: BoxShape.circle,
//                               ),

//                               child: const Icon(
//                                 Icons.workspace_premium,
//                                 color: Colors.amber,
//                               ),
//                             )
//                           : const Icon(Icons.arrow_forward_ios, size: 16),

//                       onTap: () {
//                         if (visit.isBlurred) {
//                           // premium dialog
//                         } else {
//                           // open profile
//                         }
//                       },
//                     ),
//                   ),
//                 );
//               },
//             ),
//     );
//   }

import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:ta3arof/core/constantse/api_end_points.dart';
import 'package:ta3arof/core/services/dependency_injection_service.dart';
import 'package:ta3arof/core/utils/api/api_consumer.dart';
import 'package:ta3arof/features/profile/data/models/visit_model.dart';

class ProfileVisitorsScreen extends StatefulWidget {
  const ProfileVisitorsScreen({super.key});

  @override
  State<ProfileVisitorsScreen> createState() => _ProfileVisitorsScreenState();

  static void _showPremiumBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(34)),
          ),
          child: Stack(
            children: [
              /// BG
              Positioned.fill(
                child: Opacity(
                  opacity: .05,
                  child: Image.network(
                    "https://images.unsplash.com/photo-1517841905240-472988babdf9",
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Container(
                      width: 70,
                      height: 6,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(100),
                      ),
                    ),

                    const SizedBox(height: 28),

                    Container(
                          //width: 95,
                          // height: 95,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              colors: [
                                Colors.deepPurple,
                                Colors.purpleAccent.shade100,
                              ],
                            ),
                          ),
                          child: const Icon(
                            Icons.workspace_premium,
                            color: Colors.white,
                            size: 50,
                          ),
                        )
                        .animate(onPlay: (c) => c.repeat())
                        .shimmer(duration: 2.seconds),

                    const SizedBox(height: 24),

                    const Text(
                      "✨ افتح من أعجب بك",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 14),

                    const Text(
                      "شاهد جميع الزوار والإعجابات بدون تشويش واستمتع بتجربة كاملة 🔥",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey, height: 1.6),
                    ),

                    const SizedBox(height: 30),

                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: const Color(0xffF6F3FF),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        children: const [
                          Row(
                            children: [
                              Icon(
                                Icons.check_circle,
                                color: Colors.deepPurple,
                              ),
                              SizedBox(width: 10),
                              Text("رؤية كل من زار ملفك"),
                            ],
                          ),
                          SizedBox(height: 14),
                          Row(
                            children: [
                              Icon(
                                Icons.check_circle,
                                color: Colors.deepPurple,
                              ),
                              SizedBox(width: 10),
                              Text("فتح جميع الإعجابات"),
                            ],
                          ),
                          SizedBox(height: 14),
                          Row(
                            children: [
                              Icon(
                                Icons.check_circle,
                                color: Colors.deepPurple,
                              ),
                              SizedBox(width: 10),
                              Text("أولوية الظهور في البحث"),
                            ],
                          ),
                        ],
                      ),
                    ),

                    SizedBox(
                      width: double.infinity,
                      child: Column(
                        children: [
                          /// 🚀 PREMIUM
                          SizedBox(
                            width: double.infinity,
                            height: 56,
                            child: ElevatedButton(
                              onPressed: () {
                                // open premium page
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.deepPurple,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(18),
                                ),
                              ),
                              child: const Text(
                                "🚀 الترقية الآن",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 14),

                          /// 💰 UNLOCK WITH COINS
                          SizedBox(
                            width: double.infinity,
                            height: 56,
                            child: OutlinedButton.icon(
                              onPressed: () {
                                // unlock with 15 coins
                              },
                              icon: const Text(
                                "🪙",
                                style: TextStyle(fontSize: 20),
                              ),
                              label: const Text(
                                "فتح هذا الشخص مقابل 15 عملة",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.orange,
                                side: BorderSide(
                                  color: Colors.orange.withValues(alpha: .4),
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(18),
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 14),

                          /// 🎥 WATCH AD
                          SizedBox(
                            width: double.infinity,
                            height: 56,
                            child: TextButton.icon(
                              onPressed: () {
                                // show rewarded ad
                              },
                              icon: const Icon(
                                Icons.play_circle_fill_rounded,
                                color: Colors.green,
                              ),
                              label: const Text(
                                "🎥 مشاهدة إعلان وفتح مجاني",
                                style: TextStyle(
                                  color: Colors.green,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                              style: TextButton.styleFrom(
                                backgroundColor: Colors.green.withValues(
                                  alpha: .08,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(18),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ).animate().slideY(begin: 1, duration: 500.ms);
      },
    );
  }
}

class _ProfileVisitorsScreenState extends State<ProfileVisitorsScreen> {
  List<VisitModel> visitors = [];

  @override
  void initState() {
    super.initState();
    loadVisitors();
  }

  Future<List<VisitModel>> _fetchWhoVisitedMe() async {
    final response = await sl<ApiConsumer>().get(EndPoint.whoVisiteMme);
    final result = VisitedScreenResponse.fromJson(response);
    return result.data;
  }

  Future<void> loadVisitors() async {
    final data = await _fetchWhoVisitedMe();

    setState(() {
      visitors = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8F9FD),

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          "👀 زوار بروفايلي",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),

      body: visitors.isEmpty
          ? _buildEmpty()
          : Column(
              children: [
                /// HEADER
                Container(
                  margin: const EdgeInsets.all(16),
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    gradient: const LinearGradient(
                      colors: [Color(0xff7B61FF), Color(0xff5B3DF5)],
                    ),
                  ),
                  child: Row(
                    children: [
                      const CircleAvatar(
                        radius: 28,
                        backgroundColor: Colors.white24,
                        child: Icon(
                          Icons.remove_red_eye_rounded,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),

                      const SizedBox(width: 14),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "🔥 ${visitors.length} شخص شاهد ملفك",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              "افتح البريميوم لرؤية جميع الزوار",
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ).animate().fadeIn().slideY(begin: -.2),

                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: visitors.length,
                    itemBuilder: (context, index) {
                      final visit = visitors[index];

                      return GestureDetector(
                        onTap: () {
                          if (visit.isBlurred) {
                            ProfileVisitorsScreen._showPremiumBottomSheet(
                              context,
                            );
                          }
                        },
                        child:
                            AnimatedContainer(
                                  duration: 400.ms,
                                  margin: const EdgeInsets.only(bottom: 14),
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(22),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withValues(
                                          alpha: .04,
                                        ),
                                        blurRadius: 10,
                                        offset: const Offset(0, 5),
                                      ),
                                    ],
                                  ),
                                  child: Row(
                                    children: [
                                      /// IMAGE
                                      Stack(
                                        alignment: Alignment.center,
                                        children: [
                                          ClipRRect(
                                            borderRadius: BorderRadius.circular(
                                              18,
                                            ),
                                            child: Image.network(
                                              EndPoint.images + visit.image,
                                              width: 72,
                                              height: 72,
                                              fit: BoxFit.cover,
                                            ),
                                          ),

                                          if (visit.isBlurred)
                                            Positioned.fill(
                                              child: ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(18),
                                                child: BackdropFilter(
                                                  filter: ImageFilter.blur(
                                                    sigmaX: 8,
                                                    sigmaY: 8,
                                                  ),
                                                  child: Container(
                                                    color: Colors.black
                                                        .withValues(alpha: .08),
                                                  ),
                                                ),
                                              ),
                                            ),

                                          if (visit.isBlurred)
                                            Container(
                                              width: 32,
                                              height: 32,
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius:
                                                    BorderRadius.circular(100),
                                              ),
                                              child: const Icon(
                                                Icons.lock,
                                                size: 18,
                                                color: Colors.deepPurple,
                                              ),
                                            ),
                                        ],
                                      ),

                                      const SizedBox(width: 14),

                                      /// TEXT
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              visit.isBlurred
                                                  ? "شخص ما زار حسابك 👀"
                                                  : visit.name,
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 16,
                                                color: visit.isBlurred
                                                    ? Colors.grey
                                                    : Colors.black,
                                              ),
                                            ),

                                            const SizedBox(height: 6),

                                            Text(
                                              visit.time,
                                              style: const TextStyle(
                                                color: Colors.grey,
                                                fontSize: 12,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),

                                      visit.isBlurred
                                          ? Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 12,
                                                    vertical: 8,
                                                  ),
                                              decoration: BoxDecoration(
                                                color: Colors.deepPurple
                                                    .withValues(alpha: .1),
                                                borderRadius:
                                                    BorderRadius.circular(100),
                                              ),
                                              child: const Text(
                                                "🔓 فتح",
                                                style: TextStyle(
                                                  color: Colors.deepPurple,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            )
                                          : const Icon(
                                              Icons.chevron_right_rounded,
                                            ),
                                    ],
                                  ),
                                )
                                .animate()
                                .fadeIn(delay: (index * 120).ms)
                                .slideX(begin: .2),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildEmpty() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,

        children: [
          Icon(
            Icons.people_alt_outlined,
            size: 90,
            color: Colors.grey.shade300,
          ),

          const SizedBox(height: 20),

          const Text(
            "لا يوجد زوار حالياً",

            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 8),

          Text(
            "عندما يزور أحد ملفك سيظهر هنا",

            style: TextStyle(color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }
}
