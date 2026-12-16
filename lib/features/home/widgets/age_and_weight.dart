import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/style_manager.dart';

class AgeAndWieghtCard extends StatefulWidget {
  int age;
  int wieght;
  bool isAge;

  AgeAndWieghtCard({
    super.key,
    required this.age,
    required this.wieght,
    required this.isAge,
  });

  @override
  State<AgeAndWieghtCard> createState() => _AgeAndWieghtCardState();
}

class _AgeAndWieghtCardState extends State<AgeAndWieghtCard> {
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 25),
        margin: EdgeInsets.symmetric(horizontal: 5),
        decoration: BoxDecoration(
          color: Colors.grey.withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: [
            Text(
              widget.isAge ? 'Age' : 'Weight',
              style: StyleManager.white30Bold,
            ),
            Text(
              widget.isAge ? widget.age.toString() : widget.wieght.toString(),
              style: StyleManager.white30Bold,
            ),
            Row(
              mainAxisAlignment: .spaceAround,
              children: [
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      widget.isAge ? widget.age-- : widget.wieght--;
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    elevation: 10,
                    shape: CircleBorder(),
                  ),
                  child: Icon(Icons.remove),
                ),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      widget.isAge ? widget.age++ : widget.wieght++;
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    elevation: 10,
                    shape: CircleBorder(),
                  ),
                  child: Icon(Icons.add),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
