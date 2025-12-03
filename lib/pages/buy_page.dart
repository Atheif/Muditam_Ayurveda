import 'package:flutter/material.dart';
import '../models/cart_model.dart';

class BuyPage extends StatefulWidget {
  final String productId;
  final String productName;
  final String productImage;
  final String productDescription;
  final double price;

  const BuyPage({
    Key? key,
    required this.productId,
    required this.productName,
    required this.productImage,
    required this.productDescription,
    required this.price,
  }) : super(key: key);

  @override
  _BuyPageState createState() => _BuyPageState();
}

class _BuyPageState extends State<BuyPage> {
  int selectedPlan = 1;
  final List<Map<String, dynamic>> plans = [
    {'duration': '10 Days', 'price': 465, 'originalPrice': 599, 'tablets': '20 Tablets'},
    {'duration': '1 month', 'price': 990, 'originalPrice': 1395, 'tablets': '60 Tablets'},
    {'duration': '2 Months', 'price': 1960, 'originalPrice': 2790, 'tablets': '120 Tablets'},
    {'duration': '3 Months', 'price': 2910, 'originalPrice': 4185, 'tablets': '180 Tablets'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: Text('Order Summary'),
        backgroundColor: Colors.green.shade600,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      padding: EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 15)],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.asset(
                          widget.productImage,
                          height: 250,
                          width: 250,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 24),
                  Container(
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.eco, color: Colors.green.shade600, size: 20),
                            SizedBox(width: 8),
                            Text('100% Natural', style: TextStyle(color: Colors.green.shade600, fontWeight: FontWeight.w500)),
                          ],
                        ),
                        SizedBox(height: 12),
                        Text(
                          widget.productName,
                          style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.black87),
                        ),
                        SizedBox(height: 8),
                        Text(
                          widget.productDescription,
                          style: TextStyle(fontSize: 16, color: Colors.grey.shade600, height: 1.4),
                        ),
                        SizedBox(height: 16),
                        Row(
                          children: [
                            Icon(Icons.star, color: Colors.amber, size: 20),
                            SizedBox(width: 4),
                            Text('4.8 (2,847 reviews)', style: TextStyle(color: Colors.grey.shade600)),
                          ],
                        ),
                        SizedBox(height: 16),
                        Text('Key Benefits:', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                        SizedBox(height: 8),
                        _buildBenefit('✓ Clinically tested formula'),
                        _buildBenefit('✓ No artificial preservatives'),
                        _buildBenefit('✓ GMP certified manufacturing'),
                        _buildBenefit('✓ 30-day money back guarantee'),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                  Text('Choose Your Plan', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  SizedBox(height: 16),
                  GridView.count(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    childAspectRatio: 0.8,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    children: [
                      _buildPlanCard('10 Days', '₹465', '₹599', '20 Tablets', false, false),
                      _buildPlanCard('1 month', '₹990', '₹1,395', '60 Tablets', false, false),
                      _buildPlanCard('2 Months', '₹1,960', '₹2,790', '120 Tablets', true, false),
                      _buildPlanCard('3 Months', '₹2,910', '₹4,185', '180 Tablets', false, true),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10, offset: Offset(0, -2))],
            ),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _addToCart,
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: Colors.green.shade600),
                      padding: EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: Text('Add to Cart', style: TextStyle(color: Colors.green.shade600, fontWeight: FontWeight.bold)),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _buyNow,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green.shade600,
                      padding: EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: Text('Buy Now', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _addToCart() {
    final cart = CartModel();
    cart.addItem(CartItem(
      id: '${widget.productId}_${plans[selectedPlan]['duration']}',
      name: '${widget.productName} - ${plans[selectedPlan]['duration']}',
      image: widget.productImage,
      description: '${widget.productDescription} - ${plans[selectedPlan]['tablets']}',
      price: plans[selectedPlan]['price'].toDouble(),
    ));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${plans[selectedPlan]['duration']} plan added to cart'),
        backgroundColor: Colors.green.shade600,
      ),
    );
  }

  Widget _buildBenefit(String benefit) {
    return Padding(
      padding: EdgeInsets.only(bottom: 4),
      child: Text(benefit, style: TextStyle(color: Colors.grey.shade700)),
    );
  }

  Widget _buildPlanCard(String duration, String price, String originalPrice, String tablets, bool isBestseller, bool isRecommended) {
    int index = duration == '10 Days' ? 0 : duration == '1 month' ? 1 : duration == '2 Months' ? 2 : 3;
    bool isSelected = selectedPlan == index;
    
    return GestureDetector(
      onTap: () => setState(() => selectedPlan = index),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? Colors.green.shade600 : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8)],
        ),
        child: Stack(
          children: [
            if (isBestseller)
              Positioned(
                top: -5,
                left: 0,
                right: 0,
                child: Center(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text('BESTSELLER', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                  ),
                ),
              ),
            if (isRecommended)
              Positioned(
                top: -5,
                left: 0,
                right: 0,
                child: Center(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text('RECOMMENDED', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                  ),
                ),
              ),
            Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: isBestseller || isRecommended ? 12 : 0),
                  Text(duration, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(originalPrice, style: TextStyle(fontSize: 12, decoration: TextDecoration.lineThrough, color: Colors.grey)),
                      SizedBox(width: 4),
                    ],
                  ),
                  Text(price, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  SizedBox(height: 4),
                  Text('MRP (incl. of all taxes)', style: TextStyle(fontSize: 10, color: Colors.grey.shade600)),
                  Spacer(),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.green.shade600 : Colors.grey.shade400,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(tablets, style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w500), textAlign: TextAlign.center),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _buyNow() {
    _showRazorpayPayment();
  }

  void _showRazorpayPayment() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.7,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Color(0xFF3395FF),
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: Row(
                children: [
                  Image.asset('assets/images/razorpay_logo.png', height: 30, errorBuilder: (context, error, stackTrace) => 
                    Text('Razorpay', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold))),
                  Spacer(),
                  Text('₹${plans[selectedPlan]['price']}', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Pay ${widget.productName}', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                    SizedBox(height: 8),
                    Text('Muditam Ayurveda', style: TextStyle(color: Colors.grey.shade600)),
                    SizedBox(height: 20),
                    _buildPaymentOption('UPI', Icons.account_balance_wallet, 'Pay by any UPI app'),
                    _buildPaymentOption('Cards', Icons.credit_card, 'Debit/Credit Cards'),
                    _buildPaymentOption('NetBanking', Icons.account_balance, 'All Indian Banks'),
                    _buildPaymentOption('Wallets', Icons.wallet, 'Paytm, PhonePe, Amazon Pay'),
                    Spacer(),
                    Container(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _processPayment,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF3395FF),
                          padding: EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        child: Text('Pay ₹${plans[selectedPlan]['price']}', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentOption(String title, IconData icon, String subtitle) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey.shade600),
          SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: TextStyle(fontWeight: FontWeight.w600)),
              Text(subtitle, style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
            ],
          ),
          Spacer(),
          Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey.shade400),
        ],
      ),
    );
  }

  void _processPayment() {
    Navigator.pop(context);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.check_circle, color: Colors.green, size: 60),
            SizedBox(height: 16),
            Text('Payment Successful!', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text('Order ID: #RZP${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}'),
            SizedBox(height: 8),
            Text('Amount: ₹${plans[selectedPlan]['price']}', style: TextStyle(fontWeight: FontWeight.w600)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.of(context).pop();
            },
            child: Text('Continue Shopping'),
          ),
        ],
      ),
    );
  }
}