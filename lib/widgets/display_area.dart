import 'package:flutter/material.dart';
import '../models/relative.dart';

class DisplayArea extends StatelessWidget {
  final String path;
  final RelativeResult result;

  const DisplayArea({
    super.key,
    required this.path,
    required this.result,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
      alignment: Alignment.bottomRight,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            path,
            style: const TextStyle(
              fontSize: 18,
              color: Colors.grey,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.right,
          ),
          const SizedBox(height: 16),
          Text(
            result.hanzi,
            style: const TextStyle(
              fontSize: 80,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
              height: 1.0,
            ),
          ),
          const SizedBox(height: 8),
           Text(
            result.pinyin,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w400,
              color: Colors.black54,
            ),
          ),
           const SizedBox(height: 4),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
                if (result.emoji != null) ...[
                    Text(result.emoji!, style: const TextStyle(fontSize: 20)),
                    const SizedBox(width: 8),
                ],
                Text(
                    result.english,
                    style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    color: Colors.black45,
                    ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
