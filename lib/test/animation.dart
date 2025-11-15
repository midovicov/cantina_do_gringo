import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class PulleyCostasAnimation extends StatelessWidget {
  const PulleyCostasAnimation({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(title: const Text('Pulley Costas Animation')),
      body: Center(
        child: Lottie.asset(
          'assets/images/1.json',
          width: 300,
          height: 300,
          repeat: true,
          fit: BoxFit.contain,
          animate: true,
        ),
      ),
    );
  }
}
//C:\Users\OmLio\StudioProjects\cantina_do_gringo\assets\images\Untitled file.json