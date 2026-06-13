import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';
import 'package:ta3arof/core/constantse/app_screens_keys.dart';

class ProfileItemModel {
  final String label;
  final IconData icon;
  final bool isFree;
  final void Function(BuildContext context) onTap;

  ProfileItemModel({
    required this.onTap,
    required this.label,
    required this.icon,
    required this.isFree,
  });
}

final List<ProfileItemModel> profileItemTail = [];

final List<ProfileItemModel> profileItemdData = [
  ProfileItemModel(
    onTap: (context) => context.push(AppScreensKeys.whoLikedme),
    label: 'Who Liked Me',
    icon: Icons.visibility,
    isFree: false,
  ),
  ProfileItemModel(
    onTap: (context) => context.push(AppScreensKeys.whoILiked),
    label: 'Who I Liked',
    icon: Icons.favorite_outlined,
    isFree: true,
  ),
  ProfileItemModel(
    onTap: (context) => context.push(AppScreensKeys.whoVisitedMe),

    label: 'Profile Visitors',
    icon: Symbols.footprint,
    isFree: false,
  ),
  ProfileItemModel(
    onTap: (context) => context.push(AppScreensKeys.whoIVisite),
    label: 'My Visits',
    icon: Icons.access_time,
    isFree: true,
  ),
];
