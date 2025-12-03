# AppDrop Flutter Assignment - Dynamic Widget Rendering Engine

A Flutter application that dynamically renders UI components from JSON data, supporting multiple component types including banners, carousels, grids, videos, and text blocks.

## Architecture Overview

### Core Components

1. **Models** (`lib/models/`)
   - `ComponentModel`: Abstract base class for all components
   - Specific models: `BannerModel`, `CarouselModel`, `GridModel`, `VideoModel`, `TextModel`
   - `PageModel`: Container for multiple components

2. **Widgets** (`lib/widgets/`)
   - Individual widget implementations for each component type
   - Each widget accepts its corresponding model and renders accordingly

3. **Services** (`lib/services/`)
   - `WidgetFactory`: Maps component types to their widget implementations

### How JSON Maps to UI

The rendering engine follows this flow:
1. JSON input → Parse into `PageModel`
2. `PageModel` → Extract individual `ComponentModel` objects
3. `ComponentModel` → `WidgetFactory` creates appropriate widget
4. Widgets render with properties from JSON

## Supported Components

### 1. Banner
```json
{
  "type": "banner",
  "image": "https://example.com/image.png",
  "height": 180,
  "padding": 16,
  "radius": 12
}
```

### 2. Carousel
```json
{
  "type": "carousel",
  "images": ["url1", "url2"],
  "height": 220,
  "autoPlay": true,
  "padding": 12
}
```

### 3. Grid
```json
{
  "type": "grid",
  "images": ["url1", "url2", "url3"],
  "columns": 3,
  "spacing": 8,
  "padding": 16
}
```

### 4. Video
```json
{
  "type": "video",
  "url": "https://example.com/video.mp4",
  "autoPlay": false,
  "loop": false,
  "height": 200,
  "padding": 12
}
```

### 5. Text
```json
{
  "type": "text",
  "value": "Hello World",
  "size": 20,
  "weight": "bold",
  "align": "center",
  "padding": 16
}
```

## Features Implemented

### Core Requirements
- ✅ JSON to UI rendering
- ✅ All 5 component types (Banner, Carousel, Grid, Video, Text)
- ✅ Dynamic property handling
- ✅ Component-driven architecture
- ✅ Widget factory pattern

### Additional Features
- ✅ Image caching and loading states
- ✅ Video player with play/pause controls
- ✅ Carousel auto-play functionality
- ✅ Responsive grid layouts
- ✅ Error handling for invalid JSON
- ✅ Clean, modular code structure

## Getting Started

### Prerequisites
- Flutter SDK (>=3.10.0)
- Dart SDK (>=3.0.0)

### Installation
1. Clone the repository
2. Run `flutter pub get` to install dependencies
3. Run `flutter run` to start the application

### Dependencies
- `video_player`: Video playback functionality
- `cached_network_image`: Efficient image loading and caching
- `carousel_slider`: Carousel component implementation

## Adding New Component Types

To extend the engine with new component types:

1. **Create Model**: Add new model class extending `ComponentModel`
2. **Create Widget**: Implement corresponding widget class
3. **Update Factory**: Add case in `WidgetFactory.createWidget()`
4. **Update Parser**: Add case in `ComponentModel.fromJson()`

Example:
```dart
// 1. Model
class ButtonModel extends ComponentModel {
  final String text;
  final String color;
  
  ButtonModel({required this.text, required this.color}) 
    : super(type: 'button');
}

// 2. Widget
class ButtonWidget extends StatelessWidget {
  final ButtonModel model;
  // Implementation...
}

// 3. Factory update
case 'button':
  return ButtonWidget(model: model as ButtonModel);
```

## Architecture Decisions

1. **Factory Pattern**: Centralized widget creation for easy extension
2. **Model-First Approach**: Strong typing with JSON validation
3. **Composition over Inheritance**: Each widget is independent
4. **Error Boundaries**: Graceful handling of invalid data
5. **Performance**: Image caching and lazy loading

## Testing

The application includes sample JSON data demonstrating all component types. The JSON structure follows the exact format specified in the assignment requirements.

## Future Enhancements

- State management integration (Provider/Riverpod)
- Unit tests for models and factory
- Custom animation support
- Theme-based styling
- JSON schema validation