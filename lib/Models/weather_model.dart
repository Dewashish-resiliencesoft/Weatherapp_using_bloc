class WeatherModel {
  final double currenttemp;
  final String currentsky;
  final int currentpressure;
  final double currentwindspeed;
  final int currenthumidity;

  WeatherModel({
    required this.currenttemp,
    required this.currentsky,
    required this.currentpressure,
    required this.currentwindspeed,
    required this.currenthumidity,
  });

  factory WeatherModel.fromMap(Map<String, dynamic> map) {
    return WeatherModel(
      currenttemp: (map["main"]["temp"] as num).toDouble(),
      currentsky: map["weather"][0]["main"] as String,
      currentpressure: map["main"]["pressure"] as int,
      currentwindspeed: (map["wind"]["speed"] as num).toDouble(),
      currenthumidity: map["main"]["humidity"] as int,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "currenttemp": currenttemp,
      "currentsky": currentsky,
      "currentpressure": currentpressure,
      "currentwindspeed": currentwindspeed,
      "currenthumidity": currenthumidity,
    };
  }
}
