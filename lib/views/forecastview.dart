import 'package:flutter/material.dart';
import 'package:meteo/model/GroupedWeather.dart';
import 'package:meteo/model/api_response.dart';
import 'package:meteo/services/data_converter.dart';
import 'package:meteo/views/currentweather.dart';
import 'package:meteo/views/dailytile.dart';

class ForeCastView extends StatelessWidget{

  final ApiResponse response;

  const ForeCastView({super.key, required this.response});



  @override
  Widget build(BuildContext context) {

    List<GroupWeather> byDay=DataConverter().byDay(response);

    return Column(
      children: [
        CurrentWeather(foreCast: response.list.first),
        Expanded(
            child: ListView.builder(
                itemBuilder: ((c,i)=>DailyTile(day: byDay[i])),
                itemCount: byDay.length
            )
        ),
      ],
    );
  }
}