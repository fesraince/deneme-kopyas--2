import 'package:flutter/material.dart';

class MyContainer extends StatelessWidget {
  final int switchBuyukluk;
  final double borderRadius;
  final Color backgroundColor ;  
  final Widget child;
  const MyContainer({super.key,this.switchBuyukluk = 0, this.backgroundColor= Colors.blue, this.borderRadius = 0, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
           color: backgroundColor,
      ),
   
      height: switchBuyukluk == 0 ? 50 : switchBuyukluk == 1 ? 100 : 250,
      width: switchBuyukluk == 0 ? 50 : switchBuyukluk == 1 ? 100 : 250,
      child: child,
      
    );
  }
}