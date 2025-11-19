class ProductModel {
  final int? id;
  final String? title;
  final String? description;
  final double? price;
  final String? imgUrl;
  final String? category;

  ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.imgUrl,
    required this.category,
  });

  // from json
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as int?,
      title: json['title'] as String?,
      description: json['description'] as String?,
      price: (json['price'] as num?)?.toDouble(),
      imgUrl: json['image'] as String?,
      category: json['category'] as String?,
    );
  }

  // to json
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'price': price,
      'image': imgUrl,
      'category': category,
    };
  }

  // copyWith
  ProductModel copyWith({
    int? id,
    String? title,
    String? description,
    double? price,
    String? imgUrl,
    String? category,
  }) {
    return ProductModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      price: price ?? this.price,
      imgUrl: imgUrl ?? this.imgUrl,
      category: category ?? this.category,
    );
  }
}
