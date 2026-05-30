import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../../../core/routes/routs.dart';
import '../../../../../constant/endpoints.dart';
import '../../../domain/entities/item_entity.dart';
import '../../../domain/entities/section_entity.dart';

class SubHomeItems extends StatelessWidget {
  const SubHomeItems({super.key, this.result});
  final SectionItemEntity? result;

  @override
  Widget build(BuildContext context) {
    String base = Endpoint.baseUrl.replaceAll("/api", "");
    String path = result?.imagePath ?? "";

    String imageUrl = "";
    if (path.startsWith("http")) {
      imageUrl = path;
    } else {
      if (path.isNotEmpty && !path.startsWith("/")) {
        path = "/$path";
      }
      imageUrl = base + path;
    }

    return InkWell(
      onTap: () {
        final itemEntity = ItemEntity(
          id: result?.id,
          arabicName: result?.arabicName,
          englishName: result?.englishName,
          price: result?.branchSalesPrice?.toDouble(),
          imagePath: imageUrl,
          arabicDescription: result?.arabicDescription,
          englishDescription: result?.englishDescription,
        );
        Navigator.pushNamed(context, Routes.bookDetails, arguments: itemEntity);
      },
      child: Card(
        margin: const EdgeInsets.all(8),
        color: Colors.white54,
        shape: RoundedRectangleBorder(
          side: const BorderSide(color: Colors.white54),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(9.0),
          child: Column(
            children: [
              path.isEmpty
                  ? const Icon(Icons.image_not_supported, color: Colors.grey, size: 50)
                  : Image.network(
                      imageUrl,
                      height: 100,
                      width: 100,
                      fit: BoxFit.cover,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return const Center(child: CircularProgressIndicator(strokeWidth: 2));
                      },
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(Icons.broken_image, color: Colors.red, size: 40);
                      },
                    ),
              const SizedBox(height: 8),
              Text(
                result?.arabicName ?? "",
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                    color: Colors.black,
                    fontSize: 14,
                    fontWeight: FontWeight.bold),
              ),
              Text(
                "${result?.branchSalesPrice} EGP",
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.black, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
