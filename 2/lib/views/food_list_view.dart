import 'package:flutter/material.dart';
import '../models/food.dart';
import '../utils/constants.dart';
import '../widget/food_item_widget.dart';

class FoodListView extends StatelessWidget {
  const FoodListView({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Food> foods = [
      Food(
        name: 'Phở Bò',
        description: 'Phở Bò Đặc Biệt',
        priceText: '65,000 VNĐ',
        imageUrl: 'asset/images/pho_bo.png',
      ),
      Food(
        name: 'Bún Chả',
        description: 'Bún Chả Hà Nội',
        priceText: '55,000 VNĐ',
        imageUrl: 'asset/images/bun_cha.png',
      ),
      Food(
        name: 'Cơm Tấm',
        description: 'Cơm Tấm Sườn Bì Chả',
        priceText: '50,000 VNĐ',
        imageUrl: 'asset/images/com_tam.png',
      ),
      Food(
        name: 'Bánh Mì',
        description: 'Bánh Mì Thịt Nướng',
        priceText: '35,000 VNĐ',
        imageUrl: 'asset/images/banh_mi.png',
      ),
      Food(
        name: 'Gỏi Cuốn',
        description: 'Gỏi Cuốn Tôm Thịt',
        priceText: '40,000 VNĐ',
        imageUrl: 'asset/images/goi_cuon.png',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('DANH SÁCH MÓN ĂN'),
        backgroundColor: const Color(0xFF1565C0), // Blue 800
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8),
            width: double.infinity,
            color: Colors.white,
            child: Text(
              Constants.mssv,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.red,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: foods.length,
              itemBuilder: (context, index) {
                return FoodItemWidget(food: foods[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}
