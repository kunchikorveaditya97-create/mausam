import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:http/http.dart';

class home extends StatefulWidget {
  const home({super.key});

  @override
  State<home> createState() => _homeState();
}

class _homeState extends State<home> {
  TextEditingController searchController = new TextEditingController();

  final String city =
      (["Mumbai", "Chennai", "Delhi", "Kerala"]..shuffle()).first;
  @override
  void initState() {
    super.initState();
    print("this is init state");
  }

  @override
  void setState(VoidCallback fn) {
    // TODO: implement setState
    super.setState(fn);
    print("Set state called");
  }

  @override
  void dispose() {
    // FIX: free the text controller
    searchController.dispose();
    // TODO: implement dispose
    super.dispose();
    print("widget destroyed");
  }

  // NEW: safely shortens a value so substring never crashes
  String _cut(dynamic v, int n) {
    final s = (v ?? '--').toString();
    return s.length > n ? s.substring(0, n) : s;
  }

  // FIX: one search function used by both the icon and the Enter key
  void _search() {
    final text = searchController.text.trim();
    if (text.isEmpty) {
      print("Blank search");
      return;
    }
    Navigator.pushReplacementNamed(
      context,
      "/loading",
      arguments: {"searchText": text},
    );
  }

  @override
  Widget build(BuildContext context) {

    final args = ModalRoute.of(context)?.settings.arguments;
    final Map infoo = args is Map ? args : {};

    String temp = _cut(infoo['temp_value'], 4);
    String icon = (infoo['icon_value'] ?? '01d').toString();
    String getcity = (infoo['city_value'] ?? '').toString();
    String hum = (infoo['hum_value'] ?? '--').toString();
    String airSpeed = (infoo['airSpeed_value'] ?? '--').toString();
    String des = (infoo['des_value'] ?? '').toString();

    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(0),
        child: AppBar(backgroundColor: Colors.blue),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.blueAccent,Colors.lightBlue, Colors.lightBlueAccent],
          ),
        ),
        child: SingleChildScrollView(
          child: SafeArea(
            child: Column(
              children: [
                Container(
                  //search wala container
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  margin: EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: _search,
                        child: Container(
                          child: Icon(Icons.search, color: Colors.blueAccent),
                          margin: EdgeInsets.fromLTRB(3, 0, 7, 0),
                        ),
                      ),
                      Expanded(
                        child: TextField(
                          controller: searchController,
                          textInputAction: TextInputAction.search,
                          onSubmitted: (value) => _search(),
                          decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: "Search $city",
                              hintStyle: TextStyle(color: Colors.white70)
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color: Colors.white.withOpacity(0.5),
                        ),
                        margin: EdgeInsets.symmetric(horizontal: 25),
                        padding: EdgeInsets.all(10),
                        child: Row(
                          children: [
                            Image.network(
                              "https://openweathermap.org/img/wn/$icon@2x.png",
                              width: 70,
                              height: 70,
                              errorBuilder: (context, error, stackTrace) =>
                              const Icon(Icons.cloud, size: 70),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "$des",
                                    style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white
                                    ),
                                  ),
                                  Text(
                                    "In $getcity",
                                    style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,color: Colors.white
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 250,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color: Colors.white.withOpacity(0.5),
                        ),
                        margin: EdgeInsets.symmetric(
                          horizontal: 25,
                          vertical: 10,
                        ),
                        padding: EdgeInsets.all(26),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.thermostat,color: Colors.red,size: 30,),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text("$temp", style: TextStyle(fontSize: 70,color: Colors.white)),
                                Text("C", style: TextStyle(fontSize: 30,color: Colors.white)),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color: Colors.white.withOpacity(0.5),
                        ),
                        margin: EdgeInsets.fromLTRB(20, 0, 10, 0),
                        padding: EdgeInsets.all(26),
                        height: 200,
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [Icon(Icons.wind_power)],
                            ),
                            SizedBox(height: 20),
                            Text(
                              "$airSpeed",
                              style: TextStyle(
                                  fontSize: 40,
                                  fontWeight: FontWeight.bold,color: Colors.white
                              ),
                            ),
                            Text("km/hr",style: TextStyle(color: Colors.white),),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color: Colors.white.withOpacity(0.5),
                        ),
                        margin: EdgeInsets.fromLTRB(10, 0, 20, 0),
                        padding: EdgeInsets.all(26),
                        height: 200,
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [Icon(Icons.water_drop,color: Colors.blue,)],
                            ),
                            SizedBox(height: 20),
                            Text(
                              "$hum",
                              style: TextStyle(
                                  fontSize: 40,
                                  fontWeight: FontWeight.bold,color: Colors.white
                              ),
                            ),
                            Text("Percent",style: TextStyle(color: Colors.white),),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 180),
                Container(
                  padding: EdgeInsets.all(30),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text("MADE BY ADITYA",style: TextStyle(fontSize: 18,color: Colors.white),),
                      Text("Data Provided By Openweathermap.org",style: TextStyle(fontSize: 15,color: Colors.white),),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}