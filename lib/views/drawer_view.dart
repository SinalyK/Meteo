import 'package:flutter/material.dart';
import 'package:meteo/model/geo_position.dart';

class DrawerView extends StatelessWidget{
  
  GeoPosition? myPosition;
  List<String> cities=["Bamako","Paris","Berkane"];
  Function(String) onTap;
  Function(String) onDelete;
  //il faut enelever le cities pour tester car les fonctions d'ajout et suppression ne marchent pas
  DrawerView({super.key, required this.myPosition,required this.cities,required this.onTap,required this.onDelete});
  
  @override
  Widget build(BuildContext context) {
    
    final itemCount=(myPosition == null)?cities.length +1:cities.length+2;
    
    return Drawer(
      child: ListView.separated(
          itemBuilder: ((c,i){
            if(i==0) return header(context);
            if(i==1 && myPosition!=null )return tappable(myPosition!.city,false);
            if(myPosition == null) return tappable(cities[i-1],true);
             return tappable(cities[i-2],true);
          }),
          separatorBuilder: ((c,i)=>const Divider()), 
          itemCount: itemCount),
    );
  }
  
  DrawerHeader header(BuildContext context){
    return DrawerHeader(
        child: Column(
          children: [
            Icon(Icons.location_on_outlined,size: 32,color: Theme.of(context).primaryColor,),
            const Text("Mes Villes")
          ],
        )
    );
  }

  ListTile tappable (String string,bool canDelete){
    return ListTile(
      title: Text(string),
      onTap: (()=>onTap(string)),
      trailing: (canDelete)
      ?IconButton(
          onPressed: (()=>onDelete(string)),
          icon: const Icon(Icons.delete))
      :null,
    );
  }
  
}