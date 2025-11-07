import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

//typedef Food = ({String title, double price, String emoji});
class Food {
  final String title;
  final double price;
  final String emoji;
  final String id;
  final int quantity;

  const Food({
    required this.title,
    required this.price,
    required this.emoji,
    this.quantity = 0,
    required this.id,
  });
  Food copyWith({
    String? title,
    double? price,
    String? emoji,
    String? id,
    int? quantity,
  }) {
    return Food(
      title: title ?? this.title,
      price: price ?? this.price,
      emoji: emoji ?? this.emoji,
      id: id ?? this.id,
      quantity: quantity ?? this.quantity,
    );
  }
}

class FoodUI extends StatefulWidget {
  final String title;
  const FoodUI({super.key, required this.title});

  @override
  State<FoodUI> createState() => _FoodUIState();
}

class _FoodUIState extends State<FoodUI> {
  final uuid = Uuid();
  bool available = false;
  final List<Map<String, String>> foods = [
    {"title": "Golden Spicy Chicken", "price": "\$5.00", "emoji": "🍗"},
    {"title": "Cheese Burger Nagi", "price": "\$4.50", "emoji": "🍔"},
    {"title": "Fried Chicken Dumpling", "price": "\$10.50", "emoji": "🥟"},
    {"title": "Mexican Veggie Bowl", "price": "\$15.50", "emoji": "🥗"},
  ];

  late List<Food> foodsRecord = [
    Food(id: uuid.v4(), title: "Icecream", price: 50.0, emoji: "🍗"),
    Food(
      id: uuid.v4(),
      title: "Golden Spicy Chicken",
      price: 60.0,
      emoji: "🍗",
    ),
    Food(id: uuid.v4(), title: "Cheese Burger Nagi", price: 10.0, emoji: "🍔"),
    Food(id: uuid.v4(), title: "Mexican Veggie Bowl", price: 55.0, emoji: "🥗"),
    Food(
      id: uuid.v4(),
      title: "Fried Chicken Dumpling",
      price: 80.0,
      emoji: "🥟",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    print(available);
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 242, 236, 236),
      body: Center(
        child: Container(
          width: 500,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(40),
            boxShadow: [
              BoxShadow(
                color: Colors.black,
                blurRadius: 20,
                offset: Offset(0, 10),
              ),
            ],
          ),
          margin: EdgeInsets.symmetric(vertical: 16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,

            children: [
              Switch(
                value: available,
                onChanged: (value) {
                  setState(() {
                    available = value;
                  });
                  //available = value;
                },
              ),
              Container(
                margin: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color.fromARGB(255, 53, 52, 52), Colors.black],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomLeft,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Free Delivery For\nSpaghetti",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "Up to 3 times per day",
                      style: TextStyle(
                        color: Color.fromARGB(179, 24, 23, 23),
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: const Color.fromRGBO(203, 255, 1, 1.0),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: const Text("Order Now"),
                    ),
                  ],
                ),
              ),

              if (available)
                // Category Row
                categoryRow(),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      "Recommended for you",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      "See More",
                      style: TextStyle(
                        fontSize: 14,
                        color: Color.fromARGB(255, 21, 21, 21),
                      ),
                    ),
                  ],
                ),
              ),

              // Food Cards Section
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  // crossAxisAlignment: WrapCrossAlignment.center,
                  // alignment: WrapAlignment.start,
                  spacing: 15,
                  // runSpacing: 15,
                  children: foodsRecord.map((food) {
                    return SizedBox(
                      // width: 140,
                      // height: 180,
                      child: foodCard(food),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          foodsRecord.add(
            Food(title: "Icecream", price: 45.0, emoji: '🍦', id: uuid.v4()),
          );
          setState(() {});
        },
        child: Icon(Icons.add),
      ),
    );
  }

  //Category Row Method
  Widget categoryRow() {
    List<Map<String, String>> categories = [
      {"emoji": "🍔", "name": "Burger"},
      {"emoji": "🍗", "name": "Chicken"},
      {"emoji": "🍟", "name": "Fries"},
      {"emoji": "🥤", "name": "Drink"},
      //{"emoji": "🍦", "name": "Icecream"},
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: categories
            .map(
              (e) => Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 245, 245, 245),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Text(e["emoji"]!, style: const TextStyle(fontSize: 32)),
                    const SizedBox(height: 4),
                    Text(e["name"]!, style: const TextStyle(fontSize: 14)),
                  ],
                ),
              ),
            )
            .toList(),
      ),
    );
  }

  //Food Card Method
  Widget foodCard(Food food) {
    //print(food.id);

    return IntrinsicWidth(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(color: Colors.black12, blurRadius: 5, spreadRadius: 1),
          ],
        ),
        child: Column(
          //crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Align(
              //mainAxisAlignment: MainAxisAlignment.start,
              alignment: Alignment.topLeft,
              child: InkWell(
                onTap: () {
                  setState(() {
                    foodsRecord.removeWhere((item) => item.id == food.id);
                  });
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.close, size: 14, color: Colors.white),
                ),
              ),
            ),
            SizedBox(height: 5),
            Container(
              margin: const EdgeInsets.only(bottom: 8),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(food.emoji, style: const TextStyle(fontSize: 36)),
              ),
            ),
            Text(
              food.title,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              // spacing: 20,
              children: [
                Text(
                  "\$${food.price}",
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                InkWell(
                  onTap: () {
                    //food.quantity++;
                    //food = food.copyWith(quantity: food.quantity + 1);
                    final index = foodsRecord.indexWhere(
                      (element) => element.id == food.id,
                    );
                    foodsRecord[index] = food.copyWith(
                      quantity: food.quantity + 1,
                    );
                    //print(index);
                    //print(foodsRecord);

                    setState(() {
                      // foodsRecord = [...foodsRecord];
                    });
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                    ),
                    padding: EdgeInsets.all(6),
                    child: Text(
                      "+${food.quantity}",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
