class ProductModel {
  final String id;
  final String productCategory;
  final String productName;
  final int productAmount;
  final double productPrice;
  final double productCost;
  final double productLucro;

  ProductModel({
    required this.id,
    required this.productCategory,
    required this.productName,
    required this.productAmount,
    required this.productPrice,
    required this.productCost,
    required this.productLucro,
  });
  //send to the DB
  Map<String, dynamic> toMap() {
    return {
      'productCategory': productCategory,
      'productName': productName,
      'productAmount': productAmount,
      'productPrice': productPrice,
      'productCost': productCost,
      'productLucro': productLucro,
    };
  }

  //BRING FROM DB
  factory ProductModel.fromMap(Map<String, dynamic> data, String documentID) {
    return ProductModel(
      id: documentID,
      productName: data['productName'] ?? '',
      productCategory: data['productCategory'] ?? '',
      productAmount: data['productAmount'] ?? 0,
      productPrice: (data['productPrice'] ?? 0).toDouble(),
      productCost: (data['productCost'] ?? 0).toDouble(),
      productLucro: (data['productLucro'] ?? 0).toDouble(),
    );
  }
}
