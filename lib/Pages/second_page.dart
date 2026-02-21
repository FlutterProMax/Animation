import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class SecondPage extends StatelessWidget {
  const SecondPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Padding(
          padding: EdgeInsets.only(
              top: 180
          ),
          child: Column(
            children: [
              Lottie.asset(
                "assets/Online Shopping.json"
              ),

              SizedBox(height: 50),

              SizedBox(
                width: 300,
                child: Text(
                  "Uydan turib, istalgan turdagi mahsulotlarni online tarzda qidirish va buyurtma qilish imkoniyati.",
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
