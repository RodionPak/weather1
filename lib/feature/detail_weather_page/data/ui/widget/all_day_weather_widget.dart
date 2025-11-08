import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class AllDayWeatherWidget extends StatelessWidget {
  final String temp;
  final String date;
  final String city;
  final String icon;

  const AllDayWeatherWidget({
    super.key,
    required this.temp,
    required this.date,
    required this.icon,
    required this.city,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          fit: FlexFit.loose,
          child: Center(
            child: Text(
              temp,
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
        ),
        Flexible(
          child: Column(
            children: [
              FittedBox(
                child: Text(
                  city,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
              FittedBox(
                child: Text(
                  date,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),

            ],
          ),
        ),

        Flexible( fit: FlexFit.loose,child: Image.asset(icon, width: 100, height: 87)),
      ],
    );
  }
}

