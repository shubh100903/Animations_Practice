import 'package:animations_prac/animations_opacity_demo.dart';
import 'package:animations_prac/cross_fade.dart';
import 'package:animations_prac/foo_animation.dart';
import 'package:animations_prac/hero_animation.dart';
import 'package:animations_prac/ripple_animations.dart';
import 'package:animations_prac/tween_animation.dart';
import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: RippleAnimations(),
    );
  }
}
