import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:untitled5/widgets.dart';

import 'favorite_page.dart';
import 'main.dart';
import 'model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedTabIndex = 0;

  final List<String> tabLabels = ["Hottest", "Popular", "New Combo", "Top"];

  final Map<String, List<Fruit>> tabFruits = {
    "Hottest": [
      Fruit(title: "Honey lime", imagePath: "assets/images/Best-Ever.png", price: "\$200", category: 'Hottest'),
      Fruit(title: "Fruit combo", imagePath: "assets/images/breakfast-quinoa.png", price: "\$250", category: 'Popular'),
      Fruit(title: "Berry World", imagePath: "assets/images/Glowing-Berry.png", price: "\$300", category: 'New Combo'),
    ],
    "Popular": [
      Fruit(title: "Honey lime", imagePath: "assets/images/Best-Ever.png", price: "\$200", category: 'Hottest'),
      Fruit(title: "Fruit combo", imagePath: "assets/images/breakfast-quinoa.png", price: "\$250", category: 'Popular'),
      Fruit(title: "Berry World", imagePath: "assets/images/Glowing-Berry.png", price: "\$300", category: 'New Combo'),
    ],
    "New Combo": [
      Fruit(title: "Honey lime", imagePath: "assets/images/Best-Ever.png", price: "\$200", category: 'Hottest'),
      Fruit(title: "Fruit combo", imagePath: "assets/images/breakfast-quinoa.png", price: "\$250", category: 'Popular'),
      Fruit(title: "Berry World", imagePath: "assets/images/Glowing-Berry.png", price: "\$300", category: 'New Combo'),
    ],
    "Top": [
      Fruit(title: "Honey lime", imagePath: "assets/images/Best-Ever.png", price: "\$200", category: 'Hottest'),
      Fruit(title: "Fruit combo", imagePath: "assets/images/breakfast-quinoa.png", price: "\$250", category: 'Popular'),
      Fruit(title: "Berry World", imagePath: "assets/images/Glowing-Berry.png", price: "\$300", category: 'New Combo'),
    ],
  };

  @override
  Widget build(BuildContext context) {
    final fruitProvider = Provider.of<FruitProvider>(context);
    final tabProvider = Provider.of<TabProvider>(context);

    final tabFruits = {
      "Hottest": fruitProvider.fruits,
      "Popular": fruitProvider.fruits,
      "New Combo": fruitProvider.fruits,
      "Top": fruitProvider.fruits,
    };

    final selectedFruits = tabFruits[tabProvider.selectedTab]!;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Icon(Icons.menu, size: 30, color: Colors.black),
                  const Spacer(),
                  IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const FavoritePage()),
                      );
                    },
                    icon: Stack(
                      alignment: Alignment.topRight,
                      children: [
                        const Icon(Icons.favorite, color: Colors.amber, size: 30),
                        if (fruitProvider.favoriteFruits.isNotEmpty)
                          Positioned(
                            right: 0,
                            top: 0,
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: const BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                              ),
                              child: Text(
                                fruitProvider.favoriteFruits.length.toString(),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const Icon(Icons.shop, size: 30, color: Colors.amber),
                ],
              ),

              const SizedBox(height: 10),

              const Text(
                "Hello Tony, What fruit salad combo\ndo you want today?",
                style: TextStyle(fontSize: 18),
              ),

              const SizedBox(height: 15),


              Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.grey[200],
                        prefixIcon: const Icon(Icons.search, color: Colors.blue),
                        hintText: "Search for fruit salad combos",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    height: 50,
                    width: 50,
                    decoration: BoxDecoration(
                      color: Colors.amber,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.tune, color: Colors.white),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              const Text(
                "Recommended Combo",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              SizedBox(
                height: 200,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: fruitProvider.fruits.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 15),
                  itemBuilder: (context, index) {
                    final fruit = fruitProvider.fruits[index];
                    return buildComboCard(context, fruit);
                  },
                ),
              ),

              const SizedBox(height: 15),


              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(tabProvider.tabLabels.length, (index) {
                    final isSelected = tabProvider.selectedIndex == index;
                    return InkWell(
                      onTap: () => tabProvider.setTab(index),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
                        child: Column(
                          children: [
                            Text(
                              tabProvider.tabLabels[index],
                              style: TextStyle(
                                fontSize: isSelected ? 16 : 14,
                                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                color: isSelected ? Colors.black : Colors.grey,
                              ),
                            ),
                            if (isSelected)
                              Container(
                                margin: const EdgeInsets.only(top: 4),
                                height: 3,
                                width: 20,
                                color: Colors.orange,
                              ),
                          ],
                        ),
                      ),
                    );
                  }),
                ),
              ),


              const SizedBox(height: 10),

              Expanded(
                child: GridView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: selectedFruits.length,
                  padding: const EdgeInsets.only(top: 5),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 1,
                    mainAxisExtent: 200,
                    mainAxisSpacing: 15,
                  ),
                  itemBuilder: (context, index) {
                    final fruit = selectedFruits[index];
                    return buildComboCard(context, fruit,);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

}