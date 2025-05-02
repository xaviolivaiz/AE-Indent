class PurchasedProductsDataModel {

  final int? id;
  final String? productId;
  final int? shift;
  final String? imageUrl;
  final String? productName;
  final String? productPrice;
  final String? details;
  final String? category;
  final int? quantity;
  final int? maxQuantity;
  final String? date;
  final String? totalProductPrice;
  final String? empId;
  final DateTime updated;
  final DateTime created;

  PurchasedProductsDataModel({
    required this.id,
    required this.productId,
    required this.shift,
    required this.imageUrl,
    required this.productName,
    required this.productPrice,
    required this.details,
    required this.category,
    required this.quantity,
    required this.maxQuantity,
    required this.date,
    required this.totalProductPrice,
    required this.empId,
    required this.updated,
    required this.created,
  });

  factory PurchasedProductsDataModel.fromJson(Map<String, dynamic> json) {

    return PurchasedProductsDataModel(
      id: json['id'],
      productId: json['product_id'],
      shift: json['shift'],
      imageUrl: json['image_url'],
      productName: json['product_name'],
      productPrice: json['product_price'],
      details: json['product_details'],
      category: json['product_category'],
      quantity: json['quantity'],
      maxQuantity: json['max_quantity'],
      date: json['date'],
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
      'shift': shift,
      'image_url': imageUrl,
      'product_name': productName,
      'product_price': productPrice,
      'product_details': details,
      'product_category': category,
      'quantity': quantity,
      'max_quantity': maxQuantity,
      'date': date,
      'total_product_price': totalProductPrice,
      'emp_id': empId,
      'updated': updated.toIso8601String(),
      'created': created.toIso8601String(),
    };

  }

}