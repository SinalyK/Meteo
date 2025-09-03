import 'package:flutter/material.dart';
import 'package:location/location.dart';
import 'package:meteo/model/api_response.dart';
import 'package:meteo/model/geo_position.dart';
import 'package:meteo/services/DataService.dart';
import 'package:meteo/services/api_services.dart';
import 'package:meteo/services/location_service.dart';
import 'package:meteo/views/addCityView.dart';
import 'package:meteo/views/dataview.dart';
import 'package:meteo/views/drawer_view.dart';
import 'package:meteo/views/forecastview.dart';

class HomeView extends StatefulWidget{
  const HomeView({super.key});

  @override
  State<StatefulWidget> createState() {
    return HomeState();
  }
}

class HomeState extends State<HomeView>{
     GeoPosition? locationData;
     GeoPosition? positionToCall;
     ApiResponse? response;
     List<String> cities=[];
  @override
  void initState() {
    getUserLocation();
    updateCities();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(positionToCall?.city??"Ville"),
        backgroundColor: Colors.lightBlue,
      ),
      drawer: DrawerView(myPosition: locationData, cities: cities, onTap: onTap,onDelete: removeCity,),
      body: Column(
        children: [
          AddCityView(onAddCity: onAddCity),
        Expanded(
            child:(response ==null )
                ? NoDataView()
                : ForeCastView(response: response!)
        )
        ],
      )
    );
  }

  //obtenir Position via GPS
  getUserLocation() async{
    final loc=await LocationService().getCity();
    if(loc !=null){
      setState(() {
        locationData=loc;
        positionToCall=loc;
      });
      callApi();
    }
  }

  //callAPI

     callApi() async{
    if(positionToCall==null)return;
       response=await ApiService().callApi(positionToCall!);
       setState(() {

       });
     }

//Nouvelle ville
  onTap(String string) async{
    Navigator.of(context).pop();
    removeKeyBoard();
    if(string == locationData?.city){
      positionToCall=locationData;
      callApi();
    }else{
      positionToCall=await LocationService().getCoordsFromCity(string);
      callApi();
    }
  }

  removeKeyBoard(){
    FocusScope.of(context).requestFocus(FocusNode());
  }
//Ajouter une nouvelle ville
  onAddCity(String string) async{
    DataService().addCity(string).then((onSuccess)=>updateCities());
    removeKeyBoard();
  }


  //Supprimer une ville
  removeCity(String string) async{
    DataService().removeCity(string).then((onSuccess)=>updateCities());
  }

  //Mettre a jour les villes
  updateCities() async{
    cities=await DataService().getCities();
    setState(() {

    });
  }

}