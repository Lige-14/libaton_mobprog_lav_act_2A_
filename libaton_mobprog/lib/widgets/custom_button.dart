import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.outlined = false,
    this.icon,
  });

  final String label;
  final VoidCallback onPressed;
  final bool outlined;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final style = ButtonStyle(
      foregroundColor: WidgetStateProperty.resolveWith(
        (states) => outlined ? fbPrimary : fbTextColorWhite,
      ),
      backgroundColor: WidgetStateProperty.resolveWith(
        (states) => outlined ? Colors.white : fbPrimary,
      ),
      padding: WidgetStateProperty.all(
        EdgeInsets.symmetric(
          horizontal: ScreenUtil().setWidth(12),
          vertical: ScreenUtil().setHeight(8),
        ),
      ),
      shape: WidgetStateProperty.all(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(ScreenUtil().setSp(10)),
          side: const BorderSide(color: fbPrimary),
        ),
      ),
    );

    if (icon != null) {
      return outlined
          ? OutlinedButton.icon(
              onPressed: onPressed,
              style: style,
              icon: Icon(icon),
              label: Text(label),
            )
          : ElevatedButton.icon(
              onPressed: onPressed,
              style: style,
              icon: Icon(icon),
              label: Text(label),
            );
    }

    return outlined
        ? OutlinedButton(onPressed: onPressed, style: style, child: Text(label))
        : ElevatedButton(
            onPressed: onPressed,
            style: style,
            child: Text(label),
          );
  }
}
