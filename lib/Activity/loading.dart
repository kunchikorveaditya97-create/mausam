import 'package:flutter/material.dart';
import 'package:mausam/Worker/worker.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class Loading extends StatefulWidget {
  const Loading({super.key});

  @override
  State<Loading> createState() => _LoadingState();
}

class _LoadingState extends State<Loading> {
  String temp = "";
  String hum = "";
  String airSpeed = "";
  String des = "";
  String main = "";
  String icon = "";
  String city = "mumbai";
  bool _started = false;

  Future<void> startApp() async {
    try {
      Worker instance = Worker(location: city);
      await instance.getData();

      temp = instance.temp;
      hum = instance.humidity;
      airSpeed = instance.airSpeed;
      des = instance.description;
      main = instance.main;
      icon = instance.icon;
    } catch (e) {
      // Keeps the app from hanging on the spinner if the API call fails
      debugPrint("Weather fetch failed: $e");
      temp = "--";
      hum = "--";
      airSpeed = "--";
      des = "Could not load data";
      main = "";
      icon = "01d";
    }

    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;

    Navigator.pushReplacementNamed(context, '/home', arguments: {
      "temp_value": temp,
      "hum_value": hum,
      "airSpeed_value": airSpeed,
      "des_value": des,
      "main_value": main,
      "icon_value": icon,
      "city_value": city,
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;

    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is Map &&
        args['searchText'] != null &&
        args['searchText'].toString().trim().isNotEmpty) {
      city = args['searchText'].toString().trim();
    }
    startApp();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[300],
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const <Widget>[
              SizedBox(height: 200,),
              Image(
                image: AssetImage("images/logo.png"),
                height: 240,
                width: 240,
              ),
              Text(
                "Mausam App",
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 5),
              Text(
                "Made By Aditya",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w400,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 15),
              SpinKitWave(
                color: Colors.white,
                size: 50.0,
              ),
            ],
          ),
        ),
      ),
    );
  }
}