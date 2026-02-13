import 'package:flutter_test/flutter_test.dart';
import 'package:whoisit/logic/calculator_logic.dart';
import 'package:whoisit/models/relative.dart';

void main() {
  group('CalculatorLogic', () {
    late CalculatorLogic logic;

    setUp(() {
      logic = CalculatorLogic();
    });

    test('Initial state is Me', () {
      final result = logic.calculate();
      expect(result.english, 'Me');
    });

    test('Father -> Older Brother (Paternal Uncle)', () {
      logic.addRelative(RelativeInput(id: 'baba', label: 'Father'));
      logic.addRelative(RelativeInput(id: 'gege', label: 'Older Brother'));
      
      final result = logic.calculate();
      expect(result.hanzi, '伯伯');
      expect(result.english, contains('Uncle'));
    });

    test('Gender Switch Context', () {
      // Male User: Sister's Son -> Maternal Nephew (Waisheng)
      logic.setUserGender(Gender.male);
      logic.addRelative(RelativeInput(id: 'jiejie', label: 'Sister'));
      logic.addRelative(RelativeInput(id: 'son', label: 'Son'));
      
      var result = logic.calculate();
      expect(result.pinyin, 'Wàishēng');

      // Female User: Sister's Son -> Maternal Nephew (Waisheng)
      // Wait, Sister's son is Waisheng for both? 
      // Let's check logic map:
      // m_jiejie_son: Wàishēng
      // f_jiejie_son: Wàishēng
      // Correct.
      
      // Let's try Brother's Son.
      // Male User (Brother): Brother's son -> Zhizi
      logic.clear();
      logic.setUserGender(Gender.male);
      logic.addRelative(RelativeInput(id: 'gege', label: 'Brother'));
      logic.addRelative(RelativeInput(id: 'son', label: 'Son'));
      result = logic.calculate();
      expect(result.pinyin, 'Zhízi');

      // Female User (Sister): Brother's son -> Zhizi
      // Wait, is it different?
      // In Chinese, brother's son is Zhizi for both (paternal nephew).
      // Sister's son is Waisheng for both.
      // So gender switch doesn't change THESE terms.
      
      // What changes with gender?
      // Spouse!
      // Male User: "Husband" -> Unknown/Invalid usually (if straight).
      // Logic map: 'm_husband' -> MISSING.
      // 'f_husband' -> Laogong.
    });
    
    test('Gender Switch - Spouse', () {
        logic.setUserGender(Gender.female);
        logic.addRelative(RelativeInput(id: 'husband', label: 'Husband'));
        var result = logic.calculate();
        expect(result.hanzi, '老公');
        
        // Switch to Male
        logic.setUserGender(Gender.male);
        result = logic.calculate();
        // m_husband does not exist in map.
        expect(result.english, 'Unknown Relative');
    });
  });
}
