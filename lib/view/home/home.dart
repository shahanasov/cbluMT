import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mtcblu/view/search/search.dart';
import 'package:mtcblu/viewmodel/controller.dart';

class HomePage extends StatelessWidget {
  final ItemController controller = Get.put(ItemController());

  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> buttons = [
      "1",
      "2",
      "3",
      "C",
      "4",
      "5",
      "6",
      "-",
      "7",
      "8",
      "9",
      "*",
      "0",
      "+",
      "=",
      "/",
    ];

    return Scaffold(
      appBar: AppBar(title: Text("Items"),centerTitle: true,),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(25.0),
            child: Column(
              children: [
                // Table Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: const [
                    Text("Item"),
                    Text("Qty"),
                    Text("Unit"),
                    Text("Total"),
                  ],
                ),
                Divider(),

                // Item List
                Obx(
                  () => ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: controller.items.length,
                    itemBuilder: (context, index) {
                      final item = controller.items[index];
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Text(item.item),
                          Text("${item.qty}"),
                          Text("${item.prize}"),
                          Text("${item.total}"),
                        ],
                      );
                    },
                  ),
                ),
                Divider(),

                // Grand Total
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    const Text(
                      "Grand Total",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Obx(
                      () => Text(
                        "${controller.grandTotal}",
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Draggable Bottom Sheet
          DraggableScrollableSheet(
            initialChildSize: 0.25,
            minChildSize: 0.25,
            maxChildSize: 0.7,
            builder: (context, scrollController) {
              return Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                  boxShadow: [BoxShadow(blurRadius: 5, color: Colors.black26)],
                ),
                child: Column(
                  children: [
                    // Drag Handle
                    Container(
                      margin: EdgeInsets.symmetric(vertical: 8),
                      height: 5,
                      width: 50,
                      decoration: BoxDecoration(
                        color: Colors.grey[400],
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),

                      SizedBox(height: 10,),
                    // Temp Number Display + Add Button
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Row(
                        children: [
                          Expanded(
                            child: Obx(() {
                              final number = controller.tempNumber.value;
                              final qty = controller.tempQty.value;
                              return Container(
                                padding: EdgeInsets.all(12),
                                alignment: Alignment.centerRight,
                                decoration: BoxDecoration(
                                  color: Colors.grey[200],
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  number == 0
                                      ? ""
                                      : "${controller.fruitNames[number]} x$qty",
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              );
                            }),
                          ),
                          SizedBox(width: 8),
                          FloatingActionButton(
                            mini: true,
                            onPressed: () => Get.to(() => SearchPage()),
                            child: Icon(Icons.add),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 20),

                    // Calculator Grid
                    Expanded(
                      child: GridView.builder(
                        controller: scrollController,
                        padding: EdgeInsets.symmetric(horizontal: 12),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 4,
                          crossAxisSpacing: 25,
                          mainAxisSpacing: 20,
                        ),
                        itemCount: buttons.length,
                        itemBuilder: (context, index) {
                          final btn = buttons[index];
                          return GestureDetector(
                            onTap: () {
                              if (btn == "C") {
                                controller.clearTemp();
                              } else if (btn == "+") {
                                controller.increaseTempQty();
                              } else if (btn == "-") {
                                controller.decreaseTempQty();
                              } else if (btn == "=") {
                                controller.confirmTemp();
                              } else if (int.tryParse(btn) != null) {
                                controller.selectNumber(int.parse(btn));
                              }
                            },
                            child: Container(
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color:
                                    (btn == "C" ||
                                        btn == "+" ||
                                        btn == "-" ||
                                        btn == "=" ||
                                        btn == "*" ||
                                        btn == "/")
                                    ? Colors.orange
                                    : Colors.blueAccent,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                btn,
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
