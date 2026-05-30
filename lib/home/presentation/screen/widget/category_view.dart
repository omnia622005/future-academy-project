
import 'package:flutter/material.dart';


import '../../../../../core/theme/app_text_style.dart';
import '../../../domain/entities/category_entity.dart';


class CategoryView extends StatelessWidget {
  const CategoryView({super.key, required this.data, this.onTap});
  final CategoryEntity data;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap ?? () {
        try {
          // context.read<SectionsCubit>().selectTeacher(data);
        } catch (e) {
          // context.read<ItemCubit>().selectTeacher(data);
        }
      },
      child: Column(
        children: [
          Container(
            height: 100,
            margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(width: 3, color: Theme.of(context).colorScheme.shadow),
            ),
            child: Image.network(
              data.imagePath ?? "",
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => const Icon(Icons.person, size: 40),
            ),
          ),
          SizedBox(
            width: 100,
            child: Text(
              data.arabicName ?? "",
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: AppTextStyle.caption.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
