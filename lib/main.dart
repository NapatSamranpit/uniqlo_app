import 'dart:math';

import 'package:material_ui/material_ui.dart';

import 'product.dart';

void main() => runApp(const MainApp());

const red = Color(0xFFE60000);

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.black, surface: Colors.white),
        ),
        home: const ProductPage(),
      );
}

class ProductPage extends StatefulWidget {
  const ProductPage({super.key});

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  String sort = 'แนะนำ';
  bool saleOnly = false;
  final liked = <int>{};

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final columns = width >= 900 ? 4 : 2;
    final side = max(width >= 900 ? 48.0 : 12.0, (width - 1764) / 2);
    final pad = EdgeInsets.symmetric(horizontal: side);

    final items = products.where((p) => !saleOnly || p.oldPrice != null).toList();
    if (sort != 'แนะนำ') {
      items.sort((a, b) => sort == 'ราคาต่ำ-สูง'
          ? a.price.compareTo(b.price)
          : b.price.compareTo(a.price));
    }

    return Scaffold(
      body: SafeArea(
        child: Column(children: [
          Padding(padding: pad, child: header(width)),
          Padding(padding: pad, child: toolbar(items.length)),
          const Divider(height: 1),
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.fromLTRB(side, 40, side, 40),
              itemCount: (items.length / columns).ceil(),
              itemBuilder: (context, row) => Padding(
                padding: const EdgeInsets.only(bottom: 32),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 2,
                  children: [
                    for (var i = row * columns; i < (row + 1) * columns; i++)
                      Expanded(
                        child: i < items.length
                            ? card(items[i])
                            : const SizedBox(),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ]),
      ),
    );
  }

  Widget header(double width) => SizedBox(
        height: 80,
        child: Row(children: [
          const Text('UINQLO',
              style: TextStyle(color: red, fontSize: 22, fontWeight: FontWeight.w900)),
          if (width >= 900) ...[
            const SizedBox(width: 48),
            for (final m in ['ผู้หญิง', 'ผู้ชาย', 'เด็ก', 'เด็กอ่อน'])
              Padding(
                padding: const EdgeInsets.only(right: 16),
                child: TextButton(
                  onPressed: () {},
                  child: Text(m, style: const TextStyle(fontSize: 18, color: Colors.black54)),
                ),
              ),
          ],
          const Spacer(),
          for (final icon in [
            Icons.search,
            Icons.favorite_border,
            Icons.person_outline,
            Icons.shopping_cart_outlined,
            Icons.menu,
          ])
            IconButton(
              onPressed: () {},
              icon: Icon(icon),
              visualDensity: VisualDensity.compact,
            ),
        ]),
      );

  Widget toolbar(int count) => SizedBox(
        height: 64,
        child: Row(children: [
          Expanded(child: Text('จำนวนสินค้าที่พบ: $count รายการ')),
          PopupMenuButton<String>(
            tooltip: 'เรียงตาม',
            onSelected: (v) => setState(() => sort = v),
            itemBuilder: (_) => [
              for (final v in ['แนะนำ', 'ราคาต่ำ-สูง', 'ราคาสูง-ต่ำ'])
                CheckedPopupMenuItem(value: v, checked: v == sort, child: Text(v)),
            ],
            child: const Row(children: [
              Icon(Icons.swap_vert),
              SizedBox(width: 6),
              Text('เรียงตาม'),
            ]),
          ),
          const SizedBox(width: 12),
          TextButton.icon(
            onPressed: () => setState(() => saleOnly = !saleOnly),
            icon: const Icon(Icons.tune),
            label: Text(saleOnly ? 'แสดงทั้งหมด' : 'เฉพาะลดราคา'),
          ),
        ]),
      );

  Widget card(Product p) {
    final sale = p.oldPrice != null;
    final isLiked = liked.contains(p.no);
    return Column(
      key: ValueKey(p.no),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ไฟล์รูปมี 2 ภาพคู่กัน จึงแสดงเฉพาะครึ่งซ้าย และขยายเล็กน้อยเพื่อตัดข้อความด้านล่างออก
        AspectRatio(
          aspectRatio: 0.75,
          child: ClipRect(
            child: Transform.scale(
              scale: 1.12,
              alignment: Alignment.topCenter,
              child: Image.asset(p.image,
                  width: double.infinity,
                  height: double.infinity,
                  fit: BoxFit.cover,
                  alignment: Alignment.centerLeft),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Row(children: [
          Expanded(
            child: Wrap(spacing: 8, runSpacing: 4, children: [
              for (final c in p.colors)
                CircleAvatar(
                    radius: 11,
                    backgroundColor: Colors.black26,
                    child: CircleAvatar(radius: 10, backgroundColor: c)),
            ]),
          ),
          IconButton(
            tooltip: 'รายการโปรด',
            onPressed: () => setState(
                () => isLiked ? liked.remove(p.no) : liked.add(p.no)),
            icon: Icon(isLiked ? Icons.favorite : Icons.favorite_border,
                color: isLiked ? red : Colors.black),
          ),
        ]),
        Text('ผู้ชาย, ${p.size}', style: const TextStyle(color: Colors.black54)),
        const SizedBox(height: 6),
        Text(p.name, style: const TextStyle(fontSize: 16)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 12,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text('${money(p.price)} บาท',
                style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: sale ? red : Colors.black)),
            if (sale)
              Text('${money(p.oldPrice!)} บาท',
                  style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      decoration: TextDecoration.lineThrough)),
          ],
        ),
        const SizedBox(height: 6),
        Text(sale ? 'ปรับราคาลง (สินค้ามีจำนวนจำกัด)' : 'ทำจากวัสดุรีไซเคิล',
            style: TextStyle(fontSize: 13, color: sale ? red : Colors.black54)),
        const SizedBox(height: 6),
        Text('★ ${p.rating} (${p.reviews})',
            style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }

  // 1490 -> 1,490.00
  String money(int v) =>
      '${v.toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+$)'), (_) => ',')}.00';
}
