import 'package:flutter/material.dart';
import '../constants/dummy_data.dart';
import '../widgets/category_card.dart';
import '../widgets/product_card.dart';
import 'product_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    // Navigate to different screens based on the selected index
    //if (index == 0) {
    //Navigator.pushReplacement(
    //context,
    //MaterialPageRoute(builder: (context) => const HomeScreen()),
    //);
    //} else if (index == 1) {
    //Navigator.pushReplacement(
    //context,
    //MaterialPageRoute(builder: (context) => const CategoriesScreen()),
    //);
    //} else if (index == 2) {
    // Navigator.pushReplacement(
    // context,
    //MaterialPageRoute(builder: (context) => const FavoritesScreen()),
    //);
    //} else if (index == 3) {
    //Navigator.pushReplacement(
    //context,
    //MaterialPageRoute(builder: (context) => const ProfileScreen()),
    //);
    //}
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Farm2Door', style: TextStyle(color: Colors.white)),
        backgroundColor: Theme.of(context).primaryColor,
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Categories Section
          const Padding(
            padding: EdgeInsets.all(12.0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Categories',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          SizedBox(
            height: 100,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: const [
                CategoryCard(
                  name: 'Fruits',
                  icon: Icons.apple,
                  imageUrl:
                      'https://wallpaperaccess.com/full/1101708.jpg', // Replace with actual image URL
                ),
                CategoryCard(
                  name: 'Vegetables',
                  icon: Icons.grass,
                  imageUrl:
                      'https://th.bing.com/th/id/OIP.rNFffWknFhOfJ51autCg5QHaEK?r=0&o=7rm=3&rs=1&pid=ImgDetMain&o=7&rm=3', // Replace with actual image URL
                ),
                CategoryCard(
                  name: 'Dairy',
                  icon: Icons.icecream,
                  imageUrl:
                      'https://th.bing.com/th/id/OIP.D8FFxLNv1MyZ7FuV6g6x9wHaKX?r=0&o=7rm=3&rs=1&pid=ImgDetMain&o=7&rm=3', // Replace with actual image URL
                ),
                CategoryCard(
                  name: 'Bakery',
                  icon: Icons.bakery_dining,
                  imageUrl:
                      'https://th.bing.com/th/id/OIP.uiuv3rWux7jz68n9zOaA8gHaHa?r=0&o=7rm=3&rs=1&pid=ImgDetMain&o=7&rm=3', // Replace with actual image URL
                ),
              ],
            ),
          ),

          // Popular Items Section
          const Padding(
            padding: EdgeInsets.all(12.0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Popular Items',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
              ),
              itemCount: demoProducts.length,
              itemBuilder: (context, index) {
                return ProductCard(
                  product: demoProducts[index],
                  onTap:
                      () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (context) => ProductDetailsScreen(
                                product: demoProducts[index],
                              ),
                        ),
                      ),
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: 'Categories',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: const Color.fromARGB(255, 13, 13, 12),
        onTap: _onItemTapped,
      ),
    );
  }
}
