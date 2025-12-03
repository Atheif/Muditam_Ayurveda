import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/component_model.dart';
import '../models/cart_model.dart';
import '../product_detail_page.dart';
import '../pages/cart_page.dart';
import '../pages/buy_page.dart';

class GridWidget extends StatelessWidget {
  final GridModel model;

  const GridWidget({Key? key, required this.model}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(model.padding ?? 0),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: model.columns,
          crossAxisSpacing: model.spacing,
          mainAxisSpacing: model.spacing,
          childAspectRatio: 0.75,
        ),
        itemCount: model.images.length,
        itemBuilder: (context, index) {
          final colors = [
            [Colors.blue.shade400, Colors.purple.shade400],
            [Colors.pink.shade400, Colors.red.shade400],
            [Colors.orange.shade400, Colors.yellow.shade400],
            [Colors.green.shade400, Colors.teal.shade400],
          ];
          final colorPair = colors[index % colors.length];
          
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProductDetailPage(
                    imageUrl: model.images[index],
                    index: index,
                  ),
                ),
              );
            },
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border(
                  left: BorderSide(
                    width: 6.0,
                    color: index % 2 == 0 ? Colors.purple : Colors.green,
                  ),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 3,
                    child: Stack(
                      children: [
                        ClipRRect(
                          borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                          child: model.images[index].startsWith('assets/')
                              ? Image.asset(
                                  model.images[index],
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                  height: double.infinity,
                                )
                              : CachedNetworkImage(
                                  imageUrl: model.images[index],
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                  height: double.infinity,
                                ),
                        ),
                        if (index % 3 == 0)
                          Positioned(
                            top: 8,
                            left: 8,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.red,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Text(
                                '50% OFF',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        Positioned(
                          top: 8,
                          right: 8,
                          child: GestureDetector(
                            onTap: () {
                              final cart = CartModel();
                              final productNames = ['Ashwagandha Capsules', 'Triphala Powder', 'Turmeric Capsules', 'Brahmi Tablets'];
                              final productDescriptions = ['Stress relief & energy', 'Digestive health', 'Anti-inflammatory', 'Brain health'];
                              
                              cart.addItem(CartItem(
                                id: productNames[index % 4],
                                name: productNames[index % 4],
                                image: model.images[index],
                                description: productDescriptions[index % 4],
                                price: 299.0,
                              ));
                              
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('${productNames[index % 4]} added to cart'),
                                  backgroundColor: Colors.green.shade600,
                                ),
                              );
                            },
                            child: Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.9),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.favorite_border,
                                size: 16,
                                color: Colors.red,
                              ),
                            ),
                          ),
                        ),

                      ],
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  ['Ashwagandha Capsules', 'Triphala Powder', 'Turmeric Capsules', 'Brahmi Tablets'][index % 4],
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black87,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => ProductDetailPage(
                                        imageUrl: model.images[index],
                                        index: index,
                                      ),
                                    ),
                                  );
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                    color: Colors.green,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.add,
                                    size: 14,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            ['Stress relief & energy', 'Digestive health', 'Anti-inflammatory', 'Brain health'][index % 4],
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}