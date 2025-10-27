import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'main.dart';
import 'model.dart';

Widget buildComboCard(BuildContext context, Fruit fruit) {

  final fruitProvider = Provider.of<FruitProvider>(context, listen: false);
  final tabProvider = Provider.of<TabProvider>(context, listen: false);

  return Container(
    width: 150,
    decoration: BoxDecoration(
      color: Colors.grey.shade200,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4, offset: const Offset(2, 2)),
      ],
    ),
    child: Stack(
      children: [
        Positioned(
          top: 30,
          left: 0,
          right: 0,
          child: Center(
            child: Image.asset(
              fruit.imagePath,
              width: 90,
              height: 90,
              fit: BoxFit.contain,
            ),
          ),
        ),

        Positioned(
          top: 10,
          right: 10,
          child: GestureDetector(
            onTap: () {
              fruitProvider.toggleFavorite(fruit);
              tabProvider.setTabByCategory(fruit.category);
            },
            child: Icon(
              fruit.isFavorite ? Icons.favorite : Icons.favorite_border,
              color: fruit.isFavorite ? Colors.red : Colors.grey,
              size: 24,
            ),
          ),
        ),
        Positioned(
          bottom: 15,
          left: 15,
          right: 15,
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        fruit.title,
                        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                      ),

                    ],
                  ),
                ],
              ),
              Row(
                children: [
                  Text(fruit.price,style: TextStyle(fontSize: 15,fontWeight:FontWeight.w600 ),),
                  Spacer(),
                  GestureDetector(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("${fruit.title} added to cart!")),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: const BoxDecoration(
                        color: Colors.amber,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.add, color: Colors.white, size: 20),
                    ),
                  ),],
              )
            ],
          ),
        ),
      ],
    ),
  );
}