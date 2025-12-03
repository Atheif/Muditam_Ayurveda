import 'package:flutter/material.dart';
import 'dart:convert';
import 'models/component_model.dart';
import 'models/cart_model.dart';
import 'services/widget_factory.dart';
import 'pages/cart_page.dart';
import 'product_detail_page.dart';
import 'pages/profile_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  PageModel? pageModel;
  bool isLoading = true;
  String? error;
  int _selectedIndex = 0;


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
              "type": "text",
              "value": "✨ Bestselling Products",
              "size": 20,
              "weight": "semibold",
              "align": "left",
              "padding": 16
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
              "type": "text",
              "value": "🌱 Complete Wellness Range",
              "size": 18,
              "weight": "medium",
              "align": "left",
              "padding": 16
            },
            {
              "type": "grid",
              "images": [
                "assets/images/capculs.png",
                "assets/images/capculs1.png",
                "assets/images/capculs3.png",
                "assets/images/capculs.png"
              ],
              "columns": 2,
              "spacing": 12,
              "padding": 16
            },
            {
              "type": "text",
              "value": "🎥 Learn About Ayurveda",
              "size": 18,
              "weight": "medium",
              "align": "left",
              "padding": 16
            },
            {
              "type": "video",
              "url": "https://www.instagram.com/reel/DEHimI3hXgb/?utm_source=ig_web_copy_link",
              "autoPlay": false,
              "loop": false,
              "height": 200,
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
        error = 'Error loading data: $e';
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F8F0),
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.green.shade400, Colors.green.shade600],
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.eco, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Muditam Ayurveda',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 18,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                Text(
                  'Natural Wellness',
                  style: TextStyle(
                    fontSize: 12,
                    color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                  ),
                ),
              ],
            ),
          ],
        ),
        backgroundColor: Theme.of(context).colorScheme.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        actions: [
          Stack(
            children: [
              Container(
                margin: const EdgeInsets.only(right: 8),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: IconButton(
                  icon: Icon(
                    Icons.shopping_bag_outlined,
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => CartPage()),
                    );
                  },
                ),
              ),
              if (CartModel().itemCount > 0)
                Positioned(
                  right: 4,
                  top: 4,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 16,
                      minHeight: 16,
                    ),
                    child: Text(
                      '${CartModel().itemCount}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),

        ],
      ),
      body: _selectedIndex == 0 ? _buildBody() : _getSelectedPage(),
      bottomNavigationBar: _buildCustomBottomNav(),

    );
  }

  Widget _getSelectedPage() {
    switch (_selectedIndex) {
      case 1:
        return CartPage();
      case 2:
        return ProductDetailPage(
          imageUrl: 'assets/images/capculs.png',
          index: 0,
        );
      case 3:
        return ProfilePage();
      default:
        return _buildBody();
    }
  }

  Widget _buildCustomBottomNav() {
    return Container(
      height: 60,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.green.shade400, Colors.green.shade600],
        ),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(25),
          topRight: Radius.circular(25),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: Offset(0, -5),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildNavItem(Icons.home_rounded, 'Home', 0),
          _buildNavItem(Icons.shopping_cart_rounded, 'Cart', 1),
          _buildNavItem(Icons.production_quantity_limits, 'Product', 2),
          _buildNavItem(Icons.person_rounded, 'Profile', 3),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    bool isSelected = _selectedIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedIndex = index),
        child: AnimatedContainer(
          duration: Duration(milliseconds: 200),
          padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6),
          decoration: BoxDecoration(
            color: isSelected ? Colors.white.withOpacity(0.2) : Colors.transparent,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                color: isSelected ? Colors.white : Colors.white.withOpacity(0.6),
                size: 22,
              ),
              SizedBox(height: 2),
              Text(
                label,
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.white.withOpacity(0.6),
                  fontSize: 10,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBody() {
    if (isLoading) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(color: Theme.of(context).colorScheme.primary),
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
          colors: [Color(0xFFF0F8F0), Color(0xFFE8F5E8)],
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