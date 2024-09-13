import 'package:ae_indent/src/data/network/base_api_service.dart';
import 'package:ae_indent/src/data/network/network_api_service.dart';
import 'package:ae_indent/src/models/add_load_product_response_model.dart';
import 'package:ae_indent/src/models/add_product_response.dart';
import 'package:ae_indent/src/models/category_data_model.dart';
import 'package:ae_indent/src/models/delete_product_response_model.dart';
import 'package:ae_indent/src/models/products_data_model.dart';
import 'package:ae_indent/src/res/data_urls/api_urls.dart';

class ProductRepository{

  final BaseApiService _apiService = NetworkApiService();

  Future<ProductsDataModel> fetchProducts() async {

    try{

      dynamic response = await _apiService.getApiResponse(ApiUrls.productsEndPoint);
      return response = ProductsDataModel.fromJson(response);

    }catch (e){

      rethrow;

    }

  }

  Future<AddProductResponse> addProduct({required Map<String,dynamic> data}) async{

    try{

      dynamic response = await _apiService.getPostFormApiResponse(ApiUrls.outletsEndPoint, data);
      return response = AddProductResponse.fromJson(response);

    }catch(e){

      rethrow;

    }

  }

  Future<DeleteProductResponseModel> deleteProduct({required String id}) async{

    try{

      dynamic response = await _apiService.getDeleteApiResponse('${ApiUrls.productsActionEndPoint}/$id/');
      return response = DeleteProductResponseModel.fromJson(response);

    }catch(e){

      rethrow;

    }

  }

  Future<CategoryDataModel> fetchCategories() async {

    try{

      dynamic response = await _apiService.getApiResponse(ApiUrls.categoryEndPoint);
      return response = CategoryDataModel.fromJson(response);

    }catch (e){

      rethrow;

    }

  }

  Future<AddLoadProductResponseModel> addLoadProduct({required Map<String,dynamic> data}) async{

    try{

      dynamic response = await _apiService.getPostApiResponse(ApiUrls.outletProductsEndPoint, data);
      return response = AddLoadProductResponseModel.fromJson(response);

    }catch(e){

      rethrow;

    }

  }

}