import 'package:ff_common_widget/theme/fast_forward_theme.dart';
import 'package:flutter/material.dart';

class LightBox extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final bool withBorder;
  final double? width, height;
  final void Function()? onTap;

  const LightBox({
    super.key,
    required this.child,
    this.padding,
    this.width,
    this.height,
    this.withBorder = true,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.ffPalette;
    final borderRadius = BorderRadius.circular(5);
    final body = Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: const Color(0x09FFFFFF),
        borderRadius: borderRadius,
        border: withBorder
            ? Border.all(
                color: palette.borderSubtle,
              )
            : null,
      ),
      padding:
          padding ??
          const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 10,
          ),
      child: child,
    );
    if (onTap != null) {
      return InkWell(
        onTap: onTap,
        highlightColor: Colors.transparent,
        borderRadius: borderRadius,
        child: body,
      );
    } else {
      return body;
    }
  }
}
