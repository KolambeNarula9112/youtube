import 'dart:async';
import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  static const locationChannel = MethodChannel("locationPlatform");

  final _eventChannel = const EventChannel("com.example.locationconnectivity");

  StreamSubscription? subscription;

  @override
  void initState() {
    subscription =
        _eventChannel.receiveBroadcastStream().listen((dynamic event) {
      print("flutter Received: $event");
    }, onError: (Object obj, StackTrace stacktrace) {
      print("FlutterRecieved: $obj");
      print("FlutterRecieved: $stacktrace");
    });
  }

  @override
  void dispose() {
    subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Column(
        children: [
          TextButton(
            onPressed: () {
              try {
                locationChannel.invokeMethod("getLocation");
              } on PlatformException catch (e) {
                debugPrint("Fail: '${e.message}'.");
              }
            },
            child: const Text("Get Locations"),
          ),
          TextButton(
            onPressed: () {
              try {
                locationChannel.invokeMethod("stopLocation");
              } on PlatformException catch (e) {
                debugPrint("Fail: '${e.message}'.");
              }
            },
            child: const Text(
              "Stop Location",
            ),
          ),
        ],
      )),
    );
  }
}
