import 'package:flutter/material.dart';

class PotentialWeatherWidget extends StatelessWidget {

  final String name;
  final Widget child;

  const PotentialWeatherWidget({

    super.key, required this.child, required this.name,
  });

  @override
  Widget build(BuildContext context) {
    return Container(


      decoration: BoxDecoration(
        color: Color(0xFF161616),
        borderRadius: BorderRadiusGeometry.circular(34),

      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 28),
          Text(
            name,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700,color: Colors.white),
          ),
          Padding(

            padding: const EdgeInsets.symmetric(horizontal: 27),
            child:child,
          ),
        ],
      ),
    );
  }
}
