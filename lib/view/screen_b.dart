import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:test_task/Controller/controller.dart';
import 'screen_a.dart';
import 'screen_c.dart';

class ScreenB extends StatelessWidget {
  final PhraseController controller = Get.find();

  TextSpan _highlightHashtags(String text) {
    final regex = RegExp(r'#\w+');
    List<InlineSpan> children = [];

    text.splitMapJoin(
      regex,
      onMatch: (m) {
        children.add(
          TextSpan(
            text: m[0],
            style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
          ),
        );
        return "";
      },
      onNonMatch: (n) {
        children.add(
          TextSpan(
            text: n,
            style: TextStyle(color: Colors.black87),
          ),
        );
        return "";
      },
    );

    return TextSpan(children: children);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Screen B'), centerTitle: true, elevation: 0),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 35, vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text("Go to Screen C", style: TextStyle(fontSize: 16)),
              onPressed: () => Get.to(() => ScreenC()),
            ),

            SizedBox(height: 25),

            Text(
              "Entered Phrase:",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            SizedBox(height: 6),

            Obx(() {
              if (controller.phraseText.value.isEmpty) return SizedBox();
              return Container(
                padding: EdgeInsets.all(12),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: RichText(
                  text: _highlightHashtags(controller.phraseText.value),
                ),
              );
            }),

            SizedBox(height: 20),

            Text(
              "Hashtags:",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            SizedBox(height: 6),

            Obx(() {
              if (controller.hashtagsText.value.isEmpty) return SizedBox();
              return Container(
                padding: EdgeInsets.all(12),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: RichText(
                  text: _highlightHashtags(controller.hashtagsText.value),
                ),
              );
            }),

            Spacer(),

            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 45, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text("Done", style: TextStyle(fontSize: 18)),
                onPressed: () {
                  controller.reset();
                  Get.offAll(() => ScreenA());
                  Get.snackbar(
                    'Congratulations',
                    'Your task is completed 🎉',
                    snackPosition: SnackPosition.BOTTOM,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
