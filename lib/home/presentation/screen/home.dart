import 'package:carousel_slider/carousel_slider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:second_project/home/presentation/screen/widget/category_view.dart';
import 'package:second_project/home/presentation/screen/widget/home_row.dart';
import 'package:second_project/shopping/presentation/cubit/cart_cubit.dart';
import 'package:second_project/shopping/domain/entities/cart_item.dart';
import '../../../../core/navigation_cubit.dart';
import '../../../../core/routes/routs.dart';
import '../../../../core/theme/app_text_style.dart';
import '../../../../extension/theme_ext.dart';
import '../cubit/home_cubit.dart';
import '../cubit/home_state.dart';

class Home extends StatefulWidget {
  const Home({super.key, this.sectionId});
  final num? sectionId;

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  void initState() {
    super.initState();
    final cubit = context.read<HomeCubit>();
    cubit.getHomeSlider();
    cubit.getCategory();
    cubit.getHomeCategory();
     cubit.getCompanyId();

  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<HomeCubit, HomeState>(
      // listenWhen: (previous, current) =>
      //     (current.categoryStatus == HomeStatus.error && previous.categoryStatus != HomeStatus.error) ||
      //     (current.sectionsStatus == HomeStatus.error && previous.sectionsStatus != HomeStatus.error),
      listener: (context, state) {
        if (state.errorMessage != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.errorMessage!)),
          );

        }
        if(state.companyData!=null){

          context.read<NavigationCubit>().companyModel=state.companyData;

        }
      },
      child: SafeArea(
        child: Scaffold(
          body: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: context.customColors.appbarColor,
                  borderRadius: const BorderRadius.only(
                    bottomRight: Radius.circular(20),
                    bottomLeft: Radius.circular(20),
                  ),
                ),
                height: 80,
                width: double.infinity,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        InkWell(
                          onTap: () {
                            Navigator.pushNamed(context, Routes.notifications);
                          },
                          child: const Icon(
                            Icons.notifications_active,
                            color: Colors.white,
                            size: 30,
                          ),
                        ),
                        const SizedBox(width: 15),
                        BlocBuilder<CartCubit, List<CartItem>>(
                          builder: (context, cartItems) {
                            int totalItems = cartItems.fold(0, (sum, item) => sum + item.quantity);
                            return InkWell(
                              onTap: () {
                                context.read<NavigationCubit>().changeIndex(3);
                              },
                              child: Badge(
                                label: Text(totalItems.toString()),
                                isLabelVisible: totalItems > 0,
                                backgroundColor: Colors.red,
                                child: const Icon(
                                  Icons.shopping_cart,
                                  color: Colors.white,
                                  size: 30,
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                    Text(
                      "appbar".tr(),
                      style: AppTextStyle.appBarTitle.copyWith(color: Colors.white),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: TextFormField(
                          decoration: InputDecoration(
                            hintText: "search".tr(),
                            hintStyle: AppTextStyle.bodySmall,
                            suffixIcon: Icon(Icons.search,
                                color: Theme.of(context).colorScheme.surface),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      _buildSlider(),
                      _buildTeachersSection(),
                      _buildCategoryRows(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSlider() {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (previous, current) =>
          previous.sliderList != current.sliderList || previous.sliderStatus != current.sliderStatus,
      builder: (context, state) {
        if (state.sliderStatus == HomeStatus.loading && state.sliderList == null) {
          return const SizedBox(
            height: 150,
            child: Center(child: CircularProgressIndicator()),
          );
        }
        if (state.sliderList == null || state.sliderList!.isEmpty) return const SizedBox.shrink();

        return CarouselSlider(
          options: CarouselOptions(
            height: 150.0,
            autoPlay: true,
            enlargeCenterPage: true,
            viewportFraction: 0.9,
          ),
          items: state.sliderList!.map((slider) {
            return Container(
              width: MediaQuery.of(context).size.width,
              margin: const EdgeInsets.symmetric(horizontal: 5.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.network(
                  slider.imagePath ?? "",
                  fit: BoxFit.fill,
                  errorBuilder: (_, _, _) => const Icon(Icons.broken_image, size: 50),
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }

  Widget _buildTeachersSection() {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (previous, current) =>
          previous.categoryList != current.categoryList || previous.categoryStatus != current.categoryStatus,
      builder: (context, state) {
        if (state.categoryStatus == HomeStatus.loading && state.categoryList == null) {
          return const SizedBox(
            height: 160,
            child: Center(child: CircularProgressIndicator()),
          );
        }
        if (state.categoryList == null || state.categoryList!.isEmpty) return const SizedBox.shrink();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(

              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text(
                "teachers".tr(),
                textAlign: TextAlign.start,
                style: AppTextStyle.heading.copyWith(
                  color: Theme.of(context).colorScheme.onPrimary,
                ),
              ),
            ),
            SizedBox(
              height: 160,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: state.categoryList!.length,
                itemBuilder: (context, index) {
                  return CategoryView(
                    data: state.categoryList![index],
                    onTap: () => Navigator.pushNamed(
                      context,
                      Routes.bookCollections,
                      arguments: state.categoryList![index].id,
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildCategoryRows() {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (previous, current) =>
          previous.sectionsList != current.sectionsList || previous.sectionsStatus != current.sectionsStatus,
      builder: (context, state) {
        if (state.sectionsStatus == HomeStatus.loading && state.sectionsList == null) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state.sectionsList == null || state.sectionsList!.isEmpty) return const SizedBox.shrink();

        return ListView.builder(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: state.sectionsList!.length,
          itemBuilder: (context, index) => HomeRow(data: state.sectionsList![index]),
        );
      },
    );
  }
}
