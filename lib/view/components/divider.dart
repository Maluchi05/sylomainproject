import 'package:flutter/material.dart';
import 'package:sylo/src/config.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sylo/src/providers.dart';

class QmDivider extends ConsumerWidget {
  const QmDivider({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(themeViewModel);
    return Divider(
      thickness: 0.4.w,
      height: 0.r,


    );
  }
}
