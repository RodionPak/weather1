import 'package:flutter/material.dart';

class HourTempWidget extends StatelessWidget {
  final String temp;
  final String image;
  final String hours;

  const HourTempWidget({
    required this.temp,
    required this.image,
    required this.hours,
    super.key});

  @override
  Widget build(BuildContext context) {
    return Container(

      height: 88,
      width: 62,

      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadiusGeometry.circular(17),
      ),
      child: Stack(
        children: [
          Positioned(
            top: 6,
            right: 0,
            left: 0,
            child: Center(
              child: Text(
                hours,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ),
          Positioned(right: 0,
              left: 0,
              bottom: 7,child: Image.asset(image, width: 77, height: 77)),
          Positioned(
            right: 0,
            left: 0,
            bottom: 5,
            child: Center(
              child: Text(
                temp,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
