import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:news_app/core/widgets/text_view_widget.dart';

abstract class BaseStatefulWidget extends StatefulWidget {
  const BaseStatefulWidget({super.key});

  @override
  BaseStatefulWidgetState createState();
}

abstract class BaseStatefulWidgetState<T extends BaseStatefulWidget>
    extends State<T> {
  final _popKey = Key('popKey-${DateTime.now().toIso8601String()}');
  late StreamSubscription<List<ConnectivityResult>> _subscription;

  bool _isOffline = false;

  @override
  void initState() {
    _initConnectivity();
    _subscription = Connectivity().onConnectivityChanged.listen(
      (e) => _updateConnectionStatus(e.first),
    );

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      key: _popKey,
      canPop: true,
      onPopInvokedWithResult: (didPop, result) => onBackPressed,
      child: _isOffline
          ? const Center(child: TextViewWidget(text: 'No Internet Connection'))
          : buildBody(context),
    );
  }

  Widget buildBody(BuildContext context);

  Future<void> _initConnectivity() async {
    List<ConnectivityResult> results;
    try {
      results = await Connectivity().checkConnectivity();
    } catch (e) {
      results = [ConnectivityResult.none];
    }
    if (!mounted) {
      return Future.value();
    }
    return _updateConnectionStatus(results.first);
  }

  void _updateConnectionStatus(ConnectivityResult result) {
    setState(() {
      _isOffline = result == ConnectivityResult.none;
    });
  }

  void onBackPressed(bool didPop) {}
}
