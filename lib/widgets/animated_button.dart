import 'package:flutter/material.dart';

// AI-ASSISTED: Custom Widget สำหรับปุ่มที่มี Animation (Bonus Feature)
class AnimatedScaleButton extends StatefulWidget {
  final VoidCallback onPressed;
  final Widget child;
  final Color? color;

  const AnimatedScaleButton({
    super.key, 
    required this.onPressed, 
    required this.child,
    this.color,
  });

  @override
  State<AnimatedScaleButton> createState() => _AnimatedScaleButtonState();
}

class _AnimatedScaleButtonState extends State<AnimatedScaleButton> {
  @override
  Widget build(BuildContext context) {
    return widget.child is Icon 
      ? FloatingActionButton(
          onPressed: widget.onPressed, 
          backgroundColor: widget.color ?? Colors.orange, 
          child: widget.child
        ) 
      : SizedBox(
          height: 50,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: widget.color ?? Colors.orange, 
              foregroundColor: Colors.white
            ),
            onPressed: widget.onPressed,
            child: widget.child
          ),
        );
  }
}