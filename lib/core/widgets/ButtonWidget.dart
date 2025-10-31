import 'package:flutter/material.dart';

class ButtonWidget extends StatelessWidget {
  const ButtonWidget({
    super.key,
    this.content,
    this.textStyle,
    this.onclick,
    this.padding,
    this.icon,
  });
  final Widget? icon;
  final TextStyle? textStyle;
  final String? content;
  final Function? onclick;
  final EdgeInsetsGeometry? padding;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () => onclick == null ? () {} : onclick!(),
      child: Padding(
        padding: padding ?? const EdgeInsets.symmetric(horizontal: 10),
        child: Center(
          child: Row(
            children: [
              icon ?? SizedBox(),
              SizedBox(width: 8),
              Text(content ?? ""),
            ],
          ),
        ),
      ),
    );
  }
}
