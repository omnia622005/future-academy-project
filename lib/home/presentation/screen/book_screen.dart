import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/item_cubit.dart';
import '../cubit/item_state.dart';
import 'widget/book_card.dart';

class BookScreen extends StatelessWidget {
  const BookScreen({super.key, this.sectionId});
  final num? sectionId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("books".tr()),
        centerTitle: true,
      ),
      body: BlocBuilder<ItemCubit, ItemState>(
        builder: (context, state) {
          if (state.status == ItemStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          } 
          
          if (state.status == ItemStatus.error) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 60, color: Colors.red),
                  const SizedBox(height: 10),
                  Text(state.errorMessage ?? "error".tr()),
                  ElevatedButton(
                    onPressed: () => context.read<ItemCubit>().getBooksBySection(sectionId ?? 0),
                    child: Text("retry".tr()),
                  )
                ],
              ),
            );
          }

          if (state.status == ItemStatus.success) {
            final books = state.bookList ?? [];
            if (books.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.library_books_outlined, size: 80, color: Colors.grey[400]),
                    const SizedBox(height: 10),
                    Text("books_currentlyً".tr()), 
                  ],
                ),
              );
            }

            return GridView.builder(
              padding: const EdgeInsets.all(15),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.72,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
              ),
              itemCount: books.length,
              itemBuilder: (context, index) {
                return BookCard(item: books[index]);
              },
            );
          }
          
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
