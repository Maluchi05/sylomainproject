import 'package:flutter/material.dart';
import 'package:sylo/src/config.dart';

class CurrencyTextView extends StatelessWidget {
  const CurrencyTextView({
    super.key,
    required this.text,
    this.textOverflow = TextOverflow.ellipsis,
    this.textAlign = TextAlign.left,
    this.onTap,
    this.fontSize,
    this.color,
    this.fontFamily,
    this.fontWeight,
    this.maxLines,
    this.decoration,
    this.wordSpacing,
  });

  final String text;
  final TextOverflow? textOverflow;
  final TextAlign? textAlign;
  final VoidCallback? onTap;
  final int? maxLines;
  final double? fontSize;
  final Color? color;
  final String? fontFamily;
  final FontWeight? fontWeight;
  final TextDecoration? decoration;
  final double? wordSpacing;

  @override
  Widget build(BuildContext context) {
    final parts = text.split('₦');

    return GestureDetector(
      onTap: onTap,
      child: Text.rich(
        TextSpan(
          children: [
            for (int i = 0; i < parts.length; i++) ...[
              if (i != 0)
                TextSpan(
                  text: '₦',
                  style: TextStyle(
                    fontFamily: 'Roboto', // fallback font
                    fontSize: fontSize ?? 14.spMin,
                    fontWeight: fontWeight ?? FontWeight.w400,
                    color: color ?? Theme.of(context).colorScheme.primary,
                    decoration: decoration,
                    wordSpacing: wordSpacing,
                  ),
                ),
              TextSpan(
                text: parts[i],
                style: TextStyle(
                  fontFamily: fontFamily ?? TTexts.satoshiFont,
                  fontSize: fontSize ?? 14.spMin,
                  fontWeight: fontWeight ?? FontWeight.w400,
                  color: color ?? Theme.of(context).colorScheme.primary,
                  decoration: decoration,
                  wordSpacing: wordSpacing,
                ),
              ),
            ]
          ],
        ),
        textAlign: textAlign,
        overflow: textOverflow,
        maxLines: maxLines,
      ),
    );
  }
}
