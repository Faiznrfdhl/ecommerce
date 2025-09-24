import 'package:flutter/material.dart';

class SemuaPage extends StatefulWidget {
  final String selectedTab;
  const SemuaPage({super.key, required this.selectedTab});

  @override
  State<SemuaPage> createState() => _SemuaPageState();
}

class _SemuaPageState extends State<SemuaPage> {
  int _selectedIndex = 1; // default tab Shop

  final kategoriList = ["Terbaru", "Peralatan Lab", "Skafasa", "Lainnya"];

  final produkList = [
    {
      "image": "assets/images/product.jpg",
      "title": "Sabun Cuci",
      "harga": "Rp 39.000",
      "sold": "19 kali dijual",
    },
    {
      "image": "assets/images/product.jpg",
      "title": "Sabun Cuci",
      "harga": "Rp 39.000",
      "sold": "13 kali dijual",
    },
    {
      "image": "assets/images/product.jpg",
      "title": "Sabun Cuci",
      "harga": "Rp 39.000",
      "sold": "13 kali dijual",
    },
    {
      "image": "assets/images/product.jpg",
      "title": "Sabun Cuci",
      "harga": "Rp 39.000",
      "sold": "13 kali dijual",
    },
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    // bisa ditambah navigasi page sesuai kebutuhan
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Semua", style: TextStyle(color: Colors.black)),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.black),
            onPressed: () {},
          )
        ],
      ),
      body: Column(
        children: [
          // ====== Tab Kategori ======
          SizedBox(
            height: 50,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: kategoriList.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final kategori = kategoriList[index];
                final isSelected = kategori == widget.selectedTab;
                return ChoiceChip(
                  label: Text(kategori),
                  selected: isSelected,
                  onSelected: (_) {
                    // nanti bisa filter produk berdasarkan kategori
                  },
                  selectedColor: Colors.black,
                  labelStyle: TextStyle(
                    color: isSelected ? Colors.white : Colors.black,
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 8),

          // ====== Grid Produk ======
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // 2 kolom
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.7, // biar proporsi mirip desain
              ),
              itemCount: produkList.length,
              itemBuilder: (context, index) {
                final item = produkList[index];
                return Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        blurRadius: 5,
                        offset: const Offset(0, 3),
                      )
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Gambar produk + tombol favorit
                      Stack(
                        children: [
                          ClipRRect(
                            borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(12)),
                            child: Image.network(
                              item["image"]!,
                              height: 140,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Positioned(
                            right: 8,
                            bottom: 8,
                            child: CircleAvatar(
                              radius: 16,
                              backgroundColor: Colors.white,
                              child: IconButton(
                                padding: EdgeInsets.zero,
                                icon: const Icon(Icons.favorite_border,
                                    size: 16, color: Colors.black),
                                onPressed: () {},
                              ),
                            ),
                          ),
                        ],
                      ),

                      // Info produk
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item["sold"]!,
                                style: const TextStyle(
                                    fontSize: 12, color: Colors.grey)),
                            const SizedBox(height: 4),
                            Text(item["title"]!,
                                style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500)),
                            const SizedBox(height: 4),
                            Text(item["harga"]!,
                                style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),

      // ====== Bottom Navigation ======
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart), label: "Shop"),
          BottomNavigationBarItem(
              icon: Icon(Icons.shopping_bag_outlined), label: "Bag"),
          BottomNavigationBarItem(
              icon: Icon(Icons.favorite_border), label: "Favorites"),
          BottomNavigationBarItem(
              icon: Icon(Icons.person_outline), label: "Profile"),
        ],
      ),
    );
  }
}
