import 'package:flutter/material.dart';

class AnimationsOpacityDemo extends StatefulWidget {
  const AnimationsOpacityDemo({super.key});

  @override
  State<AnimationsOpacityDemo> createState() => _AnimationsOpacityDemoState();
}

class _AnimationsOpacityDemoState extends State<AnimationsOpacityDemo> {
  var custom_opacity = 1.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Animations Opacity Demo'),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedOpacity(
              opacity: custom_opacity,
              duration: Duration(seconds: 2),
              curve: Curves.elasticInOut,
              child: Container(width: 100, height: 100, color: Colors.blue, child: Text('User data', style: TextStyle(color: Colors.white),),),
            ),
            SizedBox(height: 10,),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  custom_opacity = 0.0;
                });
              },
              child: Text('Close'),
            ),
            SizedBox(height: 10,),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  custom_opacity = 1.0;
                });
              },
              child: Text('Open Again'),
            ),
          ],
        ),
      ),
    );
  }
}
