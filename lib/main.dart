import 'package:flutter/material.dart';
import 'dart:convert';
import 'models/component_model.dart';
import 'services/widget_factory.dart';
import 'pages/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AppDrop Dynamic Renderer',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6750A4),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
        ),
      ),
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}

class DynamicHomePage extends StatefulWidget {
  @override
  State<DynamicHomePage> createState() => _DynamicHomePageState();
}

class _DynamicHomePageState extends State<DynamicHomePage> {
  PageModel? pageModel;
  bool isLoading = true;
  String? error;

  @override
  void initState() {
    super.initState();
    _loadSampleData();
  }

  void _loadSampleData() {
    try {
      const sampleJson = '''
      {
        "page": {
          "components": [
            {
              "type": "text",
              "value": "🌿 Muditam Ayurveda",
              "size": 28,
              "weight": "bold",
              "align": "center",
              "padding": 20
            },
            {
              "type": "text",
              "value": "Ancient Wisdom, Modern Wellness",
              "size": 16,
              "weight": "normal",
              "align": "center",
              "padding": 8
            },
            {
              "type": "banner",
              "image": "assets/images/banner.png",
              "height": 180,
              "padding": 16,
              "radius": 16
            },
            {
              "type": "carousel",
              "images": [
                "assets/images/capculs.png",
                "assets/images/capculs1.png",
                "assets/images/capculs3.png"
              ],
              "height": 200,
              "autoPlay": true,
              "padding": 12
            },
            {
              "type": "grid",
              "images": [
                "assets/images/capculs.png",
                "assets/images/capculs1.png"
              ],
              "columns": 2,
              "spacing": 12,
              "padding": 16
            }
          ]
        }
      }
      ''';

      final jsonData = json.decode(sampleJson);
      setState(() {
        pageModel = PageModel.fromJson(jsonData);
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        error = 'Error loading data: \$e';
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return _buildBody();
  }

  Widget _buildBody() {
    if (isLoading) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 16),
            Text(
              'Loading content...',
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
              ),
            ),
          ],
        ),
      );
    }

    if (error != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error, color: Colors.red, size: 64),
            const SizedBox(height: 16),
            Text(error!, style: const TextStyle(color: Colors.red)),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _loadSampleData,
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (pageModel == null || pageModel!.components.isEmpty) {
      return const Center(child: Text('No components to display'));
    }

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFF0F8F0),
            Color(0xFFE8F5E8),
          ],
        ),
      ),
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: pageModel!.components
              .map((component) => WidgetFactory.createWidget(component))
              .toList(),
        ),
      ),
    );
  }
}