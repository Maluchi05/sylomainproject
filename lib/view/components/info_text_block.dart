import 'package:flutter/material.dart';
import 'package:sylo/view/components/custom_text.dart';

class InfoTextBlock extends StatelessWidget {
  final String title;
  final String content;

  const InfoTextBlock({
    super.key,
    required this.title,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 4.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextView(
            text: title,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
          const SizedBox(height: 6),
          TextView(
            text: content,
            fontSize: 14,
            color: Colors.black87,
           // height: 1.4,
          ),
        ],
      ),
    );
  }
}
