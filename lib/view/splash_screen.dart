import 'dart:async';

import 'package:covid_19_tracker_app/view/world_states.dart';
import 'package:flutter/material.dart';
import 'dart:math' as math;

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin{
  // animatation ko controller krega ki kitne time tk rotate hoga, ye controller banaye h taki niche controller m de denge to yha se data fatch kr lega
  // , jaise text ke liye controller banate h vaise hi yha animatation k liye controller banye h
  late final AnimationController _controller = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this)..repeat();
  @override

  void dispose(){
    super.dispose();
    _controller.dispose();
  }
  void initState() {
    super.initState();
    
    Timer(const Duration(seconds: 5),
    () => Navigator.push(context, MaterialPageRoute(builder: (context) => WorldStatesScreen()))
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: Column(

        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // image ko rotate krne k liye,
        // upr jo controller banaye h usko yha use kiye h
          AnimatedBuilder(animation: _controller,
              child: Container(
                height: 200,
                width: 200,
                child: const Center(
                  child: Image(image: AssetImage('images/covid.png')),
                ),
              ),
              builder: (BuildContext context, Widget? child) {
        return Transform.rotate(angle: _controller.value * 2.0 * math.pi,
          child: child,
        );
      }),
          SizedBox(
            height: MediaQuery.of(context).size.height * .08 ,),
    const Align(
            alignment: Alignment.center,
      child: Text('Covid-19\nTracker App' ,textAlign: TextAlign.center, style: TextStyle(
        fontWeight: FontWeight.bold , fontSize: 25
      ),
            ),
    )

        ],
      )),

    );
  }
}
