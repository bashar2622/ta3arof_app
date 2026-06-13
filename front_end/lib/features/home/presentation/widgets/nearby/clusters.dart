// بناء مؤشر التجمعات (Cluster)
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';

Widget buildClusterIndicator(List<Marker> markers) {
  return Container(
    decoration: BoxDecoration(
      color: Colors.blueAccent,
      shape: BoxShape.circle,
      border: Border.all(color: Colors.white, width: 2),
    ),
    child: Center(
      child: Text(
        '${markers.length}',
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
  );
}
