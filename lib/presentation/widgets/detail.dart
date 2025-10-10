import 'dart:ui';

import 'package:flutter/material.dart';

import 'package:weather_app/core/theme.dart';

class DetailWidget extends StatelessWidget {
  const DetailWidget({super.key, required this.data, required this.iconImage});
  final String data;
  final String iconImage;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.3),
            borderRadius: BorderRadius.circular(20),
          ),
          child: ListTile(
            leading: Image.asset(
              iconImage,
              width: 30,
              height: 30,
              fit: BoxFit.contain,
            ),
            title: Text(
              data,
              style: AppTheme.lightTheme.textTheme.bodyMedium!.copyWith(
                fontSize: 18,
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
