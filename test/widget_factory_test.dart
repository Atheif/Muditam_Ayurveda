import 'package:flutter_test/flutter_test.dart';
import 'package:appdrop_flutter_assignment/models/component_model.dart';
import 'package:appdrop_flutter_assignment/services/widget_factory.dart';
import 'package:appdrop_flutter_assignment/widgets/banner_widget.dart';
import 'package:appdrop_flutter_assignment/widgets/text_widget.dart';

void main() {
  group('WidgetFactory Tests', () {
    test('should create BannerWidget for banner type', () {
      final json = {
        'type': 'banner',
        'image': 'https://example.com/image.png',
        'height': 180,
        'padding': 16,
        'radius': 12
      };

      final model = ComponentModel.fromJson(json);
      final widget = WidgetFactory.createWidget(model);

      expect(widget, isA<BannerWidget>());
    });

    test('should create TextWidget for text type', () {
      final json = {
        'type': 'text',
        'value': 'Test Text',
        'size': 16,
        'weight': 'bold',
        'align': 'center',
        'padding': 8
      };

      final model = ComponentModel.fromJson(json);
      final widget = WidgetFactory.createWidget(model);

      expect(widget, isA<TextWidget>());
    });

    test('should parse BannerModel correctly', () {
      final json = {
        'type': 'banner',
        'image': 'https://example.com/image.png',
        'height': 180,
        'padding': 16,
        'radius': 12
      };

      final model = ComponentModel.fromJson(json) as BannerModel;

      expect(model.type, 'banner');
      expect(model.image, 'https://example.com/image.png');
      expect(model.height, 180);
      expect(model.padding, 16);
      expect(model.radius, 12);
    });

    test('should parse TextModel correctly', () {
      final json = {
        'type': 'text',
        'value': 'Test Text',
        'size': 16,
        'weight': 'bold',
        'align': 'center',
        'padding': 8
      };

      final model = ComponentModel.fromJson(json) as TextModel;

      expect(model.type, 'text');
      expect(model.value, 'Test Text');
      expect(model.size, 16);
      expect(model.weight, 'bold');
      expect(model.align, 'center');
      expect(model.padding, 8);
    });
  });
}