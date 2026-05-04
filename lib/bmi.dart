import 'package:flutter/material.dart';

class Bmi extends StatelessWidget {
  const Bmi({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.amber, Colors.green],
            begin: Alignment.topLeft,
            end: Alignment.topRight,
          ),
        ),
        child: Column(
          children: [
            Text(
              "BMI CALCULATOR",
              style: TextStyle(
                color: Colors.blue,
                fontWeight: FontWeight.bold,
                fontSize: 23,
              ),
            ),
            SizedBox(height: 130,),
            SizedBox(height: 300,width: 500,child: Card(color:Colors.white,child:Column(children: [TextField(decoration: InputDecoration(prefixIcon: Icon(Icons.height),suffixIcon: Icon(Icons.hd_rounded),),)],))),
          
          ],
        ),
      ),
    );
  }
}
