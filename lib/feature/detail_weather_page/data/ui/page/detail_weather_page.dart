import 'package:flutter/material.dart';


import '../../../../home_page/ui/widget/current_weather_widget.dart';
import '../../../../home_page/ui/widget/hour_temp_widget.dart';
import '../../../../home_page/ui/widget/main_weather_widget.dart';
import '../widget/all_day_weather_widget.dart';
import '../widget/detail_weather_page_widget.dart';
import '../widget/your_places_widget.dart';

class DetailWeatherPage extends StatefulWidget {
  const DetailWeatherPage({super.key});

  @override
  State<DetailWeatherPage> createState() => _DetailWeatherPage();
}

class _DetailWeatherPage extends State<DetailWeatherPage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7F7F7),
        elevation: 0,
        centerTitle: true,
        actions: [
          SizedBox(width: 14),
          _buildAppBarIcon(Icons.tune),
          Spacer(),
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                _buildAppBarIcon(Icons.notifications_none),
                Positioned(
                  right: 10,
                  top: 11,
                  child: Container(
                    width: 7,
                    height: 7,
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28),
        child: ListView(
          shrinkWrap: true,
          children: [
            SearchLocationWidget(),
            SizedBox(height: 19),
            Text(
              'Next Week',
              style: TextStyle(
                color: Color(0xFF4B4A4B),
                fontSize: 21,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: 17),
            PotentialWeatherWidget(
              name: 'Your Places',
              child: Column(
                  children: List.generate(3, (index){ return AllDayWeatherWidget(
                    temp: '27°',
                    date: '15 May 2022',
                    icon: 'assets/images/Sunny rainy.png',
                    city: 'Moscow',
                  );})
              ),
            ),
            SizedBox(height: 16),
            PotentialWeatherWidget(
              name: 'Popular Places',
              child: Column(
                  children: List.generate(7, (index){ return AllDayWeatherWidget(
                    temp: '27°',
                    date: '15 May 2022',
                    icon: 'assets/images/Sunny rainy.png',
                    city: 'Moscow',
                  );})
              ),
            ),

          ],
        ),
      ),
    );
  }

  Widget _buildAppBarIcon(IconData icon) {
    return Container(
      height: 54,
      width: 53,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadiusGeometry.circular(17),
        border: Border.all(color: Colors.grey.shade300, width: 2),
      ),
      child: Center(child: Icon(icon, size: 24, color: Colors.black87)),
    );
  }
}
