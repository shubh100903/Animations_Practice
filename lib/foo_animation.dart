import 'package:flutter/material.dart';

class FooAnimation extends StatefulWidget {
  FooAnimation({super.key});

  @override
  State<FooAnimation> createState() => _FooAnimationState();
}

class _FooAnimationState extends State<FooAnimation> {
  var _width = 100;
  var _height = 200;
  bool flag = false;
  Color _color = Colors.blue;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Foo Animation'),
        backgroundColor: Colors.purple,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: Duration(seconds: 4),
              curve: Curves.slowMiddle,
              width: _width.toDouble(),
              height: _height.toDouble(),
              color: _color,
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  if (flag) {
                    _width = 100;
                    _height = 200;
                    flag = false;
                    _color = Colors.blue;
                  } else {
                    _width = 200;
                    _height = 100;
                    flag = true;
                    _color = Colors.red;
                  }
                });
              },
              child: Text('Animate'),
            ),
          ],
        ),
      ),
    );
  }
}
