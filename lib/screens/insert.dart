import 'package:flutter/material.dart';
import '../models/shirt.dart';

class InsertPage extends StatefulWidget {
  final List<Shirt> existingShirts; 
  const InsertPage({super.key, required this.existingShirts});

  @override
  State<InsertPage> createState() => _InsertPageState();
}

class _InsertPageState extends State<InsertPage> {
  final _formKey = GlobalKey<FormState>();

  String? _selectedBrand;
  String? _selectedType;
  String? _selectedSize;
  Shirt? _selectedShirt; // เลือกรูปจากรายการเดิม

  final List<String> types = [
    "โปโล",
    "เสื้อยืด",
    "เสื้อกันหนาว",
    "เสื้อเชิ้ตแขนยาว",
    "เสื้อคุมแขนยาว",
    "เสื้อเชิ้ตแขนสั้น",
  ];

  final List<String> sizes = ["SS","S","M","L","XL","2XL","3XL"];

  final TextEditingController chestController = TextEditingController();
  final TextEditingController priceController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.existingShirts.isNotEmpty) {
      _selectedShirt = widget.existingShirts.first;
      _selectedBrand = _selectedShirt!.brand;
      _selectedType = _selectedShirt!.type;
      _selectedSize = _selectedShirt!.size;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("เพิ่มสินค้า"),
        backgroundColor: Colors.orange.shade200,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              // ✅ เลือกรูปจาก existingShirts
              DropdownButtonFormField<Shirt>(
                value: _selectedShirt,
                decoration: const InputDecoration(labelText: "เลือกรูปสินค้า"),
                items: widget.existingShirts.map((shirt) {
                  return DropdownMenuItem(
                    value: shirt,
                    child: Row(
                      children: [
                        Image.network(
                          shirt.imageUrl,
                          width: 50,
                          height: 50,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              const Icon(Icons.image, size: 40),
                        ),
                        const SizedBox(width: 10),
                        Text("${shirt.brand} (${shirt.type})"),
                      ],
                    ),
                  );
                }).toList(),
                onChanged: (val) {
                  setState(() {
                    _selectedShirt = val!;
                    _selectedBrand = val.brand;
                    _selectedType = val.type;
                    _selectedSize = val.size;
                  });
                },
                validator: (val) => val == null ? "กรุณาเลือกรูป" : null,
              ),

              const SizedBox(height: 12),

              // ✅ แบรนด์
              DropdownButtonFormField<String>(
                value: _selectedBrand,
                decoration: const InputDecoration(labelText: "แบรนด์"),
                items: widget.existingShirts
                    .map((s) => s.brand)
                    .toSet()
                    .map((b) => DropdownMenuItem(value: b, child: Text(b)))
                    .toList(),
                onChanged: (val) => setState(() => _selectedBrand = val),
                validator: (val) => val == null ? "กรุณาเลือกแบรนด์" : null,
              ),

              // ✅ ประเภท
              DropdownButtonFormField<String>(
                value: _selectedType,
                decoration: const InputDecoration(labelText: "ประเภท"),
                items: types
                    .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                    .toList(),
                onChanged: (val) => setState(() => _selectedType = val),
                validator: (val) => val == null ? "กรุณาเลือกประเภท" : null,
              ),

              // ✅ ไซส์
              DropdownButtonFormField<String>(
                value: _selectedSize,
                decoration: const InputDecoration(labelText: "ไซส์"),
                items: sizes
                    .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                    .toList(),
                onChanged: (val) => setState(() => _selectedSize = val),
                validator: (val) => val == null ? "กรุณาเลือกไซส์" : null,
              ),

              // ✅ รอบอก
              TextFormField(
                controller: chestController,
                decoration: const InputDecoration(labelText: "รอบอก (นิ้ว)"),
                keyboardType: TextInputType.number,
                validator: (val) {
                  if (val == null || val.isEmpty) return "กรุณากรอกรอบอก";
                  if (int.tryParse(val) == null) return "กรุณากรอกตัวเลขเท่านั้น";
                  return null;
                },
              ),

              // ✅ ราคา
              TextFormField(
                controller: priceController,
                decoration: const InputDecoration(labelText: "ราคา (บาท)"),
                keyboardType: TextInputType.number,
                validator: (val) {
                  if (val == null || val.isEmpty) return "กรุณากรอกราคา";
                  if (int.tryParse(val) == null) return "กรุณากรอกตัวเลขเท่านั้น";
                  return null;
                },
              ),

              const SizedBox(height: 20),

              // ✅ ปุ่มบันทึก
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange.shade200,
                  foregroundColor: Colors.black,
                ),
                onPressed: () {
                  if (_formKey.currentState!.validate() && _selectedShirt != null) {
                    final newShirt = Shirt(
                      brand: _selectedBrand!,
                      type: _selectedType!,
                      size: _selectedSize!,
                      chest: int.parse(chestController.text),
                      price: int.parse(priceController.text),
                      imageUrl: _selectedShirt!.imageUrl,
                      imageUrlBack: _selectedShirt!.imageUrlBack,
                      logoUrl: _selectedShirt!.logoUrl,
                    );
                    Navigator.pop(context, newShirt);
                  }
                },
                child: const Text("เพิ่มสินค้า"),
              )
            ],
          ),
        ),
      ),
    );
  }
}
