import 'package:flutter/material.dart';
import 'package:ta3arof/core/constantse/color_palette.dart';

class CustomEmptyData extends StatelessWidget {
  final bool isAdmin;
  final String title;
  const CustomEmptyData({
    super.key,
    this.isAdmin = false,
    this.title = 'بيانات',
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(Icons.search_off, size: 50, color: Colors.grey[600]),
            SizedBox(height: 20),
            Text(
              'لا توجد $title لعرضها',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium!.copyWith(
                color: Colors.grey[600],
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            isAdmin != true
                ? SizedBox()
                : Column(
                    children: [
                      Text(
                        'يمكنك إضافة بيانات جديدة عبر الزر أدناه.',
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          color: Colors.grey[500],
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 20),
                      ElevatedButton.icon(
                        onPressed: () {},
                        icon: Icon(Icons.add),
                        label: Text('إضافة بيانات'),
                        style: ElevatedButton.styleFrom(
                          foregroundColor: Colors.white,
                          backgroundColor: ColorsPalette.primaryColor,
                          padding: EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 10,
                          ),
                        ),
                      ),
                    ],
                  ),
          ],
        ),
      ),
    );
  }
}
