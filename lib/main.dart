import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:hamro_bazar/routes/routes.dart';

void main() {
  runApp(
    ProviderScope(
      child: MaterialApp.router(
        routerConfig: goRouter,
        debugShowCheckedModeBanner: false,
        //  home:HomePage(),
        theme: ThemeData(primaryColor: Color(0xff46306E)),
      ),
    ),
  );
}
