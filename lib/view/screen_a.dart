import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:test_task/Controller/controller.dart';
import 'screen_b.dart';

class ScreenA extends StatelessWidget {
  final PhraseController controller = Get.put(PhraseController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Screen A'), centerTitle: true, elevation: 0),
      body: Center(
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            padding: EdgeInsets.symmetric(horizontal: 40, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Text('Go to Screen B', style: TextStyle(fontSize: 18)),
          onPressed: () => Get.to(() => ScreenB()),
        ),
      ),
    );
  }
}
