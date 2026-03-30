import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/cart_provider.dart';
import 'services/food_box_service.dart';
import 'services/order_service.dart';
import 'pages/home_page.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
        Provider(create: (_) => FoodBoxService()),
        Provider(create: (_) => OrderService()),
      ],
      child: const YindiiApp(),
    ),
  );
}

class YindiiApp extends StatelessWidget {
  const YindiiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Yindii',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF3CB371),
        ),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}
