import 'package:whoisit/logic/calculator_logic.dart';
import 'package:whoisit/models/relative.dart';

void main() {
  final logic = CalculatorLogic();
  
  print('--- Test 1: Initial State ---');
  var result = logic.calculate();
  if (result.english != 'Me') {
     print('FAIL: Expected Me, got ${result.english}');
  } else {
     print('PASS');
  }

  print('\n--- Test 2: Father -> Older Brother ---');
  logic.clear(); // Reset just in case
  logic.setUserGender(Gender.male); // Default
  logic.addRelative(RelativeInput(id: 'baba', label: 'Father'));
  logic.addRelative(RelativeInput(id: 'gege', label: 'Older Brother'));
  result = logic.calculate();
  if (result.hanzi != '伯伯') {
      print('FAIL: Expected 伯伯, got ${result.hanzi}');
  } else if (!result.english.contains('Uncle')) {
      print('FAIL: Expected Uncle, got ${result.english}');
  } else {
      print('PASS');
  }

  print('\n--- Test 3: Gender Switch Context (Sister Son) ---');
  logic.clear();
  logic.setUserGender(Gender.male);
  logic.addRelative(RelativeInput(id: 'jiejie', label: 'Sister'));
  logic.addRelative(RelativeInput(id: 'son', label: 'Son'));
  result = logic.calculate();
  // Expect Wàishēng
  if (result.pinyin != 'Wàishēng') {
      print('FAIL: Expected Wàishēng, got ${result.pinyin}');
  } else {
      print('PASS 3a');
  }

  print('\n--- Test 3b: Gender Switch Context (Brother Son) ---');
  logic.clear();
  logic.setUserGender(Gender.male);
  logic.addRelative(RelativeInput(id: 'gege', label: 'Brother'));
  logic.addRelative(RelativeInput(id: 'son', label: 'Son'));
  result = logic.calculate();
  // Expect Zhízi
  if (result.pinyin != 'Zhízi') {
      print('FAIL: Expected Zhízi, got ${result.pinyin}');
  } else {
      print('PASS 3b');
  }

  print('\n--- Test 4: Gender Switch - Spouse ---');
  logic.clear();
  logic.setUserGender(Gender.female);
  logic.addRelative(RelativeInput(id: 'husband', label: 'Husband'));
  result = logic.calculate();
  if (result.hanzi != '老公') {
      print('FAIL: Expected 老公, got ${result.hanzi}');
  } else {
      print('PASS 4a');
  }
  
  logic.setUserGender(Gender.male);
  result = logic.calculate();
  if (result.english != 'Unknown Relative') {
      print('FAIL: Expected "Unknown Relative", got "${result.english}"');
  } else {
      print('PASS 4b');
  }
}
