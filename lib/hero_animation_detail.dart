import 'package:flutter/material.dart';

class HeroAnimationDetail extends StatefulWidget {
  const HeroAnimationDetail({super.key});

  @override
  State<HeroAnimationDetail> createState() => _HeroAnimationDetailState();
}

class _HeroAnimationDetailState extends State<HeroAnimationDetail> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Hero Animation Detail'),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Container(
          child: Hero(tag: 'detail_page', child: Image.asset('assets/images/shubh_prof.png')),
        ),
      ),
    );
  }
}