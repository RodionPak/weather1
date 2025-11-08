import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../app/routing/routing_path.dart';

class InitPage extends StatefulWidget {
  const InitPage({super.key});

  @override
  State<InitPage> createState() => _InitPageState();
}

class _InitPageState extends State<InitPage> {
  @override
  void initState() {
    // TODO: implement initState
    Future.delayed(Duration(milliseconds: 500),(){ context.go(RoutePath.homePage);});

    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
