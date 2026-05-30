import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:second_project/extension/theme_ext.dart';
import 'package:second_project/home/domain/entities/item_entity.dart';
import '../../../shopping/presentation/cubit/cart_cubit.dart';
import '../../../shopping/domain/entities/cart_item.dart';
import '../cubit/item_cubit.dart';
import '../cubit/item_state.dart';

class BuyBook extends StatelessWidget {
  final ItemEntity item;
  const BuyBook({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final colors = context.customColors;
    return Scaffold(
      body: BlocBuilder<ItemCubit, ItemState>(
        builder: (context, state) {
          return Column(
            children: [
              Container(
                padding: const EdgeInsets.only(top: 40, bottom: 20, left: 15, right: 15),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E88E5),
                  borderRadius: const BorderRadius.only(
                    bottomRight: Radius.circular(35),
                    bottomLeft: Radius.circular(35),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 28),
                      onPressed: () => Navigator.pop(context),
                    ),
                    Expanded(
                      child: Center(
                        child: Text(
                          item.arabicName ?? "details".tr(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.share, color: Colors.white, size: 28),
                      onPressed: () {},
                    ),
                  ],
                ),
              ),

              Expanded(
                child: state.status == ItemStatus.loading
                    ? const Center(child: CircularProgressIndicator())
                    : SingleChildScrollView(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Center(
                              child: Container(
                                margin: const EdgeInsets.symmetric(vertical: 20),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Image.network(
                                    state.bookDetails?.images?.first.imagePath ?? item.imagePath ?? "",
                                    height: 220,
                                    width: 220,
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, __, ___) => const Icon(Icons.image, size: 100),
                                  ),
                                ),
                              ),
                            ),

                            Text(
                              item.arabicName ?? "",
                              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                            ),
                            const SizedBox(height: 10),

                            Row(
                              children: List.generate(5, (index) => Icon(
                                Icons.star,
                                color: index == 0 ? Colors.deepOrange : Colors.grey[400],
                                size: 22,
                              )),
                            ),
                            const SizedBox(height: 15),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  "Price : ${item.price} EGP.    ",
                                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                                ),
                                Text(
                                  "Available",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.green[600],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 40),

                            // Description
                            Text(
                              state.bookDetails?.arabicDescription ?? item.arabicDescription ?? "no_description".tr(),
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey[700],
                                height: 1.6,
                              ),
                            ),
                            const SizedBox(height: 15),
                            BlocBuilder<CartCubit, List<CartItem>>(
                              builder: (context, cartItems) {
                                final isInCart = cartItems.any((e) => e.item.id == item.id);
                                if (!isInCart) return const SizedBox.shrink();
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 15.0),
                                  child: Text(
                                    "Item Added to Cart",
                                    style: TextStyle(color: Colors.red[400], fontWeight: FontWeight.bold),
                                  ),
                                );
                              },
                            ),

                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                              decoration: BoxDecoration(
                                color: Colors.grey[200],
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "Customers Evaluations",
                                    style: TextStyle(color: Colors.grey[600], fontSize: 16),
                                  ),
                                  Icon(Icons.add, color: Colors.grey[600]),
                                ],
                              ),
                            ),

                            const SizedBox(height: 40),

                            Center(
                              child: BlocBuilder<CartCubit, List<CartItem>>(
                                builder: (context, cartItems) {
                                  final cartItem = cartItems.cast<CartItem?>().firstWhere(
                                    (e) => e?.item.id == item.id,
                                    orElse: () => null,
                                  );
                                  
                                  if (cartItem == null) {
                                    return ElevatedButton(
                                      onPressed: () => context.read<CartCubit>().addToCart(item),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: const Color(0xFF1E88E5),
                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                        padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 12),
                                      ),
                                      child: Text("add_to_cart".tr(), style: const TextStyle(color: Colors.white, fontSize: 16)),
                                    );
                                  }

                                  return Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFF5F5F5),
                                      borderRadius: BorderRadius.circular(40),
                                      border: Border.all(color: Colors.grey[300]!),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        _buildRoundBtn(
                                          icon: Icons.remove,
                                          onTap: () => context.read<CartCubit>().decrementQuantity(item.id!),
                                        ),
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 25),
                                          child: Text(
                                            "${cartItem.quantity}",
                                            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                                          ),
                                        ),
                                        _buildRoundBtn(
                                          icon: Icons.add,
                                          onTap: () => context.read<CartCubit>().incrementQuantity(item.id!),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildRoundBtn({required IconData icon, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.blue[300]!, width: 2),
        ),
        child: Icon(icon, color: Colors.blue[300], size: 24),
      ),
    );
  }
}
