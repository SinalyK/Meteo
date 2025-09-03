import 'dart:convert';

import 'package:http/http.dart';
import 'package:meteo/model/api_response.dart';
import 'package:meteo/model/geo_position.dart';
import 'package:meteo/services/api_key.dart';

class ApiService{
  String baseUrl="https://api.openweathermap.org/data/2.5/forecast";
  String lat="lat=";
  String lon="lon=";
  String appid="appid=";
  String lang="lang=fr";
  String units="units=metric";

  String prepareQuery(GeoPosition position){
    final geoLat=position.lat;
    final geoLong=position.long;

    return "$baseUrl?$lat$geoLat&$lon$geoLong&$units&$lang&$appid$API";
  }

  Future<ApiResponse> callApi(GeoPosition position) async{
    final queryString=prepareQuery(position);
    final uri=Uri.parse(queryString);
    final call=await get(uri);
    Map<String,dynamic> map=jsonDecode(call.body);
    return ApiResponse.fromJson(map);
  }
}