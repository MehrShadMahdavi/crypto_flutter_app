import 'package:flutter_crypto_mvvm_application/model/crypto.dart';

abstract class NetworkApi {
  Future<List<Crypto>> fetchCryptoList();
}
