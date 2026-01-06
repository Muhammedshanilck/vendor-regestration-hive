import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';

import 'splash_screen.dart';
import 'models/vendor_model.dart';
import 'models/vendor_model_adapter.dart';
import 'providers/product_provider.dart';
import 'providers/cart_provider.dart';

Future<
  void
>
main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(
    VendorModelAdapter(),
  );
  await Hive.openBox<
    VendorModel
  >(
    'vendorBox',
  );

  runApp(
    const MyApp(),
  );
}

class MyApp
    extends
        StatefulWidget {
  const MyApp({
    super.key,
  });

  @override
  State<
    MyApp
  >
  createState() => _MyAppState();
}

class _MyAppState
    extends
        State<
          MyApp
        > {
  @override
  Widget build(
    BuildContext context,
  ) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create:
              (
                _,
              ) => ProductProvider(),
        ),
        ChangeNotifierProvider(
          create:
              (
                _,
              ) => CartProvider(),
        ),
      ],
      child: MaterialApp(
        title: ' Vendor App',
        theme: ThemeData(
          primaryColor: const Color.fromARGB(
            255,
            241,
            245,
            247,
          ),
          useMaterial3: true,
        ),
        home: const SplashScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
