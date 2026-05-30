import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/routes/routs.dart';
import '../../../extension/theme_ext.dart';
import '../cubit/section_state.dart';
import '../cubit/sections_cubit.dart';

class Views extends StatefulWidget {
  const Views({super.key});

  @override
  State<Views> createState() => _ViewsState();
}

class _ViewsState extends State<Views> {
  @override
  void initState() {
    super.initState();
    context.read<CategoryCubit>().getCategory();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.only(top: 50, bottom: 20, left: 16, right: 16),
            decoration: BoxDecoration(
              color: context.customColors.appbarColor,
              borderRadius: const BorderRadius.vertical(bottom: Radius.circular(20)),
            ),
            width: double.infinity,
            child: Text(
              "sections".tr(),
              style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),

          Expanded(
            child: BlocBuilder<CategoryCubit, CategoryState>(
              builder: (context, state) {
                if (state.status == CategoryStatus.loading) {
                  return const Center(child: CircularProgressIndicator());
                }

                final categories = state.categoryList ?? [];
                final selected = state.selectedCategory;

                return Column(
                  children: [
                    const SizedBox(height: 15),
                    SizedBox(
                      height: 120,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: categories.length,
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        itemBuilder: (context, index) {
                          final item = categories[index];
                          final isSelected = selected?.id == item.id;

                          return GestureDetector(
                            onTap: () => context.read<CategoryCubit>().selectCategory(item),
                            child: Column(
                              children: [
                                Container(
                                  margin: const EdgeInsets.symmetric(horizontal: 8),
                                  padding: const EdgeInsets.all(2),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: isSelected ? context.customColors.appbarColor : Colors.transparent,
                                      width: 2,
                                    ),
                                  ),
                                  child: CircleAvatar(
                                    radius: 35,
                                    backgroundImage: NetworkImage(item.imagePath ?? ""),
                                    backgroundColor: Colors.grey[200],
                                  ),
                                ),
                                const SizedBox(height: 5),
                                SizedBox(
                                  width: 85,
                                  child: Text(
                                    item.arabicName ?? "",
                                    textAlign: TextAlign.center,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),

                    const Divider(thickness: 1, height: 20),


                    Expanded(
                      child: selected == null
                          ? Center(child: Text("choose_teacher".tr()))
                          : SingleChildScrollView(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(20),
                                    child: Image.network(
                                      selected.imagePath ?? "",
                                      height: 250,
                                      width: double.infinity,
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                  Text(
                                    selected.arabicName ?? "",
                                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                                  ),
                                  const SizedBox(height: 30),
                                  ElevatedButton(
                                    onPressed: () {
                                      Navigator.pushNamed(
                                        context,
                                        Routes.bookCollections,
                                        arguments: selected.id,
                                      );
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: context.customColors.appbarColor,
                                      minimumSize: const Size(double.infinity, 55),
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                                    ),
                                    child: Text(
                                      "view_courses".tr(),
                                      style: const TextStyle(color: Colors.white, fontSize: 18),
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
          ),
        ],
      ),
    );
  }
}
