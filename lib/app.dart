import 'package:flutter/material.dart';
import 'package:youkeep/models/NavItem.dart';
import 'package:youkeep/views/home.dart';
import 'package:youkeep/views/library.dart';
import 'package:youkeep/widgets/nav.dart';

class Nav extends StatefulWidget {
  const Nav({super.key});

  @override
  State<Nav> createState() => _NavState();
}

class _NavState extends State<Nav> {

  int currentView = 0;

  final List<NavItem> items = [
    NavItem(title: 'Главная', view: HomeView(), icon: Icons.home),
    NavItem(title: 'Мои видео', view: LibraryView(), icon: Icons.perm_media),
  ];

  void setView(int i) {
    if (mounted) {
      currentView = i;
      setState(() {});
    }
  }
      
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: items[currentView].view,
      bottomNavigationBar: NavbarWidget(items: items, currnetItem: currentView, onTap: setView),
    );
  }
}