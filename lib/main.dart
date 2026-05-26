import 'package:flutter/material.dart';
import 'color_circle.dart';
import 'color_value_changer.dart';

void main() {
  runApp(const ColorMixerApp());
}

class ColorMixerApp extends StatelessWidget {
  const ColorMixerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ColorPage(),
    );
  }
}

class ColorPage extends StatefulWidget {
  const ColorPage({super.key});

  @override
  State<ColorPage> createState() => _ColorPageState();
}

class _ColorPageState extends State<ColorPage> {
  double redValue = 128.0;
  double greenValue = 128.0;
  double blueValue = 128.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('RGB Color Mixer'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ColorCircle(
                red: redValue.toInt(),
                green: greenValue.toInt(),
                blue: blueValue.toInt(),
              ),
              const SizedBox(height: 40),

              ColorValueChanger(
                label: 'Red: ${redValue.toInt()}',
                value: redValue,
                activeColor: Colors.red,
                onChanged: (newValue) {
                  setState(() {
                    redValue = newValue;
                  });
                },
              ),

              ColorValueChanger(
                label: 'Green: ${greenValue.toInt()}',
                value: greenValue,
                activeColor: Colors.green,
                onChanged: (newValue) {
                  setState(() {
                    greenValue = newValue;
                  });
                },
              ),

              ColorValueChanger(
                label: 'Blue: ${blueValue.toInt()}',
                value: blueValue,
                activeColor: Colors.blue,
                onChanged: (newValue) {
                  setState(() {
                    blueValue = newValue;
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}