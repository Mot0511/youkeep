import 'package:flutter/cupertino.dart';

class NavItem {
  final String title;
  final Widget view;
  final IconData icon;

  NavItem({required this.view, required this.icon, required this.title});
}