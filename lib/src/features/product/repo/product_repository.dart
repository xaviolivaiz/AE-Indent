import 'dart:io';

import 'package:ae_indent/src/models/outlet_product_data_model.dart';
import 'package:ae_indent/src/models/product_data_model.dart';
import 'package:ae_indent/src/res/data_urls/api_collections.dart';
import 'package:ae_indent/src/res/data_urls/api_storage_paths.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';

class ProductRepository{

  static Future<List<ProductDataModel>> fetchProducts() async {

    try{

      final QuerySnapshot<Map<String,dynamic>> response = await FirebaseFirestore.instance.collection(ApiCollections.productCollection).get().timeout(
          const Duration(seconds: 10)
      );

      return response.docs.map((QueryDocumentSnapshot<Map<String, dynamic>> item) => ProductDataModel.fromJson(item.data())).toList();

    }catch (e){

      return <ProductDataModel>[];

    }

  }

  static Future<bool> addProducts({required String id, required Map<String,dynamic> data}) async{

    try {

      final XFile? image = await ImagePicker().pickImage(source: ImageSource.gallery, imageQuality: 70, maxHeight: 512, maxWidth: 512);

      if(image != null){

        final Reference ref = FirebaseStorage.instance.ref(ApiStoragePaths.productImagesPath).child(image.name);
        await ref.putFile(File(image.path));
        final String imageUrl = await ref.getDownloadURL();
        final Map<String,dynamic> insertData = ProductDataModel(
          id: id,
          name: data['name'],
          imageUrl: imageUrl,
          quantity: data['quantity'],
          price: data['price']
        ).toJson();
        await FirebaseFirestore.instance.collection(ApiCollections.productCollection).doc(id).set(insertData).timeout(const Duration(seconds: 15));
        return true;

      }else{

        return false;

      }

    } catch (e) {

      return false;

    }

  }

  static Future<bool> updateProducts({required String id, required dynamic data}) async{

    try {

      await FirebaseFirestore.instance.collection(ApiCollections.productCollection).doc(id).update(data).timeout(const Duration(seconds: 15));
      return true;

    } catch (e) {

      return false;

    }

  }

  static Future<bool> deleteProduct({required String id}) async{

    try {

      await FirebaseFirestore.instance.collection(ApiCollections.productCollection).doc(id).delete().timeout(const Duration(seconds: 15));
      return true;

    } catch (e) {

      return false;

    }

  }

  static Future<List<OutletProductsDataModel>> fetchSearchedOutletProducts({required String storeName}) async{

    try{

      final QuerySnapshot<Map<String,dynamic>> response = await FirebaseFirestore.instance.collection(ApiCollections.outletProductsCollection).where('shop_name', isEqualTo: storeName).get().timeout(
          const Duration(seconds: 10)
      );

      return response.docs.map((QueryDocumentSnapshot<Map<String, dynamic>> item) => OutletProductsDataModel.fromJson(item.data())).toList();

    }catch (e){

      return <OutletProductsDataModel>[];

    }

  }

}