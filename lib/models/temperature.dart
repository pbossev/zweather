final Map<int, String> wmo = {
  0: 'Clear sky',
  1: 'Mainly clear',
  2: 'Partly cloudy',
  3: 'Overcast',
  45: 'Fog',
  48: 'Rime fog',
  51: 'Light drizzle',
  53: 'Moderate drizzle',
  55: 'Dense drizzle',
  56: 'Light freezing drizzle',
  57: 'Dense freezing drizzle',
  61: 'Slight rain',
  63: 'Moderate rain',
  65: 'Heavy rain',
  66: 'Light Freezing rain',
  67: 'Heavy Freezing rain',
  71: 'Slight snow fall',
  73: 'Moderate snow fall',
  75: 'Heavy snow fall',
  77: 'Snow grains',
  80: 'Slight rain showers',
  81: 'Moderate rain showers',
  82: 'Violent rain showers',
  85: 'Slight snow slowers',
  86: 'Heavy snow slowers',
  95: 'Slight/Moderate thunderstorm',
  96: 'Thunderstorm with slight hail',
  99: 'Thunderstorm with heavy hail'
};

// final Map<int, FaIcon> wmoIcon = {
//   0: 'Clear sky',
//   1: 'Mainly clear',
//   2: 'Partly cloudy',
//   3: 'Overcast',
//   45: 'Fog',
//   48: 'Rime fog',
//   51: 'Light drizzle',
//   53: 'Moderate drizzle',
//   55: 'Dense drizzle',
//   56: 'Light freezing drizzle',
//   57: 'Dense freezing drizzle',
//   61: 'Slight rain',
//   63: 'Moderate rain',
//   65: 'Heavy rain',
//   66: 'Light Freezing rain',
//   67: 'Heavy Freezing rain',
//   71: 'Slight snow fall',
//   73: 'Moderate snow fall',
//   75: 'Heavy snow fall',
//   77: 'Snow grains',
//   80: 'Slight rain showers',
//   81: 'Moderate rain showers',
//   82: 'Violent rain showers',
//   85: 'Slight snow slowers',
//   86: 'Heavy snow slowers',
//   95: 'Slight/Moderate thunderstorm',
//   96: 'Thunderstorm with slight hail',
//   99: 'Thunderstorm with heavy hail'
// };

class Temperature {
  Temperature({
    required this.utcOffsetSeconds,
    required this.hourly,
    required this.daily,
  });

  int utcOffsetSeconds;
  Hourly hourly;
  Daily daily;

  factory Temperature.fromJson(Map<String, dynamic> json) => Temperature(
        utcOffsetSeconds: json["utc_offset_seconds"],
        hourly: Hourly.fromJson(json["hourly"]),
        daily: Daily.fromJson(json["daily"]),
      );

  Map<String, dynamic> toJson() => {
        "utc_offset_seconds": utcOffsetSeconds,
        "hourly": hourly.toJson(),
        "daily": daily.toJson(),
      };
}

class Daily {
  Daily({
    required this.rainSum,
    required this.precipitationSum,
    required this.temperature2MMin,
    required this.snowfallSum,
    required this.temperature2MMax,
    required this.time,
    required this.weathercode,
    required this.sunset,
    required this.sunrise,
    required this.showersSum,
  });

  List<double> rainSum;
  List<double> precipitationSum;
  List<double> temperature2MMin;
  List<double> snowfallSum;
  List<double> temperature2MMax;
  List<int> time;
  List<int> weathercode;
  List<int> sunset;
  List<int> sunrise;
  List<double> showersSum;

  factory Daily.fromJson(Map<String, dynamic> json) => Daily(
        rainSum: List<double>.from(json["rain_sum"].map((x) => x.toDouble())),
        precipitationSum: List<double>.from(
            json["precipitation_sum"].map((x) => x.toDouble())),
        temperature2MMin: List<double>.from(
            json["temperature_2m_min"].map((x) => x.toDouble())),
        snowfallSum:
            List<double>.from(json["snowfall_sum"].map((x) => x.toDouble())),
        temperature2MMax: List<double>.from(
            json["temperature_2m_max"].map((x) => x.toDouble())),
        time: List<int>.from(json["time"].map((x) => x)),
        weathercode: List<int>.from(json["weathercode"].map((x) => x.toInt())),
        sunset: List<int>.from(json["sunset"].map((x) => x)),
        sunrise: List<int>.from(json["sunrise"].map((x) => x)),
        showersSum:
            List<double>.from(json["showers_sum"].map((x) => x.toDouble())),
      );

  Map<String, dynamic> toJson() => {
        "rain_sum": List<dynamic>.from(rainSum.map((x) => x)),
        "precipitation_sum": List<dynamic>.from(precipitationSum.map((x) => x)),
        "temperature_2m_min":
            List<dynamic>.from(temperature2MMin.map((x) => x)),
        "snowfall_sum": List<dynamic>.from(snowfallSum.map((x) => x)),
        "temperature_2m_max":
            List<dynamic>.from(temperature2MMax.map((x) => x)),
        "time": List<dynamic>.from(time.map((x) => x)),
        "weathercode": List<dynamic>.from(weathercode.map((x) => x)),
        "sunset": List<dynamic>.from(sunset.map((x) => x)),
        "sunrise": List<dynamic>.from(sunrise.map((x) => x)),
        "showers_sum": List<dynamic>.from(showersSum.map((x) => x)),
      };
}

class Hourly {
  Hourly({
    required this.apparentTemperature,
    required this.time,
    required this.dewpoint2M,
    required this.winddirection10M,
    required this.windgusts10M,
    required this.weathercode,
    required this.windspeed10M,
    required this.cloudcover,
    required this.temperature2M,
  });

  List<double> apparentTemperature;
  List<int> time;
  List<double> dewpoint2M;
  List<double> winddirection10M;
  List<double> windgusts10M;
  List<int> weathercode;
  List<double> windspeed10M;
  List<int> cloudcover;
  List<double> temperature2M;

  factory Hourly.fromJson(Map<String, dynamic> json) => Hourly(
        apparentTemperature: List<double>.from(
            json["apparent_temperature"].map((x) => x.toDouble())),
        time: List<int>.from(json["time"].map((x) => x)),
        dewpoint2M:
            List<double>.from(json["dewpoint_2m"].map((x) => x.toDouble())),
        winddirection10M:
            List<double>.from(json["winddirection_10m"].map((x) => x)),
        windgusts10M:
            List<double>.from(json["windgusts_10m"].map((x) => x.toDouble())),
        weathercode: List<int>.from(json["weathercode"].map((x) => x.toInt())),
        windspeed10M:
            List<double>.from(json["windspeed_10m"].map((x) => x.toDouble())),
        cloudcover: List<int>.from(json["cloudcover"].map((x) => x.toInt())),
        temperature2M:
            List<double>.from(json["temperature_2m"].map((x) => x.toDouble())),
      );

  Map<String, dynamic> toJson() => {
        "apparent_temperature":
            List<dynamic>.from(apparentTemperature.map((x) => x)),
        "time": List<dynamic>.from(time.map((x) => x)),
        "dewpoint_2m": List<dynamic>.from(dewpoint2M.map((x) => x)),
        "winddirection_10m": List<dynamic>.from(winddirection10M.map((x) => x)),
        "windgusts_10m": List<dynamic>.from(windgusts10M.map((x) => x)),
        "weathercode": List<dynamic>.from(weathercode.map((x) => x)),
        "windspeed_10m": List<dynamic>.from(windspeed10M.map((x) => x)),
        "cloudcover": List<dynamic>.from(cloudcover.map((x) => x)),
        "temperature_2m": List<dynamic>.from(temperature2M.map((x) => x)),
      };
}
