class Cart {
  final List<String> _items = [];

  void addItem(String item) {
    _items.add(item);
  }

  void removeItem(String item) {
    _items.remove(item);
  }

  int getItemCount() {
    return _items.length;
  }

  List<String> getItems() {
    return List.unmodifiable(_items);
  }
}
