import 'package:flutter/material.dart';
import 'kategori/semua_page.dart';

class KategoriPage extends StatelessWidget {
  const KategoriPage({super.key});

  void _navigateToProduk(BuildContext context, String kategori) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SemuaPage(selectedTab: kategori),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> kategoriList = [
      {"title": "Terbaru", "image": "https://picsum.photos/200/300"},
      {"title": "Skafasa", "image": "https://picsum.photos/200/301"},
      {"title": "Peralatan Lab", "image": "https://picsum.photos/200/302"},
      {"title": "Lihat Semua", "image": "https://picsum.photos/200/303"},
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false, // ✅ nggak ada tombol back
        title: const Text(
          "Kategori",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 🔹 Banner
            Container(
              margin: const EdgeInsets.all(12),
              height: 120,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                image: const DecorationImage(
                  image: NetworkImage("https://picsum.photos/400/200"),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.black.withOpacity(0.4),
                ),
                child: const Center(
                  child: Text(
                    "SKAFASA\nProduk Unggulan\nPoltekkes Kesuma Bangsa",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
            ),

            // 🔹 Daftar kategori
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: kategoriList.length,
              itemBuilder: (context, index) {
                final kategori = kategoriList[index];
                return GestureDetector(
                  onTap: () => _navigateToProduk(context, kategori["title"]!),
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.1),
                          blurRadius: 6,
                          offset: const Offset(0, 3),
                        )
                      ],
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Text(
                              kategori["title"]!,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                        ClipRRect(
                          borderRadius: const BorderRadius.only(
                            topRight: Radius.circular(12),
                            bottomRight: Radius.circular(12),
                          ),
                          child: Image.network(
                            kategori["image"]!,
                            width: 100,
                            height: 80,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
