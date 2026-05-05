import 'package:flutter/material.dart';

class Bmi extends StatefulWidget {
  const Bmi({super.key});

  @override
  State<Bmi> createState() => _BmiState();
}

class _BmiState extends State<Bmi> {
  String result = "";
  TextEditingController heightc = TextEditingController();
  TextEditingController weightc = TextEditingController();
  void calculate() {
    double h = double.parse(heightc.text) / 100;
    double w = double.parse(weightc.text);
    double answer = w / (h * h);
    setState(() {
      result = "YOUR BMI IS ${answer.toStringAsFixed(2)}";
    });
  }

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
            SizedBox(height: 40,),
            Text(
              "BMI CALCULATOR",
              style: TextStyle(
                color: Colors.blue,
                fontWeight: FontWeight.bold,
                fontSize: 23,
              ),
            ),
            SizedBox(height: 130),
            SizedBox(
              height: 300,
              width: 500,
              child: Card(
                color: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      SizedBox(height: 30),
                      TextField(
                        controller: heightc,
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.height),
                          // suffixIcon: Icon(Icons.hd_rounded),
                          fillColor: const Color.fromARGB(255, 137, 129, 129),
                          filled: true,
                          labelText: "height(cm)",
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(6),
                            borderSide: BorderSide.none,
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(6),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      TextField(
                        controller: weightc,
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.line_weight),
                          fillColor: const Color.fromARGB(255, 137, 129, 129),
                          filled: true,
                          labelText: "weight(kg)",
                        ),
                      ),
                      SizedBox(height: 20),
                      GestureDetector(
                        onTap: () {
                          calculate();
                        },
                        child: Container(
                          height: 60,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                const Color.fromARGB(255, 67, 89, 100),
                                Colors.blueAccent,
                              ],
                            ),
                          ),
                          child: Center(child: Text("CALULATE")),
                        ),
                      ),
                      Text(result,style: TextStyle(color: Colors.black,
                      fontWeight: FontWeight.bold,fontSize: 20),),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
