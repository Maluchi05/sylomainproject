import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sylo/view/components/custom_text.dart';
import 'package:sylo/view/components/image_view.dart';

class FaqItem {
  final String question;
  final String answer;

  FaqItem({required this.question, required this.answer});
}

class FaqTile extends StatefulWidget {
  final List<FaqItem> faqItems;
  final String plusIconPath;
  final String minusIconPath;

  const FaqTile({
    super.key,
    required this.faqItems,
    required this.plusIconPath,
    required this.minusIconPath,
  });

  @override
  State<FaqTile> createState() => _FaqTileState();
}

class _FaqTileState extends State<FaqTile> {
  late List<bool> _isOpen;

  @override
  void initState() {
    super.initState();
    _isOpen = List<bool>.filled(widget.faqItems.length, false);
  }

  @override
  void didUpdateWidget(covariant FaqTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.faqItems.length != widget.faqItems.length) {
      _isOpen = List<bool>.filled(widget.faqItems.length, false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ExpansionPanelList(
      elevation: 0,
      expandedHeaderPadding: EdgeInsets.zero,
      expansionCallback: (index, isExpanded) {
        setState(() {
          _isOpen[index] = !_isOpen[index];
        });
      },
      children: widget.faqItems.asMap().entries.map((entry) {
        final index = entry.key;
        final item = entry.value;

        return ExpansionPanel(
          isExpanded: _isOpen[index],
          canTapOnHeader: true,
          headerBuilder: (context, isExpanded) {
            return Padding(
              padding: EdgeInsets.symmetric(vertical: 24.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: TextView(
                      text: item.question,
                      fontWeight: FontWeight.bold,
                      fontSize: 16.spMin,
                    ),
                  ),
                  ImageView.svg(
                    _isOpen[index]
                        ? widget.minusIconPath
                        : widget.plusIconPath,
                    width: 20.w,
                    height: 20.h,
                  ),
                ],
              ),
            );
          },
          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            child: TextView(
              text: item.answer,
              fontSize: 14.spMin,
              fontWeight: FontWeight.normal,
              color: Colors.black87,
            ),
          ),
        );
      }).toList(),
    );
  }
}
