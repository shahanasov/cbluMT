import 'package:get/get.dart';
import 'package:mtcblu/model/model.dart';

class ItemController extends GetxController {
  var numbers = <int>[].obs;
  var items = <Item>[].obs;

  var tempNumber = 0.obs; // current number selected
  var tempQty = 1.obs; // current quantity in temp

  final Map<int, String> fruitNames = {
    1: "Apple",
    2: "Banana",
    3: "Orange",
    4: "Mango",
    5: "Grapes",
    6: "Pineapple",
    7: "Strawberry",
    8: "Watermelon",
    9: "Papaya",
  };

  final Map<int, int> fruitPrices = {
    1: 10,
    2: 15,
    3: 20,
    4: 25,
    5: 30,
    6: 35,
    7: 40,
    8: 45,
    9: 50,
  };

  void selectNumber(int number) {
    if (tempNumber.value != number) {
      tempNumber.value = number;
      tempQty.value = 1;
    } else {
      tempQty.value++; // if same number clicked again, increase quantity
    }
  }

  void increaseTempQty() {
    if (tempNumber.value != 0) tempQty.value++;
  }

  void decreaseTempQty() {
    if (tempNumber.value != 0 && tempQty.value > 1) tempQty.value--;
  }

  void clearTemp() {
    tempNumber.value = 0;
    tempQty.value = 1;
  }

  void confirmTemp() {
    if (tempNumber.value == 0) return;

    final existingItem =
        items.firstWhereOrNull((e) => e.number == tempNumber.value);

    if (existingItem != null) {
      existingItem.qty += tempQty.value;
      items.refresh();
    } else {
      items.add(Item(
        number: tempNumber.value,
        item: fruitNames[tempNumber.value] ?? "Unknown",
        prize: fruitPrices[tempNumber.value] ?? 10,
        qty: tempQty.value,
      ));
    }

    clearTemp();
  }

  int get grandTotal => items.fold(0, (sum, item) => sum + item.total);
}
