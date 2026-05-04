import 'package:flutter/material.dart';

class samp
 extends StatelessWidget {
  const samp
  ({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Container(
      height: double.infinity,
      width: double.infinity,
      decoration:BoxDecoration(
        gradient: 
        LinearGradient(
          colors:[Colors.blue,Colors.green],
          begin: Alignment.topLeft,
          end:Alignment.bottomRight,
          
      ),)));
      
  }
} 