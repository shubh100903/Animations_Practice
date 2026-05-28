import 'dart:async';

import 'package:flutter/material.dart';

class CrossFade extends StatefulWidget {
  const CrossFade({super.key});

  @override
  State<CrossFade> createState() => _CrossFadeState();
}

class _CrossFadeState extends State<CrossFade> {
  bool isFirst = true;

  void reload() {
    setState(() {
      isFirst = false;
    });
  }

  void deload() {
    setState(() {
      isFirst = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Cross Fade Animation'),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedCrossFade(
              firstChild: Container(
                width: 200,
                height: 200,
                color: Colors.blue,
              ),
              secondChild: Image.asset(
                'assets/images/slack_logo.jpg',
                width: 200,
                height: 200,
              ),
              sizeCurve: Curves.fastOutSlowIn,
              firstCurve: Curves.easeInOut,
              secondCurve: Curves.bounceInOut,
              crossFadeState: isFirst
                  ? CrossFadeState.showFirst
                  : CrossFadeState.showSecond,
              duration: Duration(seconds: 4),
            ),
            SizedBox(height: 5),
            ElevatedButton(
              onPressed: () {
                reload();
              },
              child: Text('Cross Fade'),
            ),
            SizedBox(height: 5,),
            ElevatedButton(
              onPressed: () {
                deload();
              },
              child: Text('Close Fade'),
            ),
          ],
        ),
      ),
    );
  }
}
