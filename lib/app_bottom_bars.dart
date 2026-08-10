import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';
import 'package:tech_store/cart_page.dart';
import 'package:tech_store/categories_page.dart';
import 'package:tech_store/favorites_page.dart';
import 'package:tech_store/home_page.dart';

class AppBottomBars extends StatefulWidget {
  const AppBottomBars({super.key});

  @override
  State<AppBottomBars> createState() => _AppBottomBarsState();
}

class _AppBottomBarsState extends State<AppBottomBars> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    HomePage(),
    CategoriesPage(),
    CartPage(),
    FavoritesPage(),
    Profile(),
    MyOrders(),
    PaymentMethods(),
    AppSettings(),
    HelpSupport(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7F9FC),
        surfaceTintColor: Colors.transparent,
        shadowColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        title: Text(
          'TechStore',
          style: GoogleFonts.poppins(
            fontSize: 35,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF00408B),
            letterSpacing: 1,
          ),
        ),
        actions: [
          CupertinoButton(
            child: const Icon(Icons.search, color: Color(0xFF424752), size: 25),
            onPressed: () {},
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              decoration: BoxDecoration(color: Color(0xFF00408B)),
              currentAccountPictureSize: Size(64, 64),
              accountName: Text(
                "Alex Johnson",
                style: GoogleFonts.poppins(
                  textStyle: TextStyle(
                    fontSize: 24,
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              accountEmail: Text(
                "alex.j@example.com",
                style: GoogleFonts.poppins(
                  textStyle: TextStyle(
                    fontSize: 12,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              currentAccountPicture: CircleAvatar(
                backgroundImage: AssetImage("assets/avatar.jpg"),
              ),
            ),
            ListTile(
              leading: Icon(Icons.home_filled),
              title: Text("Home"),
              onTap: () {
                setState(() {
                  _currentIndex = 0;
                  Navigator.pop(context);
                });
              },
            ),
            ListTile(
              leading: Icon(Icons.person_2_outlined),
              title: Text("Profile Settings"),
              onTap: () {
                setState(() {
                  _currentIndex = 4;
                  Navigator.pop(context);
                });
              },
            ),
            ListTile(
              leading: Icon(Icons.inventory_2_outlined),
              title: Text("My Orders"),
              onTap: () {
                setState(() {
                  _currentIndex = 5;
                  Navigator.pop(context);
                });
              },
            ),
            ListTile(
              leading: Icon(Icons.payments_outlined),
              title: Text("Payment Methods"),
              onTap: () {
                setState(() {
                  _currentIndex = 6;
                  Navigator.pop(context);
                });
              },
            ),
            SizedBox(
              width: double.maxFinite,
              height: 1,
              child: DecoratedBox(
                decoration: BoxDecoration(color: Colors.grey),
              ),
            ),
            ListTile(
              leading: Icon(Icons.settings_outlined),
              title: Text("App Settings"),
              onTap: () {
                setState(() {
                  _currentIndex = 7;
                  Navigator.pop(context);
                });
              },
            ),
            ListTile(
              leading: Icon(Icons.help_outline),
              title: Text("Help & Support"),
              onTap: () {
                setState(() {
                  _currentIndex = 8;
                  Navigator.pop(context);
                });
              },
            ),
            SizedBox(height: 195),
            SizedBox(
              width: double.maxFinite,
              height: 1,
              child: DecoratedBox(
                decoration: BoxDecoration(color: Colors.grey),
              ),
            ),

            ListTile(
              leading: Icon(
                Icons.logout_outlined,
                color: const Color.fromARGB(255, 255, 17, 0),
              ),
              title: Text(
                "Log Out",
                style: TextStyle(color: Color.fromARGB(255, 255, 17, 0)),
              ),
              onTap: () {},
            ),
          ],
        ),
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        transitionBuilder: (child, animation) {
          return FadeTransition(opacity: animation, child: child);
        },
        child: _pages[_currentIndex],
      ),
      bottomNavigationBar: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
        child: SalomonBottomBar(
          backgroundColor: const Color(0xFFF7F9FC),
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          items: [
            SalomonBottomBarItem(
              icon: const Icon(Icons.home_outlined, color: Color(0xFF004493)),
              title: const Text('Home'),
              selectedColor: const Color(0xFF004493),
            ),
            SalomonBottomBarItem(
              icon: const Icon(
                Icons.grid_view_outlined,
                color: Color(0xFF004493),
              ),
              title: const Text('Categories'),
              selectedColor: const Color(0xFF004493),
            ),
            SalomonBottomBarItem(
              icon: const Icon(
                Icons.shopping_cart_outlined,
                color: Color(0xFF004493),
              ),
              title: const Text('Cart'),
              selectedColor: const Color(0xFF004493),
            ),
            SalomonBottomBarItem(
              icon: const Icon(Icons.favorite_border, color: Color(0xFF004493)),
              title: const Text('Favorites'),
              selectedColor: const Color(0xFF004493),
            ),
          ],
        ),
      ),
    );
  }
}

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text("Profile"));
  }
}

class MyOrders extends StatelessWidget {
  const MyOrders({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text("My Orders"));
  }
}

class PaymentMethods extends StatelessWidget {
  const PaymentMethods({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text("Payment Methods"));
  }
}

class AppSettings extends StatelessWidget {
  const AppSettings({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text("App Settings"));
  }
}

class HelpSupport extends StatelessWidget {
  const HelpSupport({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text("Help & Support"));
  }
}
