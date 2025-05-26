class PurchasedStocksDataModel {

  final int? id;
  final String? productId;
  final String? imageUrl;
  final String? productName;
  final String? productPrice;
  final String? details;
  final String? category;
  final int? quantity;
  final int? maxQuantity;
  final String? totalProductPrice;
  final String? empId;
  final DateTime updated;
  final DateTime created;

  PurchasedStocksDataModel({
    required this.id,
    required this.productId,
    required this.imageUrl,
    required this.productName,
    required this.productPrice,
    required this.details,
    required this.category,
    required this.quantity,
    required this.maxQuantity,
    required this.totalProductPrice,
    required this.empId,
    required this.updated,
    required this.created,
  });

  factory PurchasedStocksDataModel.fromJson(Map<String, dynamic> json) {

    return PurchasedStocksDataModel(
      id: json['id'],
      productId: json['product_id'],
      imageUrl: json['image_url'],
      productName: json['product_name'],
      productPrice: json['product_price'],
      details: json['product_details'],
      category: json['product_category'],
      quantity: json['quantity'],
      maxQuantity: json['max_quantity'],
      totalProductPrice: json['total_product_price'],
      empId: json['emp_id'],
      updated: DateTime.parse(json['updated']),
      created: DateTime.parse(json['created']),
    );

  }

  Map<String, dynamic> toJson() {

    return <String, dynamic>{
      'id': id,
      'product_id': productId,
      'image_url': imageUrl,
      'product_name': productName,
      'product_price': productPrice,
      'product_details': details,
      'product_category': category,
      'quantity': quantity,
      'max_quantity': maxQuantity,
      'total_product_price': totalProductPrice,
      'emp_id': empId,
      'updated': updated.toIso8601String(),
      'created': created.toIso8601String(),
    };

  }

}