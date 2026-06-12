import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class SubmitButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final String label;
  final double width;
  final Color? backgroundColor;
  final double borderRadius;
  final EdgeInsetsGeometry padding;
  final TextStyle? textStyle;
  final bool isLoading;
  final double loaderSize;
  final Color loaderColor;
  final double? height;
  final bool shouldwidthConsider;

  const SubmitButton({
    super.key,
    this.onPressed,
    this.label = 'SUBMIT',
    this.width = 230,
    this.backgroundColor,
    this.borderRadius = 30,
    this.padding = const EdgeInsets.symmetric(vertical: 14),
    this.textStyle,
    this.isLoading = false,
    this.loaderSize = 30,
    this.loaderColor = Colors.white,
    this.height,
    this.shouldwidthConsider = true,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isLoading ? null : onPressed,
      child: Container(
        width: shouldwidthConsider ? width : null,
        height: height ?? 52,
        padding: padding,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: Center(
          child: isLoading
              ? LoadingAnimationWidget.staggeredDotsWave(
                  color: Colors.white,
                  size: loaderSize,
                )
              : Text(
                  label,
                  style:
                      textStyle ??
                      const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.8,
                      ),
                ),
        ),
      ),
    );
  }
}
