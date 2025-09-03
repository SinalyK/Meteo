import 'package:flutter/services.dart';
import 'package:geocoding/geocoding.dart' as geocoding;
import 'package:location/location.dart';
import 'package:meteo/model/geo_position.dart';

import '../model/geo_position.dart';

class LocationService{
  //Get Position

  Future<LocationData?> getPosition() async{
    try{
      Location location=Location();
      return location.getLocation();
    }on PlatformException catch(error){
      print("Erreur de recuperation \n {$error.message}");
      return null;
    }
  }

  //Convertir Position en ville

Future<GeoPosition?> getCity() async{
    final position=await getPosition();
    if(position == null) return null;
    final lat=position.latitude ?? 0.0;
    final long=position.longitude ?? 0.0;

    List<geocoding.Placemark> placemarks=await geocoding.placemarkFromCoordinates(lat, long);
    print(placemarks);
    final firstChoice=placemarks.first;
    final GeoPosition geoPosition=GeoPosition(
        city: firstChoice.locality ?? "",
        lat: lat,
        long: long
    );
    return geoPosition;
}

  //Convertir ville en Position

Future <GeoPosition?> getCoordsFromCity(String city) async{
    final placemarks=await geocoding.locationFromAddress(city);
    if(placemarks.isEmpty)return null;
    final bestChoice=placemarks.first;
    return GeoPosition(city: city, lat: bestChoice.latitude, long: bestChoice.longitude);
  }
}