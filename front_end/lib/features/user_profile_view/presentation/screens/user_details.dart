// import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:ta3arof/core/constantse/api_end_points.dart';
import 'package:ta3arof/core/constantse/app_screens_keys.dart';
import 'package:ta3arof/core/services/dependency_injection_service.dart';
import 'package:ta3arof/core/services/queue/queue_service.dart';

// class UserProfileView extends StatelessWidget {
//   const UserProfileView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         children: [
//           // 1. الصورة الخلفية (تغطي معظم الشاشة)
//           Container(
//             height: MediaQuery.of(context).size.height * 0.75,
//             decoration: const BoxDecoration(
//               image: DecorationImage(
//                 image: NetworkImage(
//                   "https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?q=80&w=1000",
//                 ), // صورة تجريبية
//                 fit: BoxFit.cover,
//               ),
//             ),
//             child: Container(
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   begin: Alignment.topCenter,
//                   end: Alignment.bottomCenter,
//                   colors: [Colors.transparent, Colors.black.withOpacity(0.8)],
//                 ),
//               ),
//             ),
//           ),

//           // 2. المحتوى القابل للسحب (Scrollable Info)
//           SingleChildScrollView(
//             child: Column(
//               children: [
//                 SizedBox(height: MediaQuery.of(context).size.height * 0.65),
//                 Container(
//                   padding: const EdgeInsets.all(24),
//                   decoration: const BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.vertical(
//                       top: Radius.circular(35),
//                     ),
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       // الاسم والعمر
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           const Text(
//                             "سامر، 28",
//                             style: TextStyle(
//                               fontSize: 28,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                           Container(
//                             padding: const EdgeInsets.symmetric(
//                               horizontal: 12,
//                               vertical: 6,
//                             ),
//                             decoration: BoxDecoration(
//                               color: Colors.pink.withOpacity(0.1),
//                               borderRadius: BorderRadius.circular(20),
//                             ),
//                             child: const Text(
//                               "توافق 85%",
//                               style: TextStyle(
//                                 color: Colors.pink,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                       const Text(
//                         "مصمم جرافيك - دبي",
//                         style: TextStyle(color: Colors.grey, fontSize: 16),
//                       ),
//                       const SizedBox(height: 20),

//                       // النبذة الشخصية (Bio)
//                       const Text(
//                         "عني",
//                         style: TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       const SizedBox(height: 8),
//                       const Text(
//                         "أحب السفر واكتشاف أماكن جديدة للقهوة. أبحث عن شخص يشاركني حب المغامرة والقراءة في المساء.",
//                         style: TextStyle(color: Colors.black87, height: 1.5),
//                       ),
//                       const SizedBox(height: 25),

//                       // الاهتمامات (Chips)
//                       const Text(
//                         "الاهتمامات المشتركة",
//                         style: TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       const SizedBox(height: 12),
//                       Wrap(
//                         spacing: 10,
//                         runSpacing: 10,
//                         children: [
//                           _buildInterestChip(
//                             "السفر",
//                             Icons.flight,
//                             Colors.orange,
//                           ),
//                           _buildInterestChip(
//                             "القهوة",
//                             Icons.coffee,
//                             Colors.brown,
//                           ),
//                           _buildInterestChip(
//                             "القراءة",
//                             Icons.book,
//                             Colors.blue,
//                           ),
//                         ],
//                       ),
//                       const SizedBox(height: 100), // مساحة للأزرار
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),

//           // 3. أزرار الأكشن الثابتة في الأسفل
//           Align(
//             alignment: Alignment.bottomCenter,
//             child: Padding(
//               padding: const EdgeInsets.only(bottom: 30),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   _buildCircleBtn(Icons.close, Colors.white, Colors.red, 30),
//                   _buildCircleBtn(
//                     Icons.favorite,
//                     Colors.pink,
//                     Colors.white,
//                     40,
//                   ),
//                   _buildCircleBtn(Icons.star, Colors.white, Colors.blue, 30),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ويدجت الاهتمامات
//   Widget _buildInterestChip(String label, IconData icon, Color color) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
//       decoration: BoxDecoration(
//         border: Border.all(color: Colors.grey[200]!),
//         borderRadius: BorderRadius.circular(15),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(icon, size: 18, color: color),
//           const SizedBox(width: 8),
//           Text(label),
//         ],
//       ),
//     );
//   }

//   // ويدجت الأزرار الدائرية
//   Widget _buildCircleBtn(
//     IconData icon,
//     Color bg,
//     Color iconColor,
//     double size,
//   ) {
//     return GestureDetector(
//       onTap: () {

//       },
//       child: Container(
//         width: size * 2,
//         height: size * 2,
//         decoration: BoxDecoration(
//           color: bg,
//           shape: BoxShape.circle,
//           boxShadow: [
//             BoxShadow(color: Colors.black12, blurRadius: 10, spreadRadius: 2),
//           ],
//         ),
//         child: Icon(icon, color: iconColor, size: size),
//       ),
//     );
//   }
// }
// import 'package:flutter/material.dart';

// class UserProfileView extends StatelessWidget {
//   const UserProfileView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final double screenHeight = MediaQuery.of(context).size.height;

//     return Scaffold(
//       backgroundColor: Colors.black,
//       body: Stack(
//         children: [
//           /// ---------------------------
//           /// COVER IMAGE (Full modern hero style)
//           /// ---------------------------
//           SizedBox(
//             height: screenHeight * 0.72,
//             width: double.infinity,
//             child: Stack(
//               fit: StackFit.expand,
//               children: [
//                 Image.network(
//                   "https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=1000",
//                   fit: BoxFit.cover,
//                 ),

//                 /// Gradient overlay (modern style used in dating apps)
//                 Container(
//                   decoration: BoxDecoration(
//                     gradient: LinearGradient(
//                       begin: Alignment.topCenter,
//                       end: Alignment.bottomCenter,
//                       colors: [
//                         Colors.transparent,
//                         Colors.black.withOpacity(.2),
//                         Colors.black.withOpacity(.85),
//                       ],
//                     ),
//                   ),
//                 ),

//                 /// Top buttons (back + more)
//                 SafeArea(
//                   child: Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 16),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         _circleIcon(Icons.arrow_back_ios_new),
//                         _circleIcon(Icons.more_vert),
//                       ],
//                     ),
//                   ),
//                 ),

//                 /// Name + Age + Online status
//                 Positioned(
//                   bottom: 40,
//                   left: 20,
//                   right: 20,
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: const [
//                       Text(
//                         "Lina, 24",
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 32,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       SizedBox(height: 6),
//                       Row(
//                         children: [
//                           CircleAvatar(
//                             radius: 4,
//                             backgroundColor: Colors.green,
//                           ),
//                           SizedBox(width: 6),
//                           Text(
//                             "Online now",
//                             style: TextStyle(
//                               color: Colors.white70,
//                               fontSize: 14,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),

//           /// ---------------------------
//           /// MAIN SCROLLABLE CONTENT
//           /// ---------------------------
//           DraggableScrollableSheet(
//             initialChildSize: .45,
//             minChildSize: .45,
//             maxChildSize: .92,
//             builder: (context, controller) {
//               return Container(
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 22,
//                   vertical: 24,
//                 ),
//                 decoration: const BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
//                 ),
//                 child: SingleChildScrollView(
//                   controller: controller,
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       /// small drag indicator
//                       Center(
//                         child: Container(
//                           width: 50,
//                           height: 5,
//                           decoration: BoxDecoration(
//                             color: Colors.grey[300],
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                         ),
//                       ),

//                       const SizedBox(height: 25),

//                       /// Profession + location
//                       const Text(
//                         "UI/UX Designer",
//                         style: TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       const SizedBox(height: 6),
//                       Row(
//                         children: const [
//                           Icon(
//                             Icons.location_on_outlined,
//                             size: 18,
//                             color: Colors.grey,
//                           ),
//                           SizedBox(width: 4),
//                           Text(
//                             "Dubai, UAE",
//                             style: TextStyle(color: Colors.grey),
//                           ),
//                         ],
//                       ),

//                       const SizedBox(height: 30),

//                       /// Bio section
//                       const Text(
//                         "About me",
//                         style: TextStyle(
//                           fontSize: 20,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       const SizedBox(height: 10),
//                       const Text(
//                         "I love travelling, discovering new coffee places and deep conversations at night. Looking for someone kind, ambitious and fun to talk with 💬",
//                         style: TextStyle(height: 1.6, color: Colors.black87),
//                       ),

//                       const SizedBox(height: 30),

//                       /// Interests
//                       const Text(
//                         "Interests",
//                         style: TextStyle(
//                           fontSize: 20,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       const SizedBox(height: 12),

//                       Wrap(
//                         spacing: 10,
//                         runSpacing: 10,
//                         children: const [
//                           _InterestChip(label: "Travel", icon: Icons.flight),
//                           _InterestChip(label: "Coffee", icon: Icons.coffee),
//                           _InterestChip(
//                             label: "Reading",
//                             icon: Icons.menu_book,
//                           ),
//                           _InterestChip(
//                             label: "Gym",
//                             icon: Icons.fitness_center,
//                           ),
//                           _InterestChip(label: "Music", icon: Icons.music_note),
//                         ],
//                       ),

//                       const SizedBox(height: 30),

//                       /// Photos grid (modern dating apps style)
//                       const Text(
//                         "Photos",
//                         style: TextStyle(
//                           fontSize: 20,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       const SizedBox(height: 12),

//                       GridView.builder(
//                         shrinkWrap: true,
//                         physics: const NeverScrollableScrollPhysics(),
//                         itemCount: 6,
//                         gridDelegate:
//                             const SliverGridDelegateWithFixedCrossAxisCount(
//                               crossAxisCount: 3,
//                               crossAxisSpacing: 8,
//                               mainAxisSpacing: 8,
//                             ),
//                         itemBuilder: (context, index) {
//                           return ClipRRect(
//                             borderRadius: BorderRadius.circular(14),
//                             child: Image.network(
//                               "https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?w=500",
//                               fit: BoxFit.cover,
//                             ),
//                           );
//                         },
//                       ),

//                       const SizedBox(height: 120),
//                     ],
//                   ),
//                 ),
//               );
//             },
//           ),

//           /// ---------------------------
//           /// ACTION BUTTONS (floating modern style)
//           /// ---------------------------
//           Positioned(
//             bottom: 30,
//             left: 0,
//             right: 0,
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 _actionBtn(Icons.close, Colors.red.shade400, 28),
//                 _actionBtn(Icons.favorite, Colors.pink, 36),
//                 _actionBtn(Icons.chat_bubble_outline, Colors.blue, 28),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   /// reusable circle icon (top bar)
//   Widget _circleIcon(IconData icon) {
//     return Container(
//       height: 40,
//       width: 40,
//       decoration: BoxDecoration(
//         color: Colors.black.withOpacity(.35),
//         shape: BoxShape.circle,
//       ),
//       child: Icon(icon, color: Colors.white, size: 18),
//     );
//   }

//   /// modern action buttons
//   Widget _actionBtn(IconData icon, Color color, double size) {
//     return Container(
//       height: size * 2.2,
//       width: size * 2.2,
//       decoration: BoxDecoration(
//         color: Colors.white,
//         shape: BoxShape.circle,
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(.15),
//             blurRadius: 12,
//             spreadRadius: 2,
//           ),
//         ],
//       ),
//       child: Icon(icon, color: color, size: size),
//     );
//   }
// }

// /// modern interest chip
// class _InterestChip extends StatelessWidget {
//   final String label;
//   final IconData icon;

//   const _InterestChip({required this.label, required this.icon});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
//       decoration: BoxDecoration(
//         color: Colors.grey[100],
//         borderRadius: BorderRadius.circular(14),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(icon, size: 16, color: Colors.pink),
//           const SizedBox(width: 6),
//           Text(label),
//         ],
//       ),
//     );
//   }
// }
// import 'package:flutter/material.dart';

// class UserProfileView extends StatelessWidget {
//   const UserProfileView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         elevation: 0,
//         backgroundColor: Colors.white,
//         title: const Text(
//           "User Profile",
//           style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
//         ),
//         iconTheme: const IconThemeData(color: Colors.black),
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             /// -----------------------------
//             /// HEADER (Avatar + Name + Flag + Location)
//             /// -----------------------------
//             Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 /// Avatar 50x50 like chat apps
//                 Container(
//                   width: 60,
//                   height: 60,
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     image: const DecorationImage(
//                       image: NetworkImage(
//                         "https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=500",
//                       ),
//                       fit: BoxFit.cover,
//                     ),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withOpacity(.15),
//                         blurRadius: 10,
//                       ),
//                     ],
//                   ),
//                 ),

//                 const SizedBox(width: 14),

//                 /// Name + info
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: const [
//                       Text(
//                         "Lina Ahmed",
//                         style: TextStyle(
//                           fontSize: 20,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       SizedBox(height: 4),
//                       Text(
//                         "24 years old • Female",
//                         style: TextStyle(color: Colors.grey),
//                       ),
//                       SizedBox(height: 6),
//                       Row(
//                         children: [
//                           Icon(
//                             Icons.location_on_outlined,
//                             size: 16,
//                             color: Colors.grey,
//                           ),
//                           SizedBox(width: 4),
//                           Text(
//                             "Dubai, UAE",
//                             style: TextStyle(color: Colors.grey),
//                           ),
//                           SizedBox(width: 8),
//                           Text("🇦🇪", style: TextStyle(fontSize: 18)),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),

//             const SizedBox(height: 25),

//             /// -----------------------------
//             /// BIO
//             /// -----------------------------
//             const Text(
//               "About",
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 8),
//             const Text(
//               "I love travelling, meeting new people and discovering new coffee places. Looking for someone friendly and positive to chat with 💬",
//               style: TextStyle(height: 1.5, color: Colors.black87),
//             ),

//             const SizedBox(height: 25),

//             /// -----------------------------
//             /// INTERESTS
//             /// -----------------------------
//             const Text(
//               "Interests",
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 12),
//             Wrap(
//               spacing: 10,
//               runSpacing: 10,
//               children: const [
//                 _InterestChip("Travel", Icons.flight),
//                 _InterestChip("Coffee", Icons.coffee),
//                 _InterestChip("Reading", Icons.menu_book),
//                 _InterestChip("Gym", Icons.fitness_center),
//                 _InterestChip("Music", Icons.music_note),
//                 _InterestChip("Movies", Icons.movie),
//               ],
//             ),

//             const SizedBox(height: 25),

//             /// -----------------------------
//             /// LOCATION (Map Preview Style Container)
//             /// -----------------------------
//             const Text(
//               "Location",
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 12),
//             Container(
//               height: 150,
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(16),
//                 image: const DecorationImage(
//                   image: NetworkImage(
//                     "https://maps.googleapis.com/maps/api/staticmap?center=25.2048,55.2708&zoom=12&size=600x300&maptype=roadmap",
//                   ),
//                   fit: BoxFit.cover,
//                 ),
//               ),
//             ),

//             const SizedBox(height: 25),

//             /// -----------------------------
//             /// USER INFORMATION (from your schema)
//             /// -----------------------------
//             const Text(
//               "Information",
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 12),

//             const _InfoRow(label: "Identifier", value: "@lina_ahmed24"),
//             const _InfoRow(label: "Country", value: "United Arab Emirates"),
//             const _InfoRow(label: "City", value: "Dubai"),
//             const _InfoRow(label: "Gender", value: "Female"),
//             const _InfoRow(label: "Birthdate", value: "12 May 2000"),

//             const SizedBox(height: 30),

//             /// -----------------------------
//             /// ACTION BUTTONS (modern small buttons)
//             /// -----------------------------
//             Row(
//               children: [
//                 Expanded(
//                   child: _mainButton(
//                     text: "Send Request",
//                     color: Colors.pink,
//                     icon: Icons.favorite,
//                   ),
//                 ),
//                 const SizedBox(width: 12),
//                 Expanded(
//                   child: _mainButton(
//                     text: "Message",
//                     color: Colors.blue,
//                     icon: Icons.chat,
//                   ),
//                 ),
//               ],
//             ),

//             const SizedBox(height: 40),
//           ],
//         ),
//       ),
//     );
//   }

//   /// Main buttons
//   Widget _mainButton({
//     required String text,
//     required Color color,
//     required IconData icon,
//   }) {
//     return Container(
//       height: 48,
//       decoration: BoxDecoration(
//         color: color,
//         borderRadius: BorderRadius.circular(14),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(icon, color: Colors.white, size: 20),
//           const SizedBox(width: 8),
//           Text(
//             text,
//             style: const TextStyle(
//               color: Colors.white,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// /// Interest Chip (modern style)
// class _InterestChip extends StatelessWidget {
//   final String label;
//   final IconData icon;

//   const _InterestChip(this.label, this.icon);

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//       decoration: BoxDecoration(
//         color: Colors.grey[100],
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(icon, size: 16, color: Colors.pink),
//           const SizedBox(width: 6),
//           Text(label),
//         ],
//       ),
//     );
//   }
// }

// /// Info row (clean modern UI)
// class _InfoRow extends StatelessWidget {
//   final String label;
//   final String value;

//   const _InfoRow({required this.label, required this.value});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 10),
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
//         decoration: BoxDecoration(
//           color: Colors.grey[100],
//           borderRadius: BorderRadius.circular(12),
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Text(label, style: const TextStyle(color: Colors.grey)),
//             Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:ta3arof/features/chat/domain/entity/chat_screen_entity.dart';
import 'package:ta3arof/features/home/data/models/home_model.dart';
import 'package:ta3arof/features/user_profile_view/presentation/widgets/user_action_bottom_shet.dart';

class UserProfileView extends StatelessWidget {
  void _showFullImage(BuildContext context, String imageUrl) {
    showDialog(
      context: context,
      barrierColor: Colors.black.withValues(
        alpha: 0.9,
      ), // خلفية معتمة جداً للفخامة
      builder: (context) => GestureDetector(
        onTap: () => Navigator.pop(context), // إغلاق عند الضغط في أي مكان
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: Center(
            child: Hero(
              tag: 'profile_avatar',
              child: Container(
                width: MediaQuery.of(context).size.width * 0.9,
                height: MediaQuery.of(context).size.width * 0.9,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  image: DecorationImage(
                    image: NetworkImage(imageUrl),
                    fit: BoxFit.cover,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.white.withValues(alpha: 0.1),
                      blurRadius: 20,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  final UserDetailsModel userDetailsModel;
  const UserProfileView({super.key, required this.userDetailsModel});

  @override
  Widget build(BuildContext context) {
    late final MapController mapController = MapController();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Symbols.settings,
          ), // أو أيقونة الإعدادات التي اخترتها
          onPressed: () {
            UserActionsBottomSheet.show(
              context,
              userId: userDetailsModel.id,
              userName: userDetailsModel.profile!.name,
            );
          },
        ),
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Text(
          "الملف الشخصي",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Icon(Icons.more_vert, color: Colors.black),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// -------------------------------------------------
            /// HELLOTALK STYLE HEADER (Avatar + Name + Flag + City)
            /// -------------------------------------------------
            Row(
              children: [
                GestureDetector(
                  onTap: () => _showFullImage(
                    context,
                    EndPoint.images + userDetailsModel.profile!.avatar,
                  ),
                  child: Container(
                    width: 65,
                    height: 65,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(
                        image: NetworkImage(
                          EndPoint.images + userDetailsModel.profile!.avatar,
                        ),
                        fit: BoxFit.cover,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.15),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(width: 14),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        userDetailsModel.profile!.name,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Row(
                        children: [
                          Text("🇦🇪", style: TextStyle(fontSize: 18)),
                          SizedBox(width: 6),
                          Text(
                            "Dubai, UAE",
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                      SizedBox(height: 6),
                      Text(
                        "${userDetailsModel.profile!.gender} • 24 years old",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            /// -------------------------------------------------
            /// LANGUAGE STYLE SECTION (HelloTalk like)
            /// -------------------------------------------------
            const SizedBox(height: 25),

            /// -------------------------------------------------
            /// BIO (clean social style)
            /// -------------------------------------------------
            const Text(
              "About me",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              "I love meeting new people from different countries and learning new languages. I also enjoy coffee, travelling and positive conversations 🌍",
              style: TextStyle(height: 1.6, color: Colors.black87),
            ),

            const SizedBox(height: 25),

            /// -------------------------------------------------
            /// INTERESTS (social style - softer look than dating apps)
            /// -------------------------------------------------
            const Text(
              "Interests",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: const [
                _InterestChip("Travel", Icons.flight),
                _InterestChip("Coffee", Icons.coffee),
                _InterestChip("Music", Icons.music_note),
                _InterestChip("Reading", Icons.menu_book),
                _InterestChip("Movies", Icons.movie),
                _InterestChip("Languages", Icons.language),
              ],
            ),

            const SizedBox(height: 25),

            /// -------------------------------------------------
            /// LOCATION PREVIEW (from lat & long in your schema)
            /// -------------------------------------------------
            const Text(
              "Location",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            Container(
              height: 140,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
              ),
              child: FlutterMap(
                mapController: mapController,
                options: MapOptions(
                  // initialCenter:,
                  initialZoom: 14,
                  minZoom: 5,
                ),
                children: [
                  TileLayer(
                    userAgentPackageName: 'com_ta3arof.app',
                    urlTemplate:
                        'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
                    subdomains: const ['a', 'b', 'c'],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            /// -------------------------------------------------
            /// PROFILE INFO (clean social UI cards)
            /// -------------------------------------------------
            const Text(
              "Information",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            const _InfoRow(label: "Identifier", value: "@lina_ahmed"),
            const _InfoRow(label: "Country", value: "United Arab Emirates"),
            const _InfoRow(label: "City", value: "Dubai"),
            const _InfoRow(label: "Gender", value: "Female"),
            const _InfoRow(label: "Birthdate", value: "12 May 2000"),

            const SizedBox(height: 30),

            /// -------------------------------------------------
            /// SOCIAL ACTION BUTTONS (HelloTalk style)
            /// -------------------------------------------------
            Row(
              children: [
                Expanded(
                  child: _actionButton(
                    func: () {
                      context.push(
                        AppScreensKeys.chatScreen,
                        extra: {
                          'data': ChatScreenEntity(
                            id: userDetailsModel.id,
                            name: userDetailsModel.profile!.name,
                            avatar: userDetailsModel.profile!.avatar,
                          ),
                        },
                      );
                    },
                    text: "Send Message",
                    color: Colors.blue,
                    icon: Icons.chat_bubble_outline,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _actionButton(
                    func: () {
                      sl<SyncService>().addTask(
                        userDetailsModel.id.toString(),
                        EndPoint.sendTa3arofRequest,
                        'POST',
                        {'receiver_id': userDetailsModel.id},
                      );
                    },
                    text: "Add Friend",
                    color: Colors.green,
                    icon: Icons.person_add_alt_1,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  /// -------------------------------------------------
  /// ACTION BUTTON
  /// -------------------------------------------------
  Widget _actionButton({
    required String text,
    required Color color,
    required IconData icon,
    required VoidCallback func,
  }) {
    return GestureDetector(
      onTap: () {
        func();
      },
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 20),
            const SizedBox(width: 8),
            Text(
              text,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// -------------------------------------------------
/// LANGUAGE CHIP (HelloTalk style)
/// -------------------------------------------------
class _LanguageChip extends StatelessWidget {
  final String language;
  final String level;

  const _LanguageChip(this.language, this.level);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.blue.withOpacity(.08),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.language, size: 16, color: Colors.blue),
          const SizedBox(width: 6),
          Text(language),
          const SizedBox(width: 6),
          Text(level, style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}

/// -------------------------------------------------
/// INTEREST CHIP (soft social style)
/// -------------------------------------------------
class _InterestChip extends StatelessWidget {
  final String label;
  final IconData icon;

  const _InterestChip(this.label, this.icon);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: Colors.blue),
          const SizedBox(width: 6),
          Text(label),
        ],
      ),
    );
  }
}

/// -------------------------------------------------
/// INFO ROW (clean modern card style)
/// -------------------------------------------------
class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(color: Colors.grey)),
            Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
