class CartService {
  CartService._privateConstructor();
  static final CartService _instance = CartService._privateConstructor();
  factory CartService() => _instance;

  final List<Map<String, dynamic>> _cart = [];

  void addToCart(Map<String, dynamic> item) => _cart.add(item);
  void removeFromCart(int index) => _cart.removeAt(index);
  List<Map<String, dynamic>> get items => _cart;
}
