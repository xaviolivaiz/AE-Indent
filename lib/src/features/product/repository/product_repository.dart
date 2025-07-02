import 'package:ae_indent/src/data/network/base_api_service.dart';
import 'package:ae_indent/src/data/network/network_api_service.dart';
import 'package:ae_indent/src/models/api_models/add_load_product_response_model.dart';
import 'package:ae_indent/src/models/api_models/add_product_response.dart';
import 'package:ae_indent/src/models/api_models/add_stock_response_model.dart';
import 'package:ae_indent/src/models/api_models/category_data_model.dart';
import 'package:ae_indent/src/models/api_models/delete_load_product_response_model.dart';
import 'package:ae_indent/src/models/api_models/delete_product_response_model.dart';
import 'package:ae_indent/src/models/api_models/load_products_data_model.dart';
import 'package:ae_indent/src/models/api_models/products_data_model.dart';
import 'package:ae_indent/src/models/api_models/stocks_data_model.dart';
import 'package:ae_indent/src/models/api_models/update_product_response_model.dart';
import 'package:ae_indent/src/res/data_urls/api_urls.dart';

class ProductRepository{

  final BaseApiService _apiService = NetworkApiService();

  Future<ProductsDataModel> fetchProducts(String ownerId) async {

    try{

      dynamic response = await _apiService.getQueryApiResponse(ApiUrls.ownerProductEndPoint, <String, String>{'owner_id' : ownerId});
      return response = ProductsDataModel.fromJson(response);

    }catch (e){

      rethrow;

    }

  }

  Future<AddProductResponse> addProduct({required Map<String,dynamic> data}) async{

    try{

      dynamic response = await _apiService.getPostFormApiResponse(ApiUrls.productsEndPoint, data);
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

      dynamic response = await _apiService.getPostApiResponse(ApiUrls.loadProductsEndPoint, data);
      return response = AddLoadProductResponseModel.fromJson(response);

    }catch(e){

      rethrow;

    }

  }

  Future<LoadProductsDataModel> fetchLoadProductsByCategory(String category, String empId) async {

    try{

      dynamic response = await _apiService.getQueryApiResponse(ApiUrls.loadProductsByCategoryEndPoint, <String, String>{'category' : category, 'emp_id': empId});
      return response = LoadProductsDataModel.fromJson(response);

    }catch (e){

      rethrow;

    }

  }

  Future<LoadProductsDataModel> fetchLoadProducts(String empId) async {

    try{

      dynamic response = await _apiService.getQueryApiResponse(ApiUrls.loadProductsEndPoint, <String, String>{'emp_id': empId});
      return response = LoadProductsDataModel.fromJson(response);

    }catch (e){

      rethrow;

    }

  }

  Future<DeleteLoadProductResponseModel> deleteLoadProduct({required String id}) async{

    try{

      dynamic response = await _apiService.getDeleteApiResponse('${ApiUrls.loadProductsActionEndPoint}/$id/');
      return response = DeleteLoadProductResponseModel.fromJson(response);

    }catch(e){

      rethrow;

    }

  }

  Future<LoadProductsDataModel> fetchLoadBillingProducts(String date, String shift, String empId) async {

    try{

      dynamic response = await _apiService.getQueryApiResponse(ApiUrls.ownerLoadBillingProductsEndPoint, <String, String>{'date': date, 'shift' : shift, 'emp_id' : empId});
      return response = LoadProductsDataModel.fromJson(response);

    }catch (e){

      rethrow;

    }

  }

  Future<UpdateProductResponseModel> updateProduct(Map<String,dynamic> data) async {

    try{

      dynamic response = await _apiService.getPutFormApiResponse('${ApiUrls.productsActionEndPoint}/${data["id"]}/', data);
      return response = UpdateProductResponseModel.fromJson(response);

    }catch (e){

      rethrow;

    }

  }

  Future<StocksDataModel> fetchStocksBillingProducts(String ownerId) async {

    try{

      dynamic response = await _apiService.getQueryApiResponse(ApiUrls.stocksProductEndPoint, <String, String>{'owner_id' : ownerId});
      return response = StocksDataModel.fromJson(response);

    }catch (e){

      rethrow;

    }

  }

  Future<AddStockResponseModel> addStock({required Map<String,dynamic> data}) async{

    try{

      dynamic response = await _apiService.getPostApiResponse(ApiUrls.stocksEndPoint, data);
      return response = AddStockResponseModel.fromJson(response);

    }catch(e){

      rethrow;

    }

  }

  Future<StocksDataModel> employeeStocks(String email) async{

    try{

      dynamic response = await _apiService.getQueryApiResponse(ApiUrls.employeeStocksEndPoint, <String, String>{'email' : email});
      return response = StocksDataModel.fromJson(response);

    }catch(e){

      rethrow;

    }

  }

}