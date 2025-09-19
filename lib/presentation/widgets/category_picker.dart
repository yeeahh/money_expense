import 'package:flutter/material.dart';

class CategoryItem {
  final String name;
  final IconData icon;
  final Color color;

  const CategoryItem(this.name, this.icon, this.color);
}

const kCategories = <CategoryItem>[
  CategoryItem('Makanan', Icons.lunch_dining, Color(0xFFF6C453)),
  CategoryItem('Internet', Icons.wifi, Color(0xFF69C1FF)),
  CategoryItem('Edukasi', Icons.menu_book_rounded, Color(0xFFFFA45B)),
  CategoryItem('Hadiah', Icons.card_giftcard, Color(0xFFFF6B6B)),
  CategoryItem('Transport', Icons.directions_car, Color(0xFF9B6BFF)),
  CategoryItem('Belanja', Icons.shopping_cart, Color(0xFF28C76F)),
  CategoryItem('Alat Rumah', Icons.home_filled, Color(0xFFB388FF)),
  CategoryItem('Olahraga', Icons.sports_soccer, Color(0xFF29B6F6)),
  CategoryItem('Hiburan', Icons.movie_rounded, Color(0xFF4FC3F7)),
];

Future<CategoryItem?> showCategoryPicker(
  BuildContext context, {
  CategoryItem? selected,
}) {
  return showModalBottomSheet<CategoryItem>(
    context: context,
    isScrollControlled: false,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) {
      return SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 42,
                height: 5,
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: Colors.black12,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Pilih Kategori',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              GridView.builder(
                padding: const EdgeInsets.only(top: 8, bottom: 8),
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: kCategories.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4, // 4 kolom biar rapih
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 8,
                  childAspectRatio: .8,
                ),
                itemBuilder: (ctx, i) {
                  final item = kCategories[i];
                  final isSelected = selected?.name == item.name;
                  return InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () => Navigator.pop(context, item),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            color: item.color.withOpacity(.15),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color:
                                  isSelected ? item.color : Colors.transparent,
                              width: 2,
                            ),
                          ),
                          child: Icon(item.icon, color: item.color),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          item.name,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      );
    },
  );
}
