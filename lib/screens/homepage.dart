import 'package:deneme/widgets/my_appbar.dart';
import 'package:deneme/widgets/my_container.dart';
import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  int counter = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppbar(backgroundColor: Colors.green),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 210),

            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
                color: Colors.green,
              ),

              height: 250,
              width: 250,
              child: Column(
                children: [
                  Container(
                    height: 75,
                    width: 200,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black, width: 2),
                      borderRadius: BorderRadius.circular(50),
                      color: Colors.grey[300],
                    ),
                    margin: const EdgeInsets.only(top: 20),
                    child: Padding(
                      padding: const EdgeInsets.only(right: 20),
                      child: Text(
                        counter.toString(),
                        style: TextStyle(fontSize: 50),
                        textAlign: TextAlign.end,
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(width: 80),
                      InkWell(
                        onTap: () {
                          setState(() {
                            counter = counter + 1;
                          });
                        },
                        child: Container(
                          width: 80,
                          height: 80,
                          margin: const EdgeInsets.only(top: 20),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.black, width: 2),
                            borderRadius: BorderRadius.circular(999),
                            color: Colors.green[800],
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                      InkWell(
                        onTap: () {
                          setState(() {
                            counter = 0;
                          });
                        },
                        child: Container(
                          width: 25,
                          height: 25,
                          margin: const EdgeInsets.only(top: 20),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.black, width: 2),
                            borderRadius: BorderRadius.circular(999),
                            color: Colors.green[800],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
