import 'package:flutter/material.dart';
import 'color_circle.dart';
import 'color_value_changer.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Color Mixer',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const ColorMixerScreen(),
    );
  }
}

class ColorMixerScreen extends StatefulWidget {
  const ColorMixerScreen({super.key});

  @override
  State<ColorMixerScreen> createState() => _ColorMixerScreenState();
}

class _ColorMixerScreenState extends State<ColorMixerScreen> {
  double _red = 128;
  double _green = 128;
  double _blue = 128;

  void _onRedChanged(double value) {
    setState(() {
      _red = value;
    });
  }

  void _onGreenChanged(double value) {
    setState(() {
      _green = value;
    });
  }

  void _onBlueChanged(double value) {
    setState(() {
      _blue = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Color Mixer'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ColorCircle(red: _red, green: _green, blue: _blue),
            const SizedBox(height: 40),
            ColorValueChanger(
              label: 'Red',
              value: _red,
              activeColor: Colors.red,
              onChanged: _onRedChanged,
            ),
            const SizedBox(height: 16),
            ColorValueChanger(
              label: 'Green',
              value: _green,
              activeColor: Colors.green,
              onChanged: _onGreenChanged,
            ),
            const SizedBox(height: 16),
            ColorValueChanger(
              label: 'Blue',
              value: _blue,
              activeColor: Colors.blue,
              onChanged: _onBlueChanged,
            ),
          ],
        ),
      ),
    );
  }
}