import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sylo/src/components.dart';
import 'package:sylo/src/config.dart';
import 'package:sylo/src/providers.dart';

class CustomDropDownField extends ConsumerStatefulWidget {
  const CustomDropDownField({
    required this.fieldLabel,
    required this.items,
    super.key,
    this.height,
    this.width,
    this.hint,
    this.controller,
    this.labelHint = '',
    this.spacing,
    this.fontSize,
    this.initialValue,
    this.readOnly = false,
    this.padding,
    this.prefixIcon,
    this.borderColor,
    this.validator,
    this.borderRadius = 8,
    this.enabled = true,
    this.visibleField = true,
    this.borderWidth = 1.0,
    this.focusNode,
    this.showError = false,
    this.errorText,
    this.onChanged,
    this.isFilled = true,
    this.fillColor = Colors.transparent,
  });

  final String? hint;
  final String fieldLabel;
  final String labelHint;
  final double? spacing;
  final TextEditingController? controller;
  final String? initialValue;
  final bool readOnly;
  final EdgeInsetsGeometry? padding;
  final Widget? prefixIcon;
  final Color? borderColor;
  final FormFieldValidator<String>? validator;
  final double borderRadius;
  final bool enabled;
  final bool visibleField;
  final double? width;
  final double? height;
  final FocusNode? focusNode;
  final bool? showError;
  final String? errorText;
  final Function(String?)? onChanged;
  final double? fontSize;
  final bool isFilled;
  final double? borderWidth;
  final Color? fillColor;
  final List<String> items;

  @override
  ConsumerState<CustomDropDownField> createState() =>
      _CustomDropDownFieldState();
}

class _CustomDropDownFieldState extends ConsumerState<CustomDropDownField> {
  @override
  Widget build(BuildContext context) {
    var themeMode = ref.watch(themeViewModel).themeMode;
    final theme = Theme.of(context);
    String? dropdownValue = widget.initialValue;

    return Visibility(
      visible: widget.visibleField,
      child: SizedBox(
        width: widget.width,
        height: widget.height,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextView(
              text: widget.fieldLabel,
              fontSize: 14.spMin,
              fontWeight: FontWeight.w500,
              color: AppColors.kTextGray,
            ),
            SizedBox(
              height: 5.h,
            ),
            DropdownButtonFormField<String>(
              isExpanded: true,
              initialValue: dropdownValue,
              // iconSize: 15.r,
              // icon: Icon(Icons.arrow_drop_down, color: theme.colorScheme.primary, size: 15.r,),
              icon: const Icon(Icons.keyboard_arrow_down, color: AppColors.kSubText400,),
              elevation: 16,
              style: theme.textTheme.bodyMedium!.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w400,
                fontFamily: TTexts.satoshiFont,
                fontSize: widget.fontSize ?? 14.spMin,
              ),
              hint: Text(
                widget.hint.toString(),
                style: theme.textTheme.bodyMedium!.copyWith(
                  color: widget.readOnly
                      ? const Color(0xFFB0B0B0)
                      : const Color(0xFFB0B0B0),
                  fontFamily: TTexts.satoshiFont,
                  fontSize: 12.spMin,
                  fontWeight: FontWeight.w400,
                )
              ),
              decoration: InputDecoration(
                border: widget.readOnly ? InputBorder.none : null,
                // hintText: widget.hint,
                // hintStyle: theme.textTheme.bodyMedium!.copyWith(
                //   color: widget.readOnly
                //       ? const Color(0xFFB0B0B0)
                //       : const Color(0xFFB0B0B0),
                //   fontFamily: satoshiFont,
                //   fontSize: 12.spMin,
                //   fontWeight: FontWeight.w400,
                // ),
                // prefixIcon: widget.prefixIcon != null ? Padding(
                //   padding: const EdgeInsets.only(right: 8.0),  // Adjust the padding as needed
                //   child: widget.prefixIcon,
                // ) : null,
                filled: true,
                fillColor: widget.readOnly
                    ? const Color(0xFFE7E7E7).withValues(alpha: 0.8)
                    : widget.fillColor,
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 12.w, vertical: 13.h),
                enabledBorder: widget.isFilled
                    ? OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(widget.borderRadius),
                        borderSide: BorderSide(
                          color: themeMode == ThemeMode.light
                              ? AppColors.kDisabledButton
                              : AppColors.kDarkSecondary,
                        ),
                      )
                    : InputBorder.none,
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(widget.borderRadius),
                  borderSide: BorderSide(
                      color: theme.primaryColor, width: widget.borderWidth!.spMin),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(widget.borderRadius),
                  borderSide: BorderSide(color: theme.colorScheme.error),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(widget.borderRadius),
                  borderSide: BorderSide(color: theme.colorScheme.error),
                ),
                errorStyle: TextStyle(color: theme.colorScheme.error),
                alignLabelWithHint: true,
                errorMaxLines: 4,
              ),
              onChanged: widget.enabled
                  ? (String? newValue) {
                      setState(() {
                        dropdownValue = newValue;
                      });
                      if (widget.onChanged != null) {
                        widget.onChanged!(newValue);
                      }
                    }
                  : null,
              validator: widget.validator,
              items: widget.items.map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
