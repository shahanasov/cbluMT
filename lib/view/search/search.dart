import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mtcblu/viewmodel/controller.dart';

class SearchPage extends StatelessWidget {
  SearchPage({super.key});

  final ItemController controller = Get.find<ItemController>();
  final TextEditingController searchCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final RxString query = "".obs;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Search Items"),
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              controller: searchCtrl,
              onChanged: (val) => query.value = val,
              decoration: InputDecoration(
                hintText: "Search item...",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),

          // Results List
          Expanded(
            child: Obx(() {
              final results = controller.fruitNames.entries
                  .where((e) =>
                      e.value.toLowerCase().contains(query.value.toLowerCase()))
                  .toList();

              if (results.isEmpty) {
                return const Center(child: Text("No items found"));
              }

              return ListView.builder(
                itemCount: results.length,
                itemBuilder: (context, index) {
                  final item = results[index];
                  return ListTile(
                    title: Text(item.value),
                    onTap: () {
                      // when user taps, set the selected number
                      controller.selectNumber(item.key);
                      Get.back(); 
                    },
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
