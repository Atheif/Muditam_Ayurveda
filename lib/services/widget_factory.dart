import 'package:flutter/material.dart';
import '../models/component_model.dart';
import '../widgets/banner_widget.dart';
import '../widgets/carousel_widget.dart';
import '../widgets/grid_widget.dart';
import '../widgets/video_widget.dart';
import '../widgets/text_widget.dart';

class WidgetFactory {
  static Widget createWidget(ComponentModel model) {
    switch (model.type) {
      case 'banner':
        return BannerWidget(model: model as BannerModel);
      case 'carousel':
        return CarouselWidget(model: model as CarouselModel);
      case 'grid':
        return GridWidget(model: model as GridModel);
      case 'video':
        return VideoWidget(model: model as VideoModel);
      case 'text':
        return TextWidget(model: model as TextModel);
      default:
        return Container(
          padding: const EdgeInsets.all(16),
          child: Text(
            'Unknown widget type: ${model.type}',
            style: const TextStyle(color: Colors.red),
          ),
        );
    }
  }
}