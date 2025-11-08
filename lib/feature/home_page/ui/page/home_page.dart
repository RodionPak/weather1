import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

import 'package:flutter_bloc/flutter_bloc.dart';


import '../../../../Core/utils/date_time_utils.dart';
import '../../../app/routing/routing_path.dart';
import '../state/home_page_bloc.dart';
import '../widget/current_weather_widget.dart';
import '../widget/hour_temp_widget.dart';
import '../widget/main_weather_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    context.read<HomePageBloc>().add(GetWeatherByCordEvent());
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
      body: BlocBuilder<HomePageBloc, HomePageState>(
        builder: (context, state) {
          if(state is LoadingState){
            return Center(child: CircularProgressIndicator());

          }
          if(state is HomePageSuccessLoadState){
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: Column(
                children: [
                  SizedBox(height: 30),
                  MainWeatherWidget(
                    city: state.weatherModel.name,
                    temperature: '${state.weatherModel.main.temp.toString()}°',
                    weather:  state.weatherModel.weather.first.main,
                    image: 'assets/images/thundercloud.png',
                    date: DateTimeUtils.convertDataTime(DateTime.now()),
                  ),
                  SizedBox(height: 17),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Today',
                        style: TextStyle(
                          color: Color(0xFF4B4A4B),
                          fontSize: 21,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          context.go(RoutePath.detailWeatherPage);
                        },
                        child: Text(
                          'Next 14 Days  >',
                          style: TextStyle(
                            color: Color(0xFF4B4A4B),
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 29),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    children: [
                      CurrentWeatherWidget(
                        image: 'assets/images/Sunny rainy.png',
                        title:  state.weatherModel.weather.first.main,
                      ),
                      CurrentWeatherWidget(
                        image: 'assets/images/Sunny rainy.png',
                        value: '${state.weatherModel.main.humidity.toString()}%',
                        title: 'Humidity' ,
                      ),
                      CurrentWeatherWidget(
                        image: 'assets/images/Sunny rainy.png',
                        value: '${state.weatherModel.wind.speed.toString()} км/ч',
                        title: 'Wind',
                      ),
                    ],
                  ),
                  SizedBox(height: 48),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        'Temperature',
                        style: TextStyle(
                          color: Color(0xFF4B4A4B),
                          fontSize: 21,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 19),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      HourTempWidget(
                        temp: '123321',
                        image: 'assets/images/Sunny rainy.png',
                        hours: '123321',
                      ),
                      HourTempWidget(
                        temp: '123321',
                        image: 'assets/images/Sunny rainy.png',
                        hours: '123321',
                      ),
                      HourTempWidget(
                        temp: '123321',
                        image: 'assets/images/Sunny rainy.png',
                        hours: '123321',
                      ),
                      HourTempWidget(
                        temp: '123321',
                        image: 'assets/images/Sunny rainy.png',
                        hours: '123321',
                      ),
                    ],
                  ),


                ],
              ),
            );

          }
         return SizedBox.shrink();
        },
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
