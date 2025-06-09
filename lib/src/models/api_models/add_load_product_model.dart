class AddLoadProductModel {

  int? id;
  int? shift;
  String? imageUrl;
  String? productName;
  String? productPrice;
  String? productDetails;
  String? productCategory;
  String? date;
  String? quantity;
  String? maximumQuantity;
  String? empId;
  String? assigned;

  AddLoadProductModel(
      {this.id,
        this.shift,
        this.imageUrl,
        this.productName,
        this.productPrice,
        this.productDetails,
        this.productCategory,
        this.date,
        this.quantity,
        this.maximumQuantity,
        this.empId,
        this.assigned
      }
  );

  AddLoadProductModel.fromJson(Map<String, dynamic> json) {

    id = json['product_id'];
    shift = json['shift'];
    imageUrl = json['image_url'];
    productName = json['product_name'];
    productPrice = json['product_price'];
    productDetails = json['product_details'];
    productCategory = json['product_category'];
    date = json['date'];
    quantity = json['quantity'];
    empId = json['emp_id'];
    maximumQuantity = json['max_quantity'];
    assigned = json['assigned'];

  }

  Map<String, dynamic> toJson() {

    final Map<String, dynamic> data = <String, dynamic>{};
    data['product_id'] = id;
    data['shift'] = shift;
    data['image_url'] = imageUrl;
    data['product_name'] = productName;
    data['product_price'] = productPrice;
    data['product_details'] = productDetails;
    data['product_category'] = productCategory;
    data['date'] = date;
    data['quantity'] = quantity;
    data['max_quantity'] = maximumQuantity;
    data['emp_id'] = empId;
    data['assigned'] = assigned;
    return data;

  }

}