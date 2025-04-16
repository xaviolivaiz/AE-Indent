class CreateOutletModel {

  String? name;
  String? location;
  String? number;
  String? storeId;
  String? ownerId;

  CreateOutletModel({this.name, this.location, this.number, this.storeId, this.ownerId});

  CreateOutletModel.fromJson(Map<String, dynamic> json) {

    name = json['name'];
    location = json['location'];
    number = json['number'];
    storeId = json['storeId'];
    ownerId = json['owner_id'];

  }

  Map<String, dynamic> toJson() {

    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['location'] = location;
    data['number'] = number;
    data['storeId'] = storeId;
    data['owner_id'] = ownerId;
    return data;

  }

}