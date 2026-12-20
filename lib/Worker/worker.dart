import 'dart:convert';
import 'package:http/http.dart' as http;

class Worker {
  final String location;

  Worker({required this.location});

  String temp = "";
  String humidity = "";
  String airSpeed = "";
  String description = "";
  String main = "";
  String icon = "";

  Future<void> getData() async {
    try {
      final uri = Uri.https(
        'api.openweathermap.org',
        '/data/2.5/weather',
        {
          'q': location,
          'appid': const String.fromEnvironment('OWM_API_KEY'),
          'units': 'metric',
        },
      );


      final response = await http.get(uri);
      final Map<String, dynamic> data = jsonDecode(response.body);

      if (response.statusCode != 200) {
        throw Exception(data['message'] ?? 'Request failed');
      }
      print(data);

      final tempData = data['main'];
      final wind = data['wind'];
      final weather = data['weather'][0];

      final double tempC = (tempData['temp'] as num).toDouble();
      final double windMs = (wind['speed'] as num).toDouble();

      temp = tempC.toStringAsFixed(1);               // °C
      humidity = tempData['humidity'].toString();    // %
      airSpeed = (windMs * 3.6).toStringAsFixed(1);  // km/h
      description = weather['description'];
      main = weather['main'];
      icon = weather["icon"].toString();


    } catch (e)
    {
      temp = "NA";
      humidity = "NA";
      airSpeed ="NA";
      description = "Cant find data";
      main = "NA";
      icon = "50d";
    }

    }
    }