import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart' as cs;

import '../../data/repositories/product_repository.dart';
import '../../data/cart_storage.dart';
import '../../models/product_model.dart';
import '../../widgets/product_card.dart';
import '../../widgets/app_bar_custom.dart';
import '../../widgets/cart_button.dart';
import '../../widgets/app_drawer.dart';
import '../cart/cart_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ProductRepository _repo = ProductRepository();

  late List<ProductModel> allProducts;
  List<ProductModel> filteredProducts = [];

  final TextEditingController searchC = TextEditingController();

  int activeBanner = 0;

  final List<String> banners = [
    'assets/images/banner1.png',
    'assets/images/banner2.png',
    'assets/images/banner3.png',
  ];

  @override
  void initState() {
    super.initState();
    allProducts = _repo.getAll();
    filteredProducts = allProducts;
  }

  @override
  void dispose() {
    searchC.dispose();
    super.dispose();
  }

  void filterProduct(String keyword) {
    setState(() {
      filteredProducts = allProducts
          .where((p) =>
              p.name.toLowerCase().contains(keyword.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      drawer: const AppDrawer(),

      appBar: AppBarCustom(
        title: 'SEKANDUNG BOYS',
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        actions: [
          CartButton(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CartPage()),
              ).then((_) => setState(() {}));
            },
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // SEARCH
            Container(
              padding: const EdgeInsets.all(12),
              color: Colors.brown,
              child: Container(
                height: 42,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: TextField(
                  controller: searchC,
                  onChanged: filterProduct,
                  decoration: const InputDecoration(
                    icon: Icon(Icons.search),
                    hintText: "Cari makanan favorit...",
                    border: InputBorder.none,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            // BANNER
            cs.CarouselSlider(
              options: cs.CarouselOptions(
                height: 170,
                autoPlay: true,
                viewportFraction: 0.92,
                enlargeCenterPage: true,
                autoPlayInterval: const Duration(seconds: 3),
                onPageChanged: (index, reason) {
                  setState(() {
                    activeBanner = index;
                  });
                },
              ),
              items: banners.map((img) {
                return ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Image.asset(
                    img,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 14),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                "Produk Rekomendasi",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 12),

            // 🔥 GRID FIXED
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: filteredProducts.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,

                  // 🔥 FIX UTAMA
                  childAspectRatio: 0.9,
                ),
                itemBuilder: (context, index) {
                  return ProductCard(
                    product: filteredProducts[index],
                    onAdd: () {
                      setState(() {
                        CartStorage.add(filteredProducts[index]);
                      });
                    },
                  );
                },
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
