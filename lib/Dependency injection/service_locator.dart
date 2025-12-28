import 'package:flutter_crypto_mvvm_application/service/api/fake_api.dart';
import 'package:flutter_crypto_mvvm_application/service/api/network_api.dart';
import 'package:flutter_crypto_mvvm_application/service/api/web_api_implementaion.dart';
import 'package:flutter_crypto_mvvm_application/view_model/coinlist_viewmodel.dart';
import 'package:get_it/get_it.dart';

void initServiceLocator(){
  GetIt.I.registerSingleton<NetworkApi>(WebApiImplementaion());
  GetIt.I.registerFactory<CoinlistViewmodel>(() => CoinlistViewmodel());
}