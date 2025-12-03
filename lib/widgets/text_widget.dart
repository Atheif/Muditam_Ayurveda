import 'package:flutter/material.dart';
import '../models/component_model.dart';

class TextWidget extends StatelessWidget {
  final TextModel model;

  const TextWidget({Key? key, required this.model}) : super(key: key);

  FontWeight _getFontWeight(String weight) {
    switch (weight.toLowerCase()) {
      case 'bold':
        return FontWeight.bold;
      case 'light':
        return FontWeight.w300;
      case 'medium':
        return FontWeight.w500;
      case 'semibold':
        return FontWeight.w600;
      default:
        return FontWeight.normal;
    }
  }

  TextAlign _getTextAlign(String align) {
    switch (align.toLowerCase()) {
      case 'center':
        return TextAlign.center;
      case 'right':
        return TextAlign.right;
      case 'justify':
        return TextAlign.justify;
      default:
        return TextAlign.left;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(model.padding ?? 0),
      child: Text(
        model.value,
        style: TextStyle(
          fontSize: model.size,
          fontWeight: _getFontWeight(model.weight),
          fontFamily: model.font,
          color: Theme.of(context).colorScheme.onSurface,
          letterSpacing: model.size > 20 ? 0.5 : 0.25,
          height: 1.4,
        ),
        textAlign: _getTextAlign(model.align),
      ),
    );
  }
}