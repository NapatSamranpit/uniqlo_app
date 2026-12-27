import 'package:material_ui/material_ui.dart';

class Product {
  const Product(this.no, this.name, this.price, this.colors,
      {this.oldPrice, this.size = 'XS-3XL', this.rating = 4.8, this.reviews = 50});

  final int no, price, reviews;
  final int? oldPrice;
  final String name, size;
  final double rating;
  final List<Color> colors;

  String get image => 'assets/images/p${no.toString().padLeft(2, '0')}.png';
}

// ชื่อ ราคา และรีวิวเป็นข้อมูลตัวอย่าง แก้ได้ที่นี่
const cream = Color(0xFFDDDBD0), black = Color(0xFF222222), navy = Color(0xFF2C3350);
const olive = Color(0xFF7C8066), grey = Color(0xFF77797C), green = Color(0xFF1F5A41);

const products = <Product>[
  Product(1, 'เสื้อแจ็คเก็ต ฟลีซขนนุ่ม | Bicolor', 990, [cream, black, olive, navy], size: 'XS-4XL', rating: 4.9, reviews: 417),
  Product(2, 'เสื้อแจ็คเก็ต ฟลีซขนนุ่ม | Bicolor', 590, [Color(0xFF51495F)], oldPrice: 990, size: 'XS-4XL', rating: 4.9, reviews: 417),
  Product(3, 'เสื้อ Blouson ผ้าฟลีซ ขนนุ่ม', 790, [Color(0xFF6B1F27)], oldPrice: 1490, size: '3XL', rating: 4.9, reviews: 11),
  Product(4, 'เสื้อแจ็คเก็ต ผ้าเดนิม', 990, [navy, black], oldPrice: 1490, rating: 4.9, reviews: 86),
  Product(5, 'เสื้อแจ็คเก็ตบุนวม น้ำหนักเบา', 1990, [Color(0xFF6A4A4E), navy]),
  Product(6, 'เสื้อฮู้ดบุนวม น้ำหนักเบา', 1990, [Color(0xFF29473F), Color(0xFFB4553B)]),
  Product(7, 'เสื้อกั๊กบุนวม', 990, [Color(0xFFA9AC9C), Color(0xFF9A8A32)], oldPrice: 1290),
  Product(8, 'เสื้อฮู้ดบุนวมหนา', 2990, [Color(0xFF45423B), black]),
  Product(9, 'เสื้อพาร์กามีฮู้ด', 2490, [Color(0xFF9D9274), olive]),
  Product(10, 'เสื้อโค้ทบุนวม ทรงยาว', 2990, [black, navy], oldPrice: 3990),
  Product(11, 'เสื้อแจ็คเก็ตบุนวม ผ้าเงา', 1990, [black, grey]),
  Product(12, 'เสื้อ Blouson ทรงหลวม', 1490, [olive, navy]),
  Product(13, 'เสื้อแจ็คเก็ตกันลม', 990, [navy, cream], oldPrice: 1290),
  Product(14, 'เสื้อ Blouson ลายตาราง', 1490, [Color(0xFF24343A)]),
  Product(15, 'เสื้อแจ็คเก็ตกันลม มีปกตั้ง', 990, [green, cream]),
  Product(16, 'เสื้อ Blouson คอตั้ง', 1490, [navy, olive]),
  Product(17, 'เสื้อแจ็คเก็ตคอปก', 1290, [Color(0xFFA58C65), cream], oldPrice: 1990),
  Product(18, 'เสื้อแจ็คเก็ต ผ้าฟลีซ', 790, [grey, cream]),
  Product(19, 'เสื้อแจ็คเก็ต ผ้าฟลีซ', 590, [green, cream], oldPrice: 790),
  Product(20, 'เสื้อฮู้ดซิป กันแดด', 990, [Color(0xFF454B4C), grey]),
];
