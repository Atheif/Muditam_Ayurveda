# Assets Images Directory

Place your image files here for the Muditam Ayurveda app.

## Recommended Images:

### Product Images (200x200 or 400x400):
- `ashwagandha.jpg` - Ashwagandha capsules/powder
- `triphala.jpg` - Triphala powder/tablets
- `turmeric.jpg` - Turmeric capsules/powder
- `brahmi.jpg` - Brahmi tablets/extract
- `neem.jpg` - Neem capsules/oil
- `amla.jpg` - Amla capsules/powder

### Banner Images (800x180):
- `ayurveda_banner.jpg` - Main Ayurveda wellness banner
- `herbs_banner.jpg` - Natural herbs collection banner

### Category Images (400x200):
- `immunity_boost.jpg` - Immunity booster products
- `digestive_health.jpg` - Digestive wellness products
- `stress_relief.jpg` - Stress relief herbs

## Usage in Code:

```dart
// Instead of network images, use:
Image.asset('assets/images/ashwagandha.jpg')

// Or for JSON:
"image": "assets/images/ayurveda_banner.jpg"
```

## File Formats Supported:
- JPG/JPEG (recommended for photos)
- PNG (recommended for logos/icons)
- WebP (for smaller file sizes)

## Image Guidelines:
- Keep file sizes under 500KB for better performance
- Use descriptive filenames
- Optimize images before adding to project