import 'package:flutter/material.dart';

class CurrentWeatherWidget extends StatelessWidget {
  final String image;
  final String title;
  final String? value;

  const CurrentWeatherWidget({
    required this.image,
    required this.title,
    this.value,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(

      height: 107,
      width: 77,

      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadiusGeometry.circular(17),
      ),
      child: Stack(
        children: [
          Positioned(top:-10,child: Image.asset(image, width: 77, height: 77)),
          if (value != null)
          Positioned(

            right: 0,
            left: 0,
            bottom: 25,
            child: Center(
              child: Text(
                value!,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          Positioned(

            right: 0,
            left: 0,
            bottom: 5,
            child: Center(
              child: Text(
                title,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}