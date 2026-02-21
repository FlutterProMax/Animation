import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class FirstPage extends StatelessWidget {
  const FirstPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(
          top: 100
        ),
        child: Column(
          children: [
            Lottie.asset(
              "assets/Delivery.json"
            ),

            SizedBox(
              width: 300,
              child: Text(
                "Bizning ilovada dastavka hizmati 12ta viloyat va Toshkent shaxri bo'ylab tekin.",
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 17,
                  fontWeight: FontWeight.bold
                ),
              ),
            )
          ],
        ),
      )
    );
  }
}
