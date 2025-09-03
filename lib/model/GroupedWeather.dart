class GroupWeather{
  int min;
  int max;
  String description;
  String icon;
  String day;

  GroupWeather(
      this.min,
      this.max,
      this.description,
      this.icon,
      this.day
      );

  String minAndMax(){
    return "Min : $min °C - Max: $max °C";
  }

}