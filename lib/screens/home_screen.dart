import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import '../logic/calculator_logic.dart';
import '../models/relative.dart';
import '../widgets/display_area.dart';
import '../widgets/control_bar.dart';
import '../widgets/keypad.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final CalculatorLogic _logic = CalculatorLogic();
  final FlutterTts _flutterTts = FlutterTts();
  
  String _currentPath = "Me";
  RelativeResult _currentResult = const RelativeResult(
      hanzi: '我', pinyin: 'Wǒ', english: 'Me', emoji: '😊'
  );

  @override
  void initState() {
    super.initState();
    _initTts();
    _updateState();
  }

  Future<void> _initTts() async {
    // Try multiple locale codes — Android TTS engines vary in what they accept
    final chineseLocales = ["zh-CN", "zh", "cmn-CN", "zh-TW"];
    bool languageSet = false;

    for (final locale in chineseLocales) {
      final result = await _flutterTts.setLanguage(locale);
      if (result == 1) {
        languageSet = true;
        break;
      }
    }

    if (!languageSet) {
      // Fallback: try to find any Chinese voice from the available voices
      final voices = await _flutterTts.getVoices;
      if (voices is List) {
        for (final voice in voices) {
          final locale = voice['locale']?.toString() ?? '';
          if (locale.startsWith('zh') || locale.startsWith('cmn')) {
            await _flutterTts.setVoice({
              "name": voice['name'].toString(),
              "locale": locale,
            });
            languageSet = true;
            break;
          }
        }
      }
    }

    await _flutterTts.setSpeechRate(0.4); // Slightly slower for clarity
    await _flutterTts.setPitch(1.0);
  }

  void _updateState() {
    setState(() {
      _currentPath = _logic.currentPath;
      _currentResult = _logic.calculate();
    });
  }

  void _onRelativePressed(RelativeInput input) {
    _logic.addRelative(input);
    _updateState();
  }

  void _onEqualPressed() {
    _speakContent();
  }

  Future<void> _speakContent() async {
    if (_currentResult.hanzi.isNotEmpty) {
      // Re-set language before speaking to prevent engine resets
      await _flutterTts.setLanguage("zh-CN");
      await _flutterTts.speak(_currentResult.hanzi);
    }
  }

  void _onGenderChanged(Gender gender) {
    setState(() {
      _logic.setUserGender(gender);
      _updateState();
    });
  }

  void _onClear() {
    _logic.clear();
    _updateState();
  }

  void _onBackspace() {
    _logic.backspace();
    _updateState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Top Display (40%)
            Expanded(
              flex: 4,
              child: DisplayArea(
                path: _currentPath,
                result: _currentResult,
              ),
            ),
            
            // Middle Control Bar
            ControlBar(
              selectedGender: _logic.userGender,
              onGenderChanged: _onGenderChanged,
              onClear: _onClear,
              onBackspace: _onBackspace,
            ),
            
            // Bottom Keypad (60... well remaining space)
            Expanded(
              flex: 6,
              child: Keypad(
                onRelativePressed: _onRelativePressed,
                onEqualPressed: _onEqualPressed,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
