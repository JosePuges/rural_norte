import 'package:flutter/material.dart';

import '../../data/dummy_ads.dart';
import '../../domain/ad_model.dart';
import '../../widgets/ad_card.dart';
import 'ad_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedRegion = 'Todas';
  String selectedCategory = 'Todas las categorías';

  final List<String> regions = ['Todas', 'Asturias', 'Galicia', 'León'];

  final List<String> categories = [
    'Todas las categorías',
    'Ganadería',
    'Agricultura y huerta',
    'Herramientas y maquinaria',
    'Servicios rurales',
  ];

  @override
  Widget build(BuildContext context) {
    final List<AdModel> ads = dummyAds;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F6F0),
      appBar: AppBar(
        title: const Text(
          'Rural Norte',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFFF8F6F0),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Busca productos, animales y servicios rurales',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1F3D2B),
            ),
          ),

          const SizedBox(height: 16),

          DropdownButtonFormField<String>(
            initialValue: selectedRegion,
            decoration: const InputDecoration(
              labelText: 'Comunidad / zona',
              border: OutlineInputBorder(),
            ),
            items: regions.map((region) {
              return DropdownMenuItem(value: region, child: Text(region));
            }).toList(),
            onChanged: (value) {
              setState(() {
                selectedRegion = value!;
              });
            },
          ),

          const SizedBox(height: 12),

          DropdownButtonFormField<String>(
            initialValue: selectedCategory,
            decoration: const InputDecoration(
              labelText: 'Categoría',
              border: OutlineInputBorder(),
            ),
            items: categories.map((category) {
              return DropdownMenuItem(value: category, child: Text(category));
            }).toList(),
            onChanged: (value) {
              setState(() {
                selectedCategory = value!;
              });
            },
          ),

          const SizedBox(height: 16),

          TextField(
            decoration: InputDecoration(
              hintText: 'Buscar ganado, aperos, servicios...',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            'Anuncios recientes',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 12),

          if (ads.isEmpty)
            const Padding(
              padding: EdgeInsets.only(top: 24),
              child: Text(
                'Todavía no hay anuncios publicados.',
                style: TextStyle(color: Colors.grey),
              ),
            )
          else
            ...ads.map((ad) {
              return AdCard(
                ad: ad,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => AdDetailScreen(ad: ad)),
                  );
                },
              );
            }),
        ],
      ),
    );
  }
}
