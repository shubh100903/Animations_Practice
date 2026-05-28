import 'package:animations_prac/hero_animation_detail.dart';
import 'package:flutter/material.dart';


class HeroAnimation extends StatefulWidget {
  const HeroAnimation({super.key});

  @override
  State<HeroAnimation> createState() => _HeroAnimationState();
}

class _HeroAnimationState extends State<HeroAnimation> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Hero Animation'),
        backgroundColor: Colors.blue,
      ),
      body: Container(
        child: Center(
          child: InkWell(
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context) => HeroAnimationDetail()));
            },
            child: Hero(
              tag: 'background',
              child: Image.asset('assets/images/shubh_cas.png', width: 150, height: 100,),
            ),
          ),
        ),
      ),
    );
  }
}