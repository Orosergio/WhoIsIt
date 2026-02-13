import '../models/relative.dart';

class CalculatorLogic {
  final List<RelativeInput> _inputSequence = [];
  Gender _userGender = Gender.male;

  // Flattened Key-Value Map
  // Key format: "gender_relativeId_relativeId..."
  // Gender: m = male, f = female
  static final Map<String, RelativeResult> _relationshipMap = {
    // Self
    'm': const RelativeResult(hanzi: '我', pinyin: 'Wǒ', english: 'Me', emoji: '👨'),
    'f': const RelativeResult(hanzi: '我', pinyin: 'Wǒ', english: 'Me', emoji: '👩'),
    
    // Immediate Family (Base)
    'm_baba': const RelativeResult(hanzi: '爸爸', pinyin: 'Bàba', english: 'Father', emoji: '👨'),
    'f_baba': const RelativeResult(hanzi: '爸爸', pinyin: 'Bàba', english: 'Father', emoji: '👨'),
    'm_mama': const RelativeResult(hanzi: '妈妈', pinyin: 'Māma', english: 'Mother', emoji: '👩'),
    'f_mama': const RelativeResult(hanzi: '妈妈', pinyin: 'Māma', english: 'Mother', emoji: '👩'),
    'm_gege': const RelativeResult(hanzi: '哥哥', pinyin: 'Gēge', english: 'Older Brother', emoji: 'jh'),
    'f_gege': const RelativeResult(hanzi: '哥哥', pinyin: 'Gēge', english: 'Older Brother', emoji: 'jh'),
    'm_jiejie': const RelativeResult(hanzi: '姐姐', pinyin: 'Jiějie', english: 'Older Sister', emoji: '👩'),
    'f_jiejie': const RelativeResult(hanzi: '姐姐', pinyin: 'Jiějie', english: 'Older Sister', emoji: '👩'),
    'm_didi': const RelativeResult(hanzi: '弟弟', pinyin: 'Dìdi', english: 'Younger Brother', emoji: 'jh'),
    'f_didi': const RelativeResult(hanzi: '弟弟', pinyin: 'Dìdi', english: 'Younger Brother', emoji: 'jh'),
    'm_meimei': const RelativeResult(hanzi: '妹妹', pinyin: 'Mèimei', english: 'Younger Sister', emoji: '👩'),
    'f_meimei': const RelativeResult(hanzi: '妹妹', pinyin: 'Mèimei', english: 'Younger Sister', emoji: '👩'),
    'm_wife': const RelativeResult(hanzi: '老婆', pinyin: 'Lǎopó', english: 'Wife', emoji: '👩'),
    'f_husband': const RelativeResult(hanzi: '老公', pinyin: 'Lǎogōng', english: 'Husband', emoji: '👨'),
    'm_son': const RelativeResult(hanzi: '儿子', pinyin: 'Érzi', english: 'Son', emoji: 'jh'),
    'f_son': const RelativeResult(hanzi: '儿子', pinyin: 'Érzi', english: 'Son', emoji: 'jh'),
    'm_daughter': const RelativeResult(hanzi: '女儿', pinyin: 'Nǚ\'ér', english: 'Daughter', emoji: '👩'),
    'f_daughter': const RelativeResult(hanzi: '女儿', pinyin: 'Nǚ\'ér', english: 'Daughter', emoji: '👩'),

    // Paternal (Father's side)
    'm_baba_baba': const RelativeResult(hanzi: '爷爷', pinyin: 'Yéye', english: 'Paternal Grandfather', emoji: '👴'),
    'f_baba_baba': const RelativeResult(hanzi: '爷爷', pinyin: 'Yéye', english: 'Paternal Grandfather', emoji: '👴'),
    'm_baba_mama': const RelativeResult(hanzi: '奶奶', pinyin: 'Nǎinai', english: 'Paternal Grandmother', emoji: '👵'),
    'f_baba_mama': const RelativeResult(hanzi: '奶奶', pinyin: 'Nǎinai', english: 'Paternal Grandmother', emoji: '👵'),
    'm_baba_gege': const RelativeResult(hanzi: '伯伯', pinyin: 'Bóbo', english: 'Father\'s Older Brother (Uncle)', emoji: '👨'),
    'f_baba_gege': const RelativeResult(hanzi: '伯伯', pinyin: 'Bóbo', english: 'Father\'s Older Brother (Uncle)', emoji: '👨'),
    'm_baba_didi': const RelativeResult(hanzi: '叔叔', pinyin: 'Shūshu', english: 'Father\'s Younger Brother (Uncle)', emoji: '👨'),
    'f_baba_didi': const RelativeResult(hanzi: '叔叔', pinyin: 'Shūshu', english: 'Father\'s Younger Brother (Uncle)', emoji: '👨'),
    'm_baba_jiejie': const RelativeResult(hanzi: '姑妈', pinyin: 'Gūmā', english: 'Father\'s Older Sister (Aunt)', emoji: '👩'),
    'f_baba_jiejie': const RelativeResult(hanzi: '姑妈', pinyin: 'Gūmā', english: 'Father\'s Older Sister (Aunt)', emoji: '👩'),
    'm_baba_meimei': const RelativeResult(hanzi: '姑姑', pinyin: 'Gūgu', english: 'Father\'s Younger Sister (Aunt)', emoji: '👩'),
    'f_baba_meimei': const RelativeResult(hanzi: '姑姑', pinyin: 'Gūgu', english: 'Father\'s Younger Sister (Aunt)', emoji: '👩'),

    // Maternal (Mother's side)
    'm_mama_baba': const RelativeResult(hanzi: '外公', pinyin: 'Wàigōng', english: 'Maternal Grandfather (Grandpa)', emoji: '👴'),
    'f_mama_baba': const RelativeResult(hanzi: '外公', pinyin: 'Wàigōng', english: 'Maternal Grandfather (Grandpa)', emoji: '👴'),
    'm_mama_mama': const RelativeResult(hanzi: '外婆', pinyin: 'Wàipó', english: 'Maternal Grandmother (Grandma)', emoji: '👵'),
    'f_mama_mama': const RelativeResult(hanzi: '外婆', pinyin: 'Wàipó', english: 'Maternal Grandmother (Grandma)', emoji: '👵'),
    'm_mama_gege': const RelativeResult(hanzi: '舅舅', pinyin: 'Jiùjiu', english: 'Mother\'s Brother (Uncle)', emoji: '👨'),
    'f_mama_gege': const RelativeResult(hanzi: '舅舅', pinyin: 'Jiùjiu', english: 'Mother\'s Brother (Uncle)', emoji: '👨'),
    'm_mama_didi': const RelativeResult(hanzi: '舅舅', pinyin: 'Jiùjiu', english: 'Mother\'s Brother (Uncle)', emoji: '👨'),
    'f_mama_didi': const RelativeResult(hanzi: '舅舅', pinyin: 'Jiùjiu', english: 'Mother\'s Brother (Uncle)', emoji: '👨'),
    'm_mama_jiejie': const RelativeResult(hanzi: '姨妈', pinyin: 'Yímā', english: 'Mother\'s Older Sister (Aunt)', emoji: '👩'),
    'f_mama_jiejie': const RelativeResult(hanzi: '姨妈', pinyin: 'Yímā', english: 'Mother\'s Older Sister (Aunt)', emoji: '👩'),
    'm_mama_meimei': const RelativeResult(hanzi: '姨姨', pinyin: 'Yíyi', english: 'Mother\'s Younger Sister (Aunt)', emoji: '👩'),
    'f_mama_meimei': const RelativeResult(hanzi: '姨姨', pinyin: 'Yíyi', english: 'Mother\'s Younger Sister (Aunt)', emoji: '👩'),
    
    // Siblings' children (Nieces/Nephews) - Context dependent on user gender
    // Male User (Brother)
    'm_gege_son': const RelativeResult(hanzi: '侄子', pinyin: 'Zhízi', english: 'Brother\'s Son (Paternal Nephew)', emoji: 'jh'),
    'm_gege_daughter': const RelativeResult(hanzi: '侄女', pinyin: 'Zhínǚ', english: 'Brother\'s Daughter (Paternal Niece)', emoji: '👩'),
    'm_didi_son': const RelativeResult(hanzi: '侄子', pinyin: 'Zhízi', english: 'Brother\'s Son (Paternal Nephew)', emoji: 'jh'),
    'm_didi_daughter': const RelativeResult(hanzi: '侄女', pinyin: 'Zhínǚ', english: 'Brother\'s Daughter (Paternal Niece)', emoji: '👩'),
    'm_jiejie_son': const RelativeResult(hanzi: '外甥', pinyin: 'Wàishēng', english: 'Sister\'s Son (Maternal Nephew)', emoji: 'jh'),
    'm_jiejie_daughter': const RelativeResult(hanzi: '外甥女', pinyin: 'Wàishēngnǚ', english: 'Sister\'s Daughter (Maternal Niece)', emoji: '👩'),
    'm_meimei_son': const RelativeResult(hanzi: '外甥', pinyin: 'Wàishēng', english: 'Sister\'s Son (Maternal Nephew)', emoji: 'jh'),
    'm_meimei_daughter': const RelativeResult(hanzi: '外甥女', pinyin: 'Wàishēngnǚ', english: 'Sister\'s Daughter (Maternal Niece)', emoji: '👩'),
    
    // Female User (Sister)
    'f_gege_son': const RelativeResult(hanzi: '侄子', pinyin: 'Zhízi', english: 'Brother\'s Son (Paternal Nephew)', emoji: 'jh'),
    'f_gege_daughter': const RelativeResult(hanzi: '侄女', pinyin: 'Zhínǚ', english: 'Brother\'s Daughter (Paternal Niece)', emoji: '👩'),
    'f_didi_son': const RelativeResult(hanzi: '侄子', pinyin: 'Zhízi', english: 'Brother\'s Son (Paternal Nephew)', emoji: 'jh'),
    'f_didi_daughter': const RelativeResult(hanzi: '侄女', pinyin: 'Zhínǚ', english: 'Brother\'s Daughter (Paternal Niece)', emoji: '👩'),
    'f_jiejie_son': const RelativeResult(hanzi: '外甥', pinyin: 'Wàishēng', english: 'Sister\'s Son (Maternal Nephew)', emoji: 'jh'),
    'f_jiejie_daughter': const RelativeResult(hanzi: '外甥女', pinyin: 'Wàishēngnǚ', english: 'Sister\'s Daughter (Maternal Niece)', emoji: '👩'),
    'f_meimei_son': const RelativeResult(hanzi: '外甥', pinyin: 'Wàishēng', english: 'Sister\'s Son (Maternal Nephew)', emoji: 'jh'),
    'f_meimei_daughter': const RelativeResult(hanzi: '外甥女', pinyin: 'Wàishēngnǚ', english: 'Sister\'s Daughter (Maternal Niece)', emoji: '👩'),
    
    // Spouses
    'm_gege_wife': const RelativeResult(hanzi: '嫂子', pinyin: 'Sǎozi', english: 'Older Brother\'s Wife', emoji: '👩'),
    'f_gege_wife': const RelativeResult(hanzi: '嫂子', pinyin: 'Sǎozi', english: 'Older Brother\'s Wife', emoji: '👩'),
     'm_didi_wife': const RelativeResult(hanzi: '弟妹', pinyin: 'Dìmèi', english: 'Younger Brother\'s Wife', emoji: '👩'),
    'f_didi_wife': const RelativeResult(hanzi: '弟妹', pinyin: 'Dìmèi', english: 'Younger Brother\'s Wife', emoji: '👩'),
    'm_jiejie_husband': const RelativeResult(hanzi: '姐夫', pinyin: 'Jiěfu', english: 'Older Sister\'s Husband', emoji: '👨'),
    'f_jiejie_husband': const RelativeResult(hanzi: '姐夫', pinyin: 'Jiěfu', english: 'Older Sister\'s Husband', emoji: '👨'),
    'm_meimei_husband': const RelativeResult(hanzi: '妹夫', pinyin: 'Mèifu', english: 'Younger Sister\'s Husband', emoji: '👨'),
    'f_meimei_husband': const RelativeResult(hanzi: '妹夫', pinyin: 'Mèifu', english: 'Younger Sister\'s Husband', emoji: '👨'),

  };

  Gender get userGender => _userGender;
  List<RelativeInput> get inputSequence => List.unmodifiable(_inputSequence);

  void setUserGender(Gender gender) {
    _userGender = gender;
  }

  void addRelative(RelativeInput relative) {
    // Basic validation to prevent infinite loops or nonsensical sequences if needed
    // For MVP, we trust the map to handle validity or return null
    if (_inputSequence.length < 10) { // Safety limit
       _inputSequence.add(relative);
    }
  }

  void backspace() {
    if (_inputSequence.isNotEmpty) {
      _inputSequence.removeLast();
    }
  }

  void clear() {
    _inputSequence.clear();
  }

  RelativeResult calculate() {
    if (_inputSequence.isEmpty) {
        return _relationshipMap[_userGender == Gender.male ? 'm' : 'f']!;
    }

    final keyBuffer = StringBuffer();
    keyBuffer.write(_userGender == Gender.male ? 'm' : 'f');
    
    for (var relative in _inputSequence) {
      keyBuffer.write('_');
      keyBuffer.write(relative.id);
    }
    
    final key = keyBuffer.toString();
    
    return _relationshipMap[key] ?? const RelativeResult(
      hanzi: '未知',
      pinyin: 'Wèizhī',
      english: 'Unknown Relative',
      emoji: '❓',
    );
  }
  
  String get currentPath {
      if (_inputSequence.isEmpty) return 'Me';
      return 'Me > ' + _inputSequence.map((e) => e.label).join(' > ');
  }
}
