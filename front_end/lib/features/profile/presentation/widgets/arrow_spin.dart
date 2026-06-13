import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ArrowSpin extends StatefulWidget {
  final VoidCallback onClick;
  final VoidCallback spinClick;
  final bool isTipOpen;
  const ArrowSpin({
    super.key,
    required this.onClick,
    required this.spinClick,
    required this.isTipOpen,
  });

  @override
  State<ArrowSpin> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<ArrowSpin> {
  @override
  Widget build(BuildContext context) {
    return AnimatedPositioned(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
      left: widget.isTipOpen ? 0 : -220, // ينزلق للداخل أو يختفي
      top: 150, // الارتفاع عن أسفل الشاشة
      child: Row(
        children: [
          // السهم الذي يظهر دائماً
          GestureDetector(
            onTap: () => widget.onClick(),
            child: SizedBox(
              height: 60,
              width: 40,
              child: Container(
                padding: EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  FontAwesomeIcons.spinner,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ),
          ),

          // المستطيل الذي يحتوي على النص (يشبه صورة Jawaker)
          GestureDetector(
            onTap: () => widget.spinClick(),
            child: Container(
              width: 220,
              height: 60,
              padding: const EdgeInsets.symmetric(horizontal: 15),
              decoration: BoxDecoration(
                color: Colors.grey[300], // لون فاتح مثل الصورة
                border: Border(
                  left: BorderSide(color: Colors.grey[400]!, width: 1),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      "جرب حظك اليومي واربح جوائز!",
                      style: TextStyle(color: Colors.black87, fontSize: 13),
                      textAlign: TextAlign.right,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    padding: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'العب الان',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
