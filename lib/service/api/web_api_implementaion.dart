import 'package:dio/dio.dart';
import 'package:flutter_crypto_mvvm_application/model/crypto.dart';
import 'package:flutter_crypto_mvvm_application/service/api/network_api.dart';

class WebApiImplementaion implements NetworkApi {
  @override
  Future<List<Crypto>> fetchCryptoList() async {
    var response = await Dio().get(
      'https://rest.coincap.io/v3/assets?apiKey=0a841b19a1fe6c7205c18958c9b57396280e1a3fe15f693466cfa78600e11a16',
    );
    List<Crypto> cryptoList = response.data['data']
        .map<Crypto>((json) => Crypto.fromJson(json))
        .toList();

    return cryptoList;
  }
}
