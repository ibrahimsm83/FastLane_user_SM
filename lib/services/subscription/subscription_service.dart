import 'dart:async';
import 'package:flutter/material.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

class SubscriptionService {
  static final SubscriptionService _instance = SubscriptionService._internal();
  factory SubscriptionService() => _instance;

  SubscriptionService._internal();

  final InAppPurchase _iap = InAppPurchase.instance;

  StreamSubscription<List<PurchaseDetails>>? _subscription;

  List<ProductDetails> products = [];

  bool isPremium = false;

  final Set<String> _productIds = {
    "premium_monthly", // CHANGE
    "premium_yearly", // CHANGE
  };

  Future<void> init() async {
    final bool available = await _iap.isAvailable();
    print("ibrahim---1-$available");
    if (!available) return;
    print("ibrahim---2-$available");
    await _loadProducts();
    print("ibrahim---3-$available");
    _subscription = _iap.purchaseStream.listen(_handlePurchaseUpdates);
  }

  Future<void> dispose() async {
    await _subscription?.cancel();
  }

  Future<void> _loadProducts() async {
    final response = await _iap.queryProductDetails(_productIds);
    print("ibrahim---response -$response");
    print("ibrahim---productDetails -${response.productDetails}");

    products = response.productDetails;
    print("ibrahim---response -$products");
  }

  void buy(ProductDetails product) {
    final purchaseParam = PurchaseParam(productDetails: product);
    _iap.buyNonConsumable(purchaseParam: purchaseParam);
  }

  Future<void> restorePurchases() async {
    await _iap.restorePurchases();
  }

  void _handlePurchaseUpdates(List<PurchaseDetails> purchases) {
    for (var purchase in purchases) {
      if (purchase.status == PurchaseStatus.purchased ||
          purchase.status == PurchaseStatus.restored) {
        isPremium = true;
      }

      if (purchase.pendingCompletePurchase) {
        _iap.completePurchase(purchase);
      }
    }
  }
}
