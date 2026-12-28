import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:second_project/core/routes/routs.dart';
import 'package:second_project/favorites/presentation/cubit/favorite_cubit.dart';
import 'package:second_project/favorites/presentation/cubit/favorite_state.dart';
import 'package:second_project/menu/presentation/cubit/menu_cubit.dart';
import 'package:second_project/menu/presentation/cubit/menu_state.dart';
import '../../../domain/entities/item_entity.dart';

class BookCard extends StatelessWidget {
  final ItemEntity item;
  const BookCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.pushNamed(
          context,
          Routes.bookDetails,
          arguments: item,
        );
      },
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
                    child: Image.network(
                      item.imagePath ?? "",
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        color: Colors.grey[200],
                        child: const Icon(Icons.book, size: 50, color: Colors.grey),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.arabicName ?? "",
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                      ),
                      const SizedBox(height: 5),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "${item.price} ${"currency".tr()}",
                            style: TextStyle(
                              color: Theme.of(context).primaryColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Icon(Icons.shopping_cart_outlined, size: 20, color: Colors.blue),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            
            // علامة القلب تظهر فقط إذا كان المستخدم مسجلاً
            BlocBuilder<MenuCubit, MenuState>(
              builder: (context, menuState) {
                bool isLoggedIn = false;
                if (menuState is MenuLoaded && menuState.userData != null) {
                  isLoggedIn = true;
                }

                if (!isLoggedIn) return const SizedBox.shrink();

                return Positioned(
                  top: 10,
                  right: 10,
                  child: BlocBuilder<FavoriteCubit, FavoriteState>(
                    builder: (context, favState) {
                      final bool isFav = context.read<FavoriteCubit>().isBookFavorite(item.id ?? 0);
                      
                      return GestureDetector(
                        onTap: () {
                          context.read<FavoriteCubit>().toggleFavorite(item);
                        },
                        child: CircleAvatar(
                          backgroundColor: Colors.white.withOpacity(0.8),
                          radius: 18,
                          child: Icon(
                            isFav ? Icons.favorite : Icons.favorite_border,
                            color: isFav ? Colors.red : Colors.grey,
                            size: 20,
                          ),
                        ),
                      );
                    },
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
