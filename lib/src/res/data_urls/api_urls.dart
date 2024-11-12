class ApiUrls{

  static const String _baseUrl = 'http://52.66.235.79/api';
  // static const String _baseUrl = 'http://10.0.2.2:8000/api';
  static const String imageUrl = 'http://52.66.235.79';
  // static const String imageUrl = 'http://10.0.2.2:8000';
  static const String outletsEndPoint = '$_baseUrl/outlets/';
  static const String outletsActionEndPoint = '$_baseUrl/outlet';
  static const String productsEndPoint = '$_baseUrl/products/';
  static const String productsActionEndPoint = '$_baseUrl/product';
  static const String authEndPoint = '$_baseUrl/auth/';
  static const String verifyEmailEndPoint = '$_baseUrl/verify-email';
  static const String categoryEndPoint = '$_baseUrl/categories/';
  static const String loadProductsEndPoint = '$_baseUrl/load/products/';
  static const String remainingProductsEndPoint = '$_baseUrl/products/remaining';
  static const String sendEmailOtpEndPoint = '$_baseUrl/auth/otp';
  static const String registerEndPoint = '$_baseUrl/auth/';
  static const String loadProductsByCategoryEndPoint = '$_baseUrl/load/products/category';
  static const String loadProductsActionEndPoint = '$_baseUrl/load/product';
  static const String saleProductsEndPoint = '$_baseUrl/sales/products/';
  static const String salesFilterEndPoint = '$_baseUrl/sales/filter';
  static const String salesOutletsDetailEndPoint = '$_baseUrl/sales/outlets/detail';
  static const String salesOutletProductDetailEndPoint = '$_baseUrl/sales/outlets/detail/date';

}