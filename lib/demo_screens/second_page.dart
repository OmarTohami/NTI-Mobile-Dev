import 'package:flutter/material.dart';

class SecondPage extends StatelessWidget {
  const SecondPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("News"),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: Column(
        children: [
          Text("Hello, Omar"),
          Row(
            children: [
              Container(
                color: Colors.red,
                child: Column(
                  children: [Image.asset("assets/logo.png"), Text("Sports")],
                ),
              ),
              Container(
                color: Colors.blue,
                child: Column(
                  children: [Image.asset("assets/logo.png"), Text("Sports")],
                ),
              ),
            ],
          ),
          Row(
            children: [
              Container(
                color: Colors.pink,
                child: Column(
                  children: [Image.asset("assets/logo.png"), Text("Sports")],
                ),
              ),
              Container(
                color: Colors.orange,
                child: Column(
                  children: [Image.asset("assets/logo.png"), Text("Sports")],
                ),
              ),
            ],
          ),
          Row(
            children: [
              Container(
                color: Colors.lightBlue,
                child: Column(
                  children: [Image.asset("assets/logo.png"), Text("Sports")],
                ),
              ),
              Container(
                color: Colors.amber,
                child: Column(
                  children: [Image.asset("assets/logo.png"), Text("Sports")],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
