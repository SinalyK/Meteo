import 'package:flutter/material.dart';
import 'package:meteo/model/GroupedWeather.dart';
import 'package:meteo/services/data_converter.dart';

class DailyTile extends StatelessWidget{

  GroupWeather day;
  DailyTile({required this.day});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 7,
      color: Theme.of(context).primaryColorLight,
      child: ListTile(
        trailing: Image.network(DataConverter().fromIcon(day.icon)),
        leading: Text(day.day,style: Theme.of(context).textTheme.headlineMedium,),
        title: Text(day.description),
        subtitle: Text(day.minAndMax()),
      ),
    );
  }
}