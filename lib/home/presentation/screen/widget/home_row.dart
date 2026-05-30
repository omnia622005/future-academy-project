
import 'package:flutter/material.dart';

import '../../../../../core/theme/app_text_style.dart';
import '../../../domain/entities/section_entity.dart';
import 'subhome_items.dart';

class HomeRow extends StatelessWidget {
  const HomeRow({super.key, required this.data});
      final SectionEntity data;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text(
            data.arabicName ?? "",
            style: AppTextStyle.heading.copyWith(
              color: Theme.of(context).colorScheme.onPrimary,
            ),
          ),
        ),
        SizedBox(
          height: 250,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: data.items?.length ?? 0,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            itemBuilder: (context, index) {
              return SizedBox(
                width: 160,
                child: SubHomeItems(result: data.items![index]),
              );
            },
          ),
        ),
      ],
    );
  }
}
