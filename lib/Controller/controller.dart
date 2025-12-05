import 'package:get/get.dart';
import 'package:test_task/model/model.dart';

class PhraseController extends GetxController {
  var phraseModel = PhraseModel().obs;
  var phraseText = ''.obs;
  var hashtagsText = ''.obs;

  void updatePhrase(String text) {
    phraseText.value = text;
    _updateHashtags(text);
  }

  void updateHashtags(String text) {
    hashtagsText.value = text;
  }

  void _updateHashtags(String text) {
    final matches = RegExp(r'#\w+').allMatches(text);
    hashtagsText.value = matches.map((m) => m[0]).join(' ');
  }

  void reset() {
    phraseText.value = '';
    hashtagsText.value = '';
  }
}
