import 'dart:convert';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:weather_app/secrets.dart' show weatherApi;
import 'package:weather_app/widgets/addtionalinfo.dart';
import 'package:weather_app/widgets/hourlyforecast.dart'
    show HourlyForeCastItem;

import 'package:http/http.dart' as http;

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  Future<Map<String, dynamic>> getCurrentWeather() async {
    try {
      String city = 'Biratnagar';
      final result = await http.get(
        Uri.parse(
          'https://api.openweathermap.org/data/2.5/weather?q=$city&units=metric&APPID=$weatherApi',
        ),
      );
      final data = jsonDecode(result.body);
      if (data['cod'] != 200) {
        throw 'An unexpected error occured';
      }
      return data;
      //  data['main']['temp'];
    } catch (e) {
      throw e.toString();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Weather App'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              setState(() {});
            },
            icon: Icon(Icons.refresh),
          ),
        ],
      ),
      body: FutureBuilder(
        future: getCurrentWeather(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const LinearProgressIndicator();
          }

          if (snapshot.hasError) {
            return Text('Error: ${snapshot.error}');
          }

          final data = snapshot.data!;

          final currentTemp = data['main']['temp'];
          final currentPressure = data['main']['pressure'];
          final currentHumidity = data['main']['humidity'];
          final windSpeed = data['wind']['speed'];
          final currentSky = data['weather'][0]['main'];

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: Card(
                      elevation: 5,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Column(
                              children: [
                                Text(
                                  '$currentTemp °C',
                                  style: TextStyle(
                                    fontSize: 40,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 10),

                                Icon(
                                  currentSky == 'Clouds'
                                      ? Icons.cloud
                                      : (currentSky == 'Rain' ||
                                              currentSky == 'Thunderstorm' ||
                                              currentSky == 'Drizzle'
                                          ? Icons.water_drop
                                          : Icons.wb_sunny),
                                  size: 48,
                                ),

                                const SizedBox(height: 10),
                                Text(
                                  currentSky,
                                  style: TextStyle(
                                    fontSize: 20,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Weather Forecast',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 20),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        HourlyForeCastItem(
                          hour: '6:00 AM',
                          icon: Icons.cloud,
                          number: '101.7',
                        ),
                        HourlyForeCastItem(
                          hour: '7:00 AM',
                          icon: Icons.sunny,
                          number: '102.9',
                        ),
                        HourlyForeCastItem(
                          hour: '8:00 AM',
                          icon: Icons.cloud,
                          number: '101.4',
                        ),
                        HourlyForeCastItem(
                          hour: '9:00 AM',
                          icon: Icons.wb_sunny,
                          number: '102.0',
                        ),
                        HourlyForeCastItem(
                          hour: '10:00 AM',
                          icon: Icons.wb_sunny,
                          number: '102.1',
                        ),
                        HourlyForeCastItem(
                          hour: '11:00 AM',
                          icon: Icons.wb_sunny,
                          number: '102.9',
                        ),
                        HourlyForeCastItem(
                          hour: '12:00 PM',
                          icon: Icons.wb_sunny,
                          number: '103.7',
                        ),
                        HourlyForeCastItem(
                          hour: '1:00 PM',
                          icon: Icons.wb_sunny,
                          number: '102.8',
                        ),
                        HourlyForeCastItem(
                          hour: '2:00 PM',
                          icon: Icons.cloud,
                          number: '101.7',
                        ),
                        HourlyForeCastItem(
                          hour: '3:00 PM',
                          icon: Icons.water_drop,
                          number: '100.5',
                        ),
                        HourlyForeCastItem(
                          hour: '4:00 PM',
                          icon: Icons.water_drop,
                          number: '99.5',
                        ),
                        HourlyForeCastItem(
                          hour: '5:00 PM',
                          icon: Icons.water_drop,
                          number: '99.1',
                        ),
                        HourlyForeCastItem(
                          hour: '6:00 PM',
                          icon: Icons.cloud,
                          number: '101.8',
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    'Additional Information',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      AdditionalInfo(
                        icon: Icons.water_drop,
                        label: 'Humidity',
                        value: currentHumidity.toString(),
                      ),
                      AdditionalInfo(
                        icon: Icons.air,
                        label: 'Wind Speed',
                        value: windSpeed.toString(),
                      ),
                      AdditionalInfo(
                        icon: Icons.beach_access,
                        label: 'Pressure',
                        value: currentPressure.toString(),
                      ),
                    ],
                  ),
                  SizedBox(height: 60),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'Location:',
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                      Text(
                        'Biratnagar , Nepal',
                        style: TextStyle(fontSize: 18, color: Colors.blue),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
