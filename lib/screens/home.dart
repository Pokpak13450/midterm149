import 'package:flutter/material.dart';
import '../models/shirt.dart';
import 'insert_page.dart';
import 'product_detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Shirt> shirts = [
    // ✅ โปโล
    Shirt(
      brand: "Nike",
      type: "โปโล",
      size: "M",
      chest: 38,
      price: 550,
      imageUrl: "https://media.allonline.7eleven.co.th/pdmain/396316_00_gq_polo.jpg",
      imageUrlBack: "https://f.btwcdn.com/store-35589/product/1d1d14c7-2ebd-e96c-e1d3-60ced933cebc.jpg",
      logoUrl: "https://www.idgthailand.com/wp-content/uploads/2015/04/6804169-nike-cool-logo.jpg",
    ),

    // ✅ เสื้อยืด
    Shirt(
      brand: "Essentials",
      type: "เสื้อยืด",
      size: "L",
      chest: 42,
      price: 10000,
      imageUrl: "https://genesis17.com/cdn/shop/files/FearofGodEssentialsT-shirtHolidayBlack_FW24_1.jpg?v=1749912299&width=1200",
      imageUrlBack: "https://d2cva83hdk3bwc.cloudfront.net/balenciaga-tape-type-t-shirt-medium-fit-in-black-vintage-jersey-2.jpg",
      logoUrl: "https://genesis17.com/cdn/shop/articles/FOG-ESSENTIALS-1200-X-630_fa7a60bd-fc26-41f2-abca-0384e0e5cc74.webp?v=1739356688",
    ),

    // ✅ เสื้อกันหนาว
    Shirt(
      brand: "H&M",
      type: "เสื้อกันหนาว",
      size: "XL",
      chest: 48,
      price: 1099,
      imageUrl: "https://d29c1z66frfv6c.cloudfront.net/pub/media/catalog/product/large/bc3215924e85421396ec36e835bd00cbce55a9d7_xxl-1.jpg",
      imageUrlBack: "https://d29c1z66frfv6c.cloudfront.net/pub/media/catalog/product/large/3a737947901dcec50a1d5a2a936638f921088291_xxl-1.jpg",
      logoUrl: "https://1000logos.net/wp-content/uploads/2017/02/HM-Logo.png",
    ),

    // ✅ เสื้อเชิ้ตแขนยาว
    Shirt(
      brand: "Louis Vuitton",
      type: "เสื้อเชิ้ตแขนยาว",
      size: "L",
      chest: 42,
      price: 5200,
      imageUrl: "https://th.louisvuitton.com/images/is/image/lv/1/PP_VP_L/louis-vuitton-embroidered-signature-long-sleeved-shirt--HTS78WUNJ900_PM2_Front%20view.png?wid=1090&hei=1090",
      imageUrlBack: "https://th.louisvuitton.com/images/is/image/lv/1/PP_VP_L/louis-vuitton-embroidered-signature-long-sleeved-shirt--HTS78WUNJ900_PM1_Cropped%20worn%20view.png?wid=1090&hei=1090",
      logoUrl: "https://style.katexoxo.com/wp-content/uploads/2020/09/1-23-1024x576.jpg",
    ),

    // ✅ เสื้อคุมแขนยาว
    Shirt(
      brand: "Essentials",
      type: "เสื้อคุมแขนยาว",
      size: "L",
      chest: 42,
      price: 50000,
      imageUrl: "https://d2cva83hdk3bwc.cloudfront.net/fear-of-god-essentials-pullover-hoodie-applique-logo-dark-slate-stretch-limo-black--ss20--1.jpg",
      imageUrlBack: "https://d2cva83hdk3bwc.cloudfront.net/fear-of-god-essentials-pullover-hoodie-applique-logo-dark-slate-stretch-limo-black--ss20--1.jpg",
      logoUrl: "https://genesis17.com/cdn/shop/articles/FOG-ESSENTIALS-1200-X-630_fa7a60bd-fc26-41f2-abca-0384e0e5cc74.webp?v=1739356688",
    ),

    // ✅ เสื้อเชิ้ตแขนสั้น
    Shirt(
      brand: "Louis Vuitton",
      type: "เสื้อเชิ้ตแขนสั้น",
      size: "L",
      chest: 42,
      price: 69000,
      imageUrl: "https://th.louisvuitton.com/images/is/image/lv/1/PP_VP_L/louis-vuitton-monogram-striped-short-sleeved-shirt--HTS37WUVD527_PM2_Front%20view.png?wid=1090&hei=1090",
      imageUrlBack: "https://th.louisvuitton.com/images/is/image/lv/1/PP_VP_L/louis-vuitton-monogram-striped-short-sleeved-shirt--HTS37WUVD527_PM1_Cropped%20worn%20view.png?wid=1090&hei=1090",
      logoUrl: "https://style.katexoxo.com/wp-content/uploads/2020/09/1-23-1024x576.jpg",
    ),
  ];

  final List<String> categories = [
    "ทั้งหมด",
    "โปโล",
    "เสื้อยืด",
    "เสื้อกันหนาว",
    "เสื้อเชิ้ตแขนยาว",
    "เสื้อคุมแขนยาว",
    "เสื้อเชิ้ตแขนสั้น",
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: categories.length,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.orange.shade200,
          centerTitle: true,
          title: const Text(
            "CET STORE 149",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 24,
              color: Colors.black,
            ),
          ),
          bottom: TabBar(
            isScrollable: true,
            indicatorColor: Colors.black,
            labelColor: Colors.black,
            unselectedLabelColor: Color.fromARGB(255, 10, 10, 10),
            tabs: categories.map((c) => Tab(text: c)).toList(),
          ),
        ),
        body: TabBarView(
          children: categories.map((category) {
            final filtered = category == "ทั้งหมด"
                ? shirts
                : shirts.where((s) => s.type == category).toList();

            if (filtered.isEmpty) {
              return const Center(child: Text("ไม่มีสินค้า"));
            }

            return ListView.builder(
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                final shirt = filtered[index];
                return Card(
                  margin: const EdgeInsets.all(10),
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProductDetailPage(shirt: shirt),
                        ),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Image.network(
                                shirt.imageUrl,
                                width: 80,
                                height: 80,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                    const Icon(Icons.image_not_supported, size: 60),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("${shirt.brand} (${shirt.type})",
                                        style: const TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold)),
                                    Text("ไซต์: ${shirt.size} | รอบอก: ${shirt.chest}\""),
                                    Text("ราคา: ${shirt.price} บาท"),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Image.network(
                                shirt.logoUrl,
                                width: 40,
                                height: 40,
                                fit: BoxFit.contain,
                                errorBuilder: (context, error, stackTrace) =>
                                    const Icon(Icons.store,
                                        size: 30,
                                        color: Color.fromARGB(255, 4, 4, 4)),
                              ),
                              const SizedBox(width: 6),
                              const Text(
                                "CET STORE 149",
                                style: TextStyle(
                                    fontSize: 14,
                                    color: Color.fromARGB(255, 0, 0, 0)),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          }).toList(),
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: Colors.orange.shade200,
          child: const Icon(Icons.add, color: Colors.black),
          onPressed: () async {
            final newShirt = await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => InsertPage(existingShirts: shirts),
              ),
            );

            if (newShirt != null && newShirt is Shirt) {
              setState(() {
                shirts.add(newShirt);
              });
            }
          },
        ),
      ),
    );
  }
}
