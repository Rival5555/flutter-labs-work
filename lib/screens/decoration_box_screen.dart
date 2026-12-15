import 'package:flutter/material.dart';

class DecorationBoxScreen extends StatelessWidget {
  const DecorationBoxScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text('Decoration Box Example'),
      ),
      body: Center(
        child: Container(
          width: 220,
          height: 220,
          decoration: BoxDecoration(
            color: Colors.white,
            image: const DecorationImage(
              image: AssetImage('assets/images/logo.png'),
              fit: BoxFit.cover,
            ),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.grey, width: 6),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(115),
                blurRadius: 15,
                spreadRadius: 2,
                offset: const Offset(0, 6),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
