import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';

class CalcButton extends StatefulWidget {
  final String title;
  final Color backGround;
  final Color text;
  final int flex;
  final bool isIcon;
  final ValueChanged<String> onButtonClick;

  const CalcButton({
    super.key,
    required this.title,
    this.backGround = AppColors.darkGrey,
    this.text = AppColors.numBlue,
    this.flex = 1,
    this.isIcon = false,
    required this.onButtonClick,
  });

  @override
  State<CalcButton> createState() => _CalcButtonState();
}

class _CalcButtonState extends State<CalcButton> with SingleTickerProviderStateMixin {
  double _scale = 1.0;

  void _onTapDown(TapDownDetails details) {
    setState(() {
      _scale = 0.9;
    });
  }

  void _onTapUp(TapUpDetails details) {
    setState(() {
      _scale = 1.0;
    });
    widget.onButtonClick(widget.title);
  }

  void _onTapCancel() {
    setState(() {
      _scale = 1.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: widget.flex,
      child: GestureDetector(
        onTapDown: _onTapDown,
        onTapUp: _onTapUp,
        onTapCancel: _onTapCancel,
        child: AnimatedScale(
          scale: _scale,
          duration: const Duration(milliseconds: 100),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 11),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: widget.backGround,
              borderRadius: BorderRadius.circular(16),
            ),
            padding: const EdgeInsets.symmetric(vertical: 13),
            child: widget.isIcon
                ? const Icon(Icons.highlight_remove_outlined,
                color: Colors.white, size: 35)
                : Text(
              widget.title,
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 24,
                color: widget.text,
                fontFamily: "poppins",
              ),
            ),
          ),
        ),
      ),
    );
  }
}
