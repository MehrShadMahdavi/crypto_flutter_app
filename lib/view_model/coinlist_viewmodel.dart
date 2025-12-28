import 'package:flutter/material.dart';
import 'package:flutter_crypto_mvvm_application/model/crypto.dart';
import 'package:flutter_crypto_mvvm_application/service/api/fake_api.dart';
import 'package:flutter_crypto_mvvm_application/service/api/network_api.dart';
import 'package:flutter_crypto_mvvm_application/service/api/web_api_implementaion.dart';
import 'package:get_it/get_it.dart';

class CoinlistViewmodel extends ChangeNotifier {
  final NetworkApi _webApi = GetIt.I.get<NetworkApi>();

  List<Crypto> cryptoList = [];

  void loadData() async {
    cryptoList = await _webApi.fetchCryptoList();
    notifyListeners();
  }
}
