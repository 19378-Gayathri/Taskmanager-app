import 'package:flutter/material.dart';

import '../theme/tide_theme.dart';

class CustomButton extends StatelessWidget {
  final String title;

  final VoidCallback onPressed;

  const CustomButton({
    super.key,
    required this.title,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,

      height: 55,

      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: TideColors.primary,
          shape: RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(15),
          ),
        ),

        onPressed: onPressed,

        child: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
          ),
        ),
      ),
    );
  }
}