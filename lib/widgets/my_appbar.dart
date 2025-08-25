import 'package:flutter/material.dart';

class MyAppbar extends StatelessWidget implements PreferredSizeWidget {
  final Color backgroundColor;
  final Color titleTextColor;
  const MyAppbar({super.key, this.backgroundColor = Colors.black, this.titleTextColor = Colors.white});

  @override
  Size get preferredSize => const Size.fromHeight(60);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      actions: const [
        Icon(Icons.search, color: Colors.white, size: 30),
        SizedBox(width: 20),
        Icon(Icons.more_vert, color: Colors.white, size: 30),
        SizedBox(width: 10),
      ],
      leading: const Icon(Icons.menu, color: Colors.white, size: 30),
      backgroundColor: backgroundColor,
      centerTitle: true,
      title:  Text(
        'Zikirmatik',
        style: TextStyle(
          color: titleTextColor,
          fontSize: 24,
          fontWeight: FontWeight.bold,
          letterSpacing: -0.5,
        ),
      ),
    );
  }
}
