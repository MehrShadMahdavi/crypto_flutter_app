import 'package:flutter/material.dart';
import 'package:flutter_crypto_mvvm_application/view_model/coinlist_viewmodel.dart';
import 'package:get_it/get_it.dart';
import 'package:provider/provider.dart';

class CoinlistScreen extends StatefulWidget {
  const CoinlistScreen({super.key});

  @override
  State<CoinlistScreen> createState() => _CoinlistScreenState();
}

class _CoinlistScreenState extends State<CoinlistScreen> {
  final _viewModel = GetIt.I.get<CoinlistViewmodel>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _viewModel.loadData();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => _viewModel,
      child: Consumer<CoinlistViewmodel>(
        builder: (context, viewmodel, child) {
          return getUI(viewmodel);
        },
      ),
    );
  }

  Widget getUI(CoinlistViewmodel viewmodel) {
    return Scaffold(
      backgroundColor: Colors.amber,
      body: ListView.builder(
        itemCount: viewmodel.cryptoList.length,
        itemBuilder: (context, index) {
          return Text(viewmodel.cryptoList[index].name ?? "No Data");
        },
      ),
    );
  }
}
