import 'side_option.dart';
import 'topping.dart';

class Item {
  int? itemId;
  int? productId;
  String? name;
  String? image;
  int? quantity;
  int? price;
  String? spicy;
  List<Topping>? toppings;
  List<SideOption>? sideOptions;

  Item({
    this.itemId,
    this.productId,
    this.name,
    this.image,
    this.quantity,
    this.price,
    this.spicy,
    this.toppings,
    this.sideOptions,
  });

  factory Item.fromJson(Map<String, dynamic> json) => Item(
    itemId: json['item_id'] as int?,
    productId: json['product_id'] as int?,
    name: json['name'] as String?,
    image: json['image'] as String?,
    quantity: json['quantity'] as int?,
    price: json['price'] as int?,
    spicy: json['spicy'] as String?,
    toppings:
        (json['toppings'] as List<dynamic>?)
            ?.map((e) => Topping.fromJson(e as Map<String, dynamic>))
            .toList(),
    sideOptions:
        (json['side_options'] as List<dynamic>?)
            ?.map((e) => SideOption.fromJson(e as Map<String, dynamic>))
            .toList(),
  );

  Map<String, dynamic> toJson() => {
    'item_id': itemId,
    'product_id': productId,
    'name': name,
    'image': image,
    'quantity': quantity,
    'price': price,
    'spicy': spicy,
    'toppings': toppings?.map((e) => e.toJson()).toList(),
    'side_options': sideOptions?.map((e) => e.toJson()).toList(),
  };
}
