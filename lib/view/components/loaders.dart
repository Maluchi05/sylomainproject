import 'package:flutter/material.dart';
import 'package:sylo/src/config.dart';


final loaderOne = Padding(
  padding: const EdgeInsets.all(24.0),
  child: Center(
    child: _AnimatedLoader(),
  ),
);

class _AnimatedLoader extends StatefulWidget {
  const _AnimatedLoader({Key? key}) : super(key: key);

  @override
  State<_AnimatedLoader> createState() => _AnimatedLoaderState();
}

class _AnimatedLoaderState extends State<_AnimatedLoader>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..repeat(reverse: true);

    _scaleAnimation = Tween<double>(begin: 0.9, end: 1.1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _scaleAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [
                  AppColors.kPrimary1.withOpacity(0.6),
                  AppColors.kPrimary1,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.kPrimary1.withOpacity(0.3),
                  blurRadius: 16,
                  spreadRadius: 6,
                ),
              ],
            ),
            child: const Padding(
              padding: EdgeInsets.all(12.0),
              child: CircularProgressIndicator(
                strokeWidth: 4,
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                backgroundColor: Colors.transparent,
              ),
            ),
          ),
        );
      },
    );
  }
}











/*
import 'package:sylo/src/config.dart';
import 'package:flutter/material.dart';

 const loaderOne = Padding(
    padding: EdgeInsets.all(18.0),
    child: CircularProgressIndicator(
      color: AppColors.kPrimary1,
      backgroundColor: Colors.white,
    ));

 */
