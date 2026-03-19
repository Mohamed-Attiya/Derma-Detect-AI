import 'package:flutter/material.dart';
class TypingIndicator extends StatefulWidget
{
  const TypingIndicator({super.key});
  @override
  State<TypingIndicator> createState() => _TypingIndicatorState();
}
class _TypingIndicatorState extends State<TypingIndicator> with SingleTickerProviderStateMixin
{
  late AnimationController _controller;
  late Animation<double> _anim1;
  late Animation<double> _anim2;
  late Animation<double> _anim3;
  @override
  void initState()
  {
    super.initState();
    _controller = AnimationController(duration: const Duration(milliseconds: 900), vsync: this)..repeat();
    _anim1 = Tween(begin: 0.2, end: 1.0).animate(CurvedAnimation(parent: _controller, curve: const Interval(0.0, 0.7, curve: Curves.easeInOut)));
    _anim2 = Tween(begin: 0.2, end: 1.0).animate(CurvedAnimation(parent: _controller, curve: const Interval(0.1, 0.8, curve: Curves.easeInOut)));
    _anim3 = Tween(begin: 0.2, end: 1.0).animate(CurvedAnimation(parent: _controller, curve: const Interval(0.2, 0.9, curve: Curves.easeInOut)));
  }
  @override
  void dispose()
  {
    _controller.dispose();
    super.dispose();
  }
  Widget _dot(Animation<double> anim)
  {
    return FadeTransition(
      opacity: anim,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 2),
        width: 6,
        height: 6,
        decoration: BoxDecoration(
          color: Colors.grey[700],
          shape: BoxShape.circle,
        ),
      ),
    );
  }
  @override
  Widget build(BuildContext context)
  {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children:
      [
        _dot(_anim1),
        _dot(_anim2),
        _dot(_anim3),
      ],
    );
  }
}