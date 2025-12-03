abstract class ComponentModel {
  final String type;
  final double? padding;

  ComponentModel({required this.type, this.padding});

  factory ComponentModel.fromJson(Map<String, dynamic> json) {
    switch (json['type']) {
      case 'banner':
        return BannerModel.fromJson(json);
      case 'carousel':
        return CarouselModel.fromJson(json);
      case 'grid':
        return GridModel.fromJson(json);
      case 'video':
        return VideoModel.fromJson(json);
      case 'text':
        return TextModel.fromJson(json);
      default:
        throw Exception('Unknown component type: ${json['type']}');
    }
  }
}

class BannerModel extends ComponentModel {
  final String image;
  final double height;
  final double? radius;

  BannerModel({
    required this.image,
    required this.height,
    this.radius,
    double? padding,
  }) : super(type: 'banner', padding: padding);

  factory BannerModel.fromJson(Map<String, dynamic> json) {
    return BannerModel(
      image: json['image'],
      height: json['height']?.toDouble() ?? 180.0,
      radius: json['radius']?.toDouble(),
      padding: json['padding']?.toDouble(),
    );
  }
}

class CarouselModel extends ComponentModel {
  final List<String> images;
  final double height;
  final bool autoPlay;

  CarouselModel({
    required this.images,
    required this.height,
    required this.autoPlay,
    double? padding,
  }) : super(type: 'carousel', padding: padding);

  factory CarouselModel.fromJson(Map<String, dynamic> json) {
    return CarouselModel(
      images: List<String>.from(json['images']),
      height: json['height']?.toDouble() ?? 220.0,
      autoPlay: json['autoPlay'] ?? true,
      padding: json['padding']?.toDouble(),
    );
  }
}

class GridModel extends ComponentModel {
  final List<String> images;
  final int columns;
  final double spacing;

  GridModel({
    required this.images,
    required this.columns,
    required this.spacing,
    double? padding,
  }) : super(type: 'grid', padding: padding);

  factory GridModel.fromJson(Map<String, dynamic> json) {
    return GridModel(
      images: List<String>.from(json['images']),
      columns: json['columns'] ?? 3,
      spacing: json['spacing']?.toDouble() ?? 8.0,
      padding: json['padding']?.toDouble(),
    );
  }
}

class VideoModel extends ComponentModel {
  final String url;
  final bool autoPlay;
  final bool loop;
  final double height;

  VideoModel({
    required this.url,
    required this.autoPlay,
    required this.loop,
    required this.height,
    double? padding,
  }) : super(type: 'video', padding: padding);

  factory VideoModel.fromJson(Map<String, dynamic> json) {
    return VideoModel(
      url: json['url'],
      autoPlay: json['autoPlay'] ?? false,
      loop: json['loop'] ?? false,
      height: json['height']?.toDouble() ?? 200.0,
      padding: json['padding']?.toDouble(),
    );
  }
}

class TextModel extends ComponentModel {
  final String value;
  final double size;
  final String? font;
  final String weight;
  final String align;

  TextModel({
    required this.value,
    required this.size,
    this.font,
    required this.weight,
    required this.align,
    double? padding,
  }) : super(type: 'text', padding: padding);

  factory TextModel.fromJson(Map<String, dynamic> json) {
    return TextModel(
      value: json['value'],
      size: json['size']?.toDouble() ?? 16.0,
      font: json['font'],
      weight: json['weight'] ?? 'normal',
      align: json['align'] ?? 'left',
      padding: json['padding']?.toDouble(),
    );
  }
}

class PageModel {
  final List<ComponentModel> components;

  PageModel({required this.components});

  factory PageModel.fromJson(Map<String, dynamic> json) {
    final componentsJson = json['page']['components'] as List;
    return PageModel(
      components: componentsJson
          .map((component) => ComponentModel.fromJson(component))
          .toList(),
    );
  }
}