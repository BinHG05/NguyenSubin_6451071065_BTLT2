import 'package:flutter/material.dart';
import '../models/product.dart';
import '../utils/constants.dart';

class ProductGridView extends StatelessWidget {
  const ProductGridView({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Product> products = [
      Product(
        name: 'Giày Chạy Bộ Nam',
        price: '₫950,000',
        rating: '4.5/5',
        imageUrl: 'asset/images/giay_nam.png',
      ),
      Product(
        name: 'Áo Thun Tập Luyện',
        price: '₫350,000',
        rating: '4.5/5',
        imageUrl: 'asset/images/ao_thun.png',
      ),
      Product(
        name: 'Bóng Đá Thể Thao',
        price: '₫450,000',
        rating: '4.5/5',
        imageUrl: 'asset/images/bong_da.png',
      ),
      Product(
        name: 'Túi Thể Thao',
        price: '₫1,250,000',
        rating: '4.5/5',
        imageUrl: 'asset/images/tui_the_thao.png',
      ),
      Product(
        name: 'Mũ Lưỡi Trai',
        price: '₫250,000',
        rating: '4.5/5',
        imageUrl: 'asset/images/mu_luoi_trai.png',
      ),
      Product(
        name: 'Vớ Thể Thao Cao Cấp',
        price: '₫80,000',
        rating: '4.5/5',
        imageUrl: 'asset/images/vo_the_thao.png',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.arrow_back),
        title: const Text('Cửa Hàng Thể Thao'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: const [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: Icon(Icons.search),
          ),
        ],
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
            child: GridView.count(
              crossAxisCount: 2,
              padding: const EdgeInsets.all(12),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.75, // Adjust height-to-width ratio
              children: products
                  .map((product) => _buildGridTile(product))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGridTile(Product product) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      clipBehavior: Clip.antiAlias,
      child: GridTile(
        footer: Container(
          color: Colors.white,
          padding: const EdgeInsets.all(8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                product.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    product.price,
                    style: const TextStyle(
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.orange, size: 14),
                      Text(
                        ' ${product.rating}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
        child: Container(
          color: Colors.white,
          padding: const EdgeInsets.only(bottom: 60), // Space for footer
          child: Image.asset(
            product.imageUrl,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return const Icon(
                Icons.shopping_bag,
                size: 50,
                color: Colors.grey,
              );
            },
          ),
        ),
      ),
    );
  }
}
