import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/items/cubit/item_cubit.dart';
import 'package:flutter_application_1/features/items/cubit/states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ItemsScreen extends StatelessWidget {
  const ItemsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: BlocBuilder<ItemsCubit, ItemsStates>(
          builder: (context, state) {
            return ListView.builder(
              itemCount: state.items.length,
              itemBuilder: (context, index) {
                final Item item = state.items[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(item.text, style: const TextStyle(fontSize: 20)),
                      IconButton(
                        onPressed: () {
                          context.read<ItemsCubit>().toggleItem(index);
                        },
                        icon: Icon(
                          item.isSelected
                              ? Icons.circle
                              : Icons.circle_outlined,
                          color: item.isSelected ? Colors.black : Colors.grey,
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
