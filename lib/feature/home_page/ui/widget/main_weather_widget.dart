import 'package:flutter/material.dart';

class MainWeatherWidget extends StatelessWidget {
  final String city;
  final String temperature;
  final String weather;
  final String image;
  final String date;

  const MainWeatherWidget({
    required this.city,
    required this.temperature,
    required this.weather,
    required this.image,
    required this.date,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 28),
      height: 186,

      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadiusGeometry.circular(40),
        boxShadow: [
          BoxShadow(
            offset: const Offset(0, 10),
            color: Colors.grey,
            blurRadius: 25,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20),
                FittedBox(
                  child: Text(
                    date,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                SizedBox(height: 1),
                FittedBox(
                  child: Text(
                    city,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                SizedBox(height: 1),
                FittedBox(
                  child: Text(
                    temperature,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 64,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                SizedBox(height: 0),
                FittedBox(
                  child: Text(
                    weather,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Flexible(child: Image.asset(image, width: 163, height: 156)),
        ],
      ),
    );
  }
}