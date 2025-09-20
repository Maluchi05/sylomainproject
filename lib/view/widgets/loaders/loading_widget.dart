
import 'package:flutter/material.dart';
import 'package:loading_indicator/loading_indicator.dart';
import 'package:sylo/src/components.dart';
import 'package:sylo/src/config.dart';



class LoadingWidget extends StatelessWidget {
  const LoadingWidget({super.key, this.isLoading = false, required this.child, this.showText=true, this.title});
  final bool isLoading;
  final Widget child;
  final bool? showText;
  final String? title;

  @override
  Widget build(BuildContext context) {

    return Material(
      child: PopScope(
        onPopInvokedWithResult:  (didPop, val) async => isLoading? false:true,
        child: Stack(
          children: [
            child,
            Positioned.fill(
              child: Visibility(
                visible: isLoading,
                child: ColoredBox(
                  color: AppColors.kBackgroundDark.withValues(alpha: 0.85),
                  child:  Center(
                    child:  Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Lottie.asset(
                        //   'assets/animation/debbo_loader.json',
                        //   width: 154.w,
                        //   height: 154.h,
                        //   fit: BoxFit.fill,
                        // ),
                        SizedBox( width: 100.w, height: 100.w,
                            child: LoadingIndicator( indicatorType: Indicator.orbit, )),
                        SizedBox(
                          height: 12.h,
                        ),
                        showText == true
                            ? TextView(
                          text:  title ?? TTexts.holdMomentText,
                          fontWeight: FontWeight.w600,
                          fontSize: 18.spMin,
                          color: Colors.white,
                        )
                            : Container()
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}




class AnimatedHeartbeat extends StatefulWidget {
  final Widget child;
  final Duration duration;

  const AnimatedHeartbeat({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 1500),
  });


  @override
  State<AnimatedHeartbeat> createState() => _AnimatedHeartbeatState();
}

class _AnimatedHeartbeatState extends State<AnimatedHeartbeat> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.duration,
      vsync: this,
    )..repeat();

    _animation = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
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
      animation: _animation,
      builder: (context, child) {
        return Transform.scale(
          scale: _animation.value,
          child: child,
        );
      },
      child: widget.child,
    );
  }
}




class PulseLoader extends StatefulWidget {
  const PulseLoader({super.key});

  @override
  State<PulseLoader> createState() => _PulseLoaderState();
}

class _PulseLoaderState extends State<PulseLoader> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 700),
      vsync: this, // Required for SingleTickerProviderStateMixin
    )..repeat(reverse: true);

    _animation = Tween<double>(begin: 1.0, end: 1.1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut, // Smooth in-and-out effect
      ),
    );
  }

  @override
  void dispose() {
    // Clean up the controller to prevent memory leaks
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _animation,
      child: Image.asset(
        AppImagesPngs.iconLoader,
        height: 80.h,
        width: 80.w,
      ),
    );
  }
}