import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final List<Map<String, String>> products = [
    {
      'name': 'Nike Air Max',
      'price': '\$120',
      'image':
          'https://images.unsplash.com/photo-1542291026-7eec264c27ff'
    },
    {
      'name': 'Adidas Runner',
      'price': '\$95',
      'image':
          'https://images.unsplash.com/photo-1600185365483-26d7a4cc7519'
    },
    {
      'name': 'Puma Sport',
      'price': '\$110',
      'image':
          'https://images.unsplash.com/photo-1608231387042-66d1773070a5'
    },
    {
      'name': 'Converse High',
      'price': '\$80',
      'image':
          'https://images.unsplash.com/photo-1525966222134-fcfa99b8ae77'
    },
  ];

  final List<String> categories = [
    'All',
    'Running',
    'Sneakers',
    'Sport',
    'Casual'
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text("Products"),
        ),
        body: Column(
          children: [

            // CATEGORY LIST
            SizedBox(
              height: 60,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  return Container(
                    margin: EdgeInsets.all(10),
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
                      child: Text(
                        categories[index],
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  );
                },
              ),
            ),

            // PRODUCT LIST
            Expanded(
              child: ListView.builder(
                itemCount: products.length,
                itemBuilder: (context, index) {
                  return Card(
                    margin: EdgeInsets.all(10),
                    elevation: 5,
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Row(
                        children: [

                          // IMAGE
                          Image.network(
                            products[index]['image']!,
                            width: 100,
                            height: 100,
                            fit: BoxFit.cover,
                          ),

                          SizedBox(width: 15),

                          // TEXT
                          Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Text(
                                products[index]['name']!,
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              SizedBox(height: 10),

                              Text(
                                products[index]['price']!,
                                style: TextStyle(
                                  color: Colors.green,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}