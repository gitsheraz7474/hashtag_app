import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:test_task/Controller/controller.dart';

class ScreenC extends StatelessWidget {
  final PhraseController controller = Get.find();

  final phraseController = TextEditingController();
  final hashtagController = TextEditingController();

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
    phraseController.text = controller.phraseText.value;
    hashtagController.text = controller.hashtagsText.value;

    phraseController.addListener(() {
      controller.updatePhrase(phraseController.text);
    });

    hashtagController.addListener(() {
      controller.updateHashtags(hashtagController.text);
    });

    return Scaffold(
      appBar: AppBar(title: Text('Screen C'), centerTitle: true, elevation: 0),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Live Phrase Preview",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
            ),
            SizedBox(height: 10),

            Container(
              width: double.infinity,
              padding: EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Obx(() {
                return RichText(
                  text: _highlightHashtags(controller.phraseText.value),
                );
              }),
            ),

            SizedBox(height: 20),

            Text(
              "Edit Phrase",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
            ),
            SizedBox(height: 8),

            TextField(
              controller: phraseController,
              decoration: InputDecoration(
                hintText: "Type your phrase with hashtags…",
                filled: true,
                fillColor: Colors.grey.shade100,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              maxLines: null,
            ),

            SizedBox(height: 20),

            Text(
              "Edit Hashtags",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
            ),
            SizedBox(height: 8),

            TextField(
              controller: hashtagController,
              decoration: InputDecoration(
                hintText: "Add or modify hashtags",
                filled: true,
                fillColor: Colors.grey.shade100,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              maxLines: null,
            ),

            Spacer(),

            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 50, vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text("Submit", style: TextStyle(fontSize: 18)),
                onPressed: () {
                  Get.back();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
