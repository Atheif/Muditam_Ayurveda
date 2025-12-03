import 'package:flutter/material.dart';
import 'dart:convert';
import 'models/component_model.dart';
import 'services/widget_factory.dart';

class JsonInputPage extends StatefulWidget {
  const JsonInputPage({Key? key}) : super(key: key);

  @override
  State<JsonInputPage> createState() => _JsonInputPageState();
}

class _JsonInputPageState extends State<JsonInputPage> {
  final TextEditingController _jsonController = TextEditingController();
  PageModel? pageModel;
  String? error;

  @override
  void initState() {
    super.initState();
    _jsonController.text = '''
{
  "page": {
    "components": [
      {
        "type": "text",
        "value": "Dynamic JSON Demo",
        "size": 24,
        "weight": "bold",
        "align": "center",
        "padding": 16
      },
      {
        "type": "banner",
        "image": "https://images.unsplash.com/photo-1544161515-4ab6ce6db874?w=800&h=150&fit=crop&q=80",
        "height": 150,
        "padding": 16,
        "radius": 20
      },
      {
        "type": "grid",
        "images": [
          "https://images.unsplash.com/photo-1556909114-f6e7ad7d3136?w=200&h=200&fit=crop&q=80",
          "https://images.unsplash.com/photo-1515377905703-c4788e51af15?w=200&h=200&fit=crop&q=80"
        ],
        "columns": 2,
        "spacing": 12,
        "padding": 16
      }
    ]
  }
}''';
  }

  void _parseJson() {
    try {
      final jsonData = json.decode(_jsonController.text);
      setState(() {
        pageModel = PageModel.fromJson(jsonData);
        error = null;
      });
    } catch (e) {
      setState(() {
        error = 'Invalid JSON: $e';
        pageModel = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('JSON Input Demo'),
        backgroundColor: Theme.of(context).colorScheme.surface,
      ),
      body: Column(
        children: [
          Container(
            height: 200,
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _jsonController,
              maxLines: null,
              expands: true,
              decoration: const InputDecoration(
                labelText: 'Enter JSON',
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: ElevatedButton(
              onPressed: _parseJson,
              child: const Text('Render UI from JSON'),
            ),
          ),
          if (error != null)
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                error!,
                style: const TextStyle(color: Colors.red),
              ),
            ),
          if (pageModel != null)
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: pageModel!.components
                      .map((component) => WidgetFactory.createWidget(component))
                      .toList(),
                ),
              ),
            ),
        ],
      ),
    );
  }
}