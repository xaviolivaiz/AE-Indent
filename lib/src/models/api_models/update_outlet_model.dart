class UpdateOutletModel {

  int? id;
  String? name;
  String? location;
  String? number;
  String? storeId;
  String? ownerId;

  UpdateOutletModel(
      {this.id,
        this.name,
        this.location,
        this.number,
        this.storeId,
        this.ownerId
      });

  UpdateOutletModel.fromJson(Map<String, dynamic> json) {

    id = json['id'];
    name = json['name'];
    location = json['location'];
    number = json['number'];
    storeId = json['storeId'];
    ownerId = json['owner_id'];

  }

  Map<String, dynamic> toJson() {

    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['location'] = location;
    data['number'] = number;
    data['storeId'] = storeId;
    data['owner_id'] = ownerId;
    return data;

  }

}