class Item {
  final int number; 
  int qty;
  String item;
  int prize;

  Item({required this.number, this.qty = 1,required this.item,required this.prize});

  int get total => qty * 10;
}
