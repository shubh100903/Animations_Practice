import 'package:flutter/material.dart';

class RippleAnimations extends StatefulWidget {
  const RippleAnimations({super.key});

  @override
  State<RippleAnimations> createState() => _RippleAnimationsState();
}

class _RippleAnimationsState extends State<RippleAnimations>
    with SingleTickerProviderStateMixin {
  // late Animation _animation;
  late AnimationController _animationController;
  var lstRadius = [150.0, 200.0, 250.0, 300.0, 350.0];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 4),lowerBound: 0.5,
    );
    // _animation = Tween(begin: 0.0, end: 1.0).animate(_animationController);
    _animationController.addListener(() {
      setState(() {});
    });

    _animationController.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Ripple Animations', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
      ),
      body: Center(child: Stack(
        alignment: Alignment.center,
        children: [
          buildContainer(lstRadius[0]),
          buildContainer(lstRadius[1]), 
          buildContainer(lstRadius[2]),
          buildContainer(lstRadius[3]),
          buildContainer(lstRadius[4]),
          Icon(Icons.add_call, size: 50, color:Colors.green)
        ]
      )),
    );
  }

  Widget buildContainer(double radius){
    return Container(
            width: radius * _animationController.value,
            height: radius * _animationController.value,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.blue.withOpacity(1.0 - _animationController.value)
            )
          );
  }
}


