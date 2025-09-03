import 'package:flutter/material.dart';
import 'package:meteo/model/api_response.dart';
import 'package:meteo/services/data_converter.dart';

class CurrentWeather extends StatelessWidget{

  ForeCast foreCast;

  CurrentWeather({super.key, required this.foreCast});

  @override
  Widget build(BuildContext context) {
    Size size=MediaQuery.of(context).size;
    return Container(
      width: size.width,
      height: size.height/3,
      padding: const EdgeInsets.all(8),
      child: Card(
        elevation: 8,
        child: Container(
          padding: const EdgeInsets.all(8),
          child: Column(
            children: [
              Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.network(DataConverter().fromIcon(foreCast.weather.first.icon)),
                  Text("${foreCast.main.temp.toInt()} °C",style: Theme.of(context).textTheme.headlineLarge,)
                ],
              ),
              const Spacer(),
              Text(foreCast.weather.first.description,style: Theme.of(context).textTheme.headlineMedium,),
              Text("Min : ${foreCast.main.temp_min.toInt()} °C - Max:${foreCast.main.temp_max} °C",style: Theme.of(context).textTheme.headlineSmall,)
            ],
          ),
        ),
      ),
    );
  }
}