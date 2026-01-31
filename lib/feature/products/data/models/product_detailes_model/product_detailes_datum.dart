import 'package:json_annotation/json_annotation.dart';

import 'product_detailes_brand.dart';
import 'product_detailes_category.dart';
import 'product_detailes_stock.dart';
part 'product_detailes_datum.g.dart';

@JsonSerializable()
class ProductDetailesDatum {
  @JsonKey(name: 'id')
  int? id;
  @JsonKey(name: 'name')
  String? name;
  @JsonKey(name: 'added_by')
  String? addedBy;
  @JsonKey(name: 'category')
  ProductDetailesCategory? category;
  @JsonKey(name: 'brand')
  ProductDetailesBrand? brand;
  @JsonKey(name: 'photos')
  List<String>? photos;
  @JsonKey(name: 'thumbnail_image')
  String? thumbnailImage;
  @JsonKey(name: 'tags')
  List<String>? tags;
  @JsonKey(name: 'colors')
  List<dynamic>? colors;
  @JsonKey(name: 'todays_deal')
  int? todaysDeal;
  @JsonKey(name: 'featured')
  int? featured;
  @JsonKey(name: 'current_stock')
  int? currentStock;
  @JsonKey(name: 'unit')
  String? unit;
  @JsonKey(name: 'price')
  int? price;
  @JsonKey(name: 'discount')
  int? discount;
  @JsonKey(name: 'discount_type')
  String? discountType;
  @JsonKey(name: 'tax')
  int? tax;
  @JsonKey(name: 'tax_type')
  dynamic taxType;
  @JsonKey(name: 'shipping_type')
  String? shippingType;
  @JsonKey(name: 'shipping_cost')
  int? shippingCost;
  @JsonKey(name: 'number_of_sales')
  int? numberOfSales;
  @JsonKey(name: 'rating')
  int? rating;
  @JsonKey(name: 'description')
  String? description;
  @JsonKey(name: 'stocks')
  List<ProductDetailesStock>? stocks;

  ProductDetailesDatum({
    this.id,
    this.name,
    this.addedBy,
    this.category,
    this.brand,
    this.photos,
    this.thumbnailImage,
    this.tags,
    this.colors,
    this.todaysDeal,
    this.featured,
    this.currentStock,
    this.unit,
    this.price,
    this.discount,
    this.discountType,
    this.tax,
    this.taxType,
    this.shippingType,
    this.shippingCost,
    this.numberOfSales,
    this.rating,
    this.description,
    this.stocks,
  });

  factory ProductDetailesDatum.fromJson(Map<String, dynamic> json) =>
      _$ProductDetailesDatumFromJson(json);

  Map<String, dynamic> toJson() => _$ProductDetailesDatumToJson(this);

  ProductDetailesDatum copyWith({
    int? id,
    String? name,
    String? addedBy,
    ProductDetailesCategory? category,
    ProductDetailesBrand? brand,
    List<String>? photos,
    String? thumbnailImage,
    List<String>? tags,
    List<dynamic>? colors,
    int? todaysDeal,
    int? featured,
    int? currentStock,
    String? unit,
    int? price,
    int? discount,
    String? discountType,
    int? tax,
    dynamic taxType,
    String? shippingType,
    int? shippingCost,
    int? numberOfSales,
    int? rating,
    String? description,
    List<ProductDetailesStock>? stocks,
  }) {
    return ProductDetailesDatum(
      id: id ?? this.id,
      name: name ?? this.name,
      addedBy: addedBy ?? this.addedBy,
      category: category ?? this.category,
      brand: brand ?? this.brand,
      photos: photos ?? this.photos,
      thumbnailImage: thumbnailImage ?? this.thumbnailImage,
      tags: tags ?? this.tags,
      colors: colors ?? this.colors,
      todaysDeal: todaysDeal ?? this.todaysDeal,
      featured: featured ?? this.featured,
      currentStock: currentStock ?? this.currentStock,
      unit: unit ?? this.unit,
      price: price ?? this.price,
      discount: discount ?? this.discount,
      discountType: discountType ?? this.discountType,
      tax: tax ?? this.tax,
      taxType: taxType ?? this.taxType,
      shippingType: shippingType ?? this.shippingType,
      shippingCost: shippingCost ?? this.shippingCost,
      numberOfSales: numberOfSales ?? this.numberOfSales,
      rating: rating ?? this.rating,
      description: description ?? this.description,
      stocks: stocks ?? this.stocks,
    );
  }
}
