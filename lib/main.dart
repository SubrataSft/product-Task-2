import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'favorite_page.dart';
import 'home_screen.dart';
import 'model.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => FruitProvider()),
        ChangeNotifierProvider(create: (_) => TabProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}





class FruitProvider extends ChangeNotifier {
  final List<Fruit> _fruits = [
    Fruit(title: "Honey lime", imagePath: "assets/images/Best-Ever.png", price: "\$200", category: 'Hottest'),
    Fruit(title: "Fruit combo", imagePath: "assets/images/breakfast-quinoa.png", price: "\$250", category: 'Popular'),
    Fruit(title: "Berry World", imagePath: "assets/images/Glowing-Berry.png", price: "\$300", category: 'New Combo'),
  ];

  List<Fruit> get fruits => _fruits;

  List<Fruit> get favoriteFruits => _fruits.where((f) => f.isFavorite).toList();

  void toggleFavorite(Fruit fruit) {
    fruit.isFavorite = !fruit.isFavorite;
    notifyListeners();
  }

  void removeFromFavorite(Fruit fruit) {
    fruit.isFavorite = false;
    notifyListeners();
  }
}

class TabProvider extends ChangeNotifier {
  int _selectedIndex = 0;

  final List<String> tabLabels = ["Hottest", "Popular", "New Combo", "Top"];

  int get selectedIndex => _selectedIndex;
  String get selectedTab => tabLabels[_selectedIndex];

  void setTab(int index) {
    _selectedIndex = index;
    notifyListeners();
  }
  void setTabByCategory(String category) {
    int index = tabLabels.indexOf(category);
    if (index != -1) {
      _selectedIndex = index;
      notifyListeners();
    }
  }
}


