import 'dart:async'; // YANGI: Timer klassi shu yerdan keladi (sekundlarni sanash uchun)

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ColoredBox(
        color: Color(0xFFF7F9FC),
        child: ListView(
          children: [
            Padding(
              padding: const EdgeInsets.only(
                left: 12.5,
                right: 12.5,
                top: 12.5,
                bottom: 5,
              ),
              child: Column(
                children: [
                  SizedBox(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: "Search devices, accessories...",
                        hintStyle: GoogleFonts.poppins(
                          textStyle: TextStyle(
                            fontSize: 14,
                            letterSpacing: 0.75,
                            color: Color(0xFF6B7280),
                          ),
                        ),
                        prefixIcon: const Icon(
                          Icons.search,
                          color: Color(0xFF727784),
                        ),
                        suffixIcon: CupertinoButton(
                          padding: EdgeInsets.zero,
                          child: Icon(Icons.tune, color: Color(0xFF00408B)),
                          onPressed: () {},
                        ),
                        filled: true,
                        fillColor: Color(0xFFF2F4F7),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 15),
                  ClipRRect(
                    borderRadius: BorderRadiusGeometry.circular(16),
                    child: Stack(
                      children: [
                        SizedBox(
                          width: 358,
                          height: 192,
                          child: Image.asset(
                            'assets/background1.jpg',
                            fit: BoxFit.cover,
                          ),
                        ),
                        SizedBox(
                          width: double.maxFinite,
                          height: 192,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                                colors: [
                                  Color.fromARGB(194, 64, 114, 172),
                                  Color(0xFF00408B).withOpacity(0.05),
                                ],
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.only(
                                left: 20,
                                top: 8,
                                bottom: 8,
                              ),
                              child: Column(
                                spacing: 5,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: 101,
                                    height: 28,
                                    child: DecoratedBox(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(50),
                                        color: Color(0xFFE80F16),
                                      ),
                                      child: Center(
                                        child: Text(
                                          "FLASH SALE",
                                          style: GoogleFonts.poppins(
                                            textStyle: TextStyle(
                                              fontSize: 14,
                                              color: Colors.white,
                                              letterSpacing: 0.1,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Text(
                                    "Next-Gen Tech\nis Here.",
                                    style: GoogleFonts.poppins(
                                      textStyle: TextStyle(
                                        fontSize: 24,
                                        color: Colors.white,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    "Up to 40% Off Select Devices",
                                    style: GoogleFonts.poppins(
                                      textStyle: TextStyle(
                                        fontSize: 14,
                                        color: Colors.white,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ),
                                  CupertinoButton(
                                    padding: EdgeInsets.zero,
                                    child: SizedBox(
                                      width: 128,
                                      height: 40,
                                      child: DecoratedBox(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          color: Colors.white,
                                        ),
                                        child: Center(
                                          child: Text(
                                            "Shop Now",
                                            style: GoogleFonts.poppins(
                                              textStyle: TextStyle(
                                                fontSize: 16,
                                                color: Color(0xFF00408B),
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    onPressed: () {},
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Text(
                        "Categories",
                        style: GoogleFonts.poppins(
                          textStyle: TextStyle(
                            fontSize: 20,
                            color: Color(0xFF191C1E),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Spacer(),
                      CupertinoButton(
                        padding: EdgeInsets.zero,
                        child: Text(
                          "View All",
                          style: GoogleFonts.poppins(
                            textStyle: TextStyle(
                              fontSize: 14,
                              color: Color(0xFF00408B),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        onPressed: () {},
                      ),
                    ],
                  ),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      spacing: 15,
                      children: [
                        CategoriesWidget(
                          icon: Icon(Icons.smartphone),
                          text: 'Smartphones',
                        ),
                        CategoriesWidget(
                          icon: Icon(Icons.laptop),
                          text: 'Laptops',
                        ),
                        CategoriesWidget(
                          icon: Icon(Icons.headphones_outlined),
                          text: 'Audio',
                        ),
                        CategoriesWidget(
                          icon: Icon(Icons.sports_esports_outlined),
                          text: 'Gaming',
                        ),
                        CategoriesWidget(
                          icon: Icon(Icons.camera_alt_outlined),
                          text: 'Camera',
                        ),
                        CategoriesWidget(
                          icon: Icon(Icons.watch_outlined),
                          text: 'Wearables',
                        ),
                        CategoriesWidget(
                          icon: Icon(Icons.cable_outlined),
                          text: 'Accessories',
                        ),
                      ],
                    ),
                  ),

                  // ============================================================
                  // YANGI QO'SHILGAN QISM: Countdown Timer (rasmdagi kabi)
                  // Nima uchun: Flash Sale banneridan keyin "chegirma tugashiga
                  // qancha vaqt qoldi" ni ko'rsatish uchun. Alohida widget qilib
                  // chiqardim (CountdownTimerWidget), shunda kodni toza saqlaymiz
                  // va o'lchamlarini keyin osongina o'zgartirasiz.
                  // ============================================================
                  SizedBox(height: 10),
                  CountdownTimerWidget(
                    // Sale tugashiga qolgan vaqt - o'zingiz kerakli qiymatga
                    // almashtirishingiz mumkin (masalan real backend'dan kelishi mumkin)
                    duration: Duration(hours: 5, minutes: 00, seconds: 00),
                  ),
                  SizedBox(height: 5),
                  Row(
                    children: [
                      Text(
                        "Recommended for You",
                        style: GoogleFonts.poppins(
                          textStyle: TextStyle(
                            fontSize: 20,
                            color: Color(0xFF191C1E),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Spacer(),
                      CupertinoButton(
                        padding: EdgeInsets.zero,
                        child: Icon(
                          Icons.arrow_forward,
                          size: 24,
                          color: Color(0xFF727784),
                        ),
                        onPressed: () {},
                      ),
                    ],
                  ),
                  SizedBox(height: 5),
                  Column(
                    spacing: 15,
                    children: [
                      Row(
                        spacing: 15,
                        children: [
                          HomePage_ProductCards(
                            image: "assets/homepage_photo1.jpg",
                            title: "Elite Pro Noise\nCanceling…",
                            price: "\$299",
                            oldPrice: "\$375",
                            discount: "-20%",
                            rating: 4.9,
                            onFavorite: () {},
                            onAddToCart: () {},
                          ),
                          HomePage_ProductCards(
                            image: "assets/homapage_photo2.jpg",
                            title: "ZenBook 14\nOLED Ultra-Slim",
                            price: "\$1199",
                            oldPrice: "\$1399",
                            discount: "-15%",
                            rating: 4.8,
                            onFavorite: () {},
                            onAddToCart: () {},
                          ),
                        ],
                      ),
                      Row(
                        spacing: 15,
                        children: [
                          HomePage_ProductCards(
                            image: "assets/homapage_photo3.jpg",
                            title: "Alpha 7C\nCompact Full...",
                            price: "\$1799",
                            oldPrice: "\$1999",
                            discount: "-10%",
                            rating: 5.0,
                            onFavorite: () {},
                            onAddToCart: () {},
                          ),
                          HomePage_ProductCards(
                            image: "assets/homapage_photo4.jpg",
                            title: "Watch Series 8\nTitanium Edition",
                            price: "\$449",
                            oldPrice: "\$649",
                            discount: "-30%",
                            rating: 4.7,
                            onFavorite: () {},
                            onAddToCart: () {},
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CategoriesWidget extends StatelessWidget {
  final Icon icon;
  final String text;
  const CategoriesWidget({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      padding: EdgeInsets.zero,
      child: Column(
        spacing: 4,
        children: [
          SizedBox(
            width: 68,
            height: 68,
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(9999),
                color: Color(0xFFD8E2FF),
              ),
              child: Center(child: Icon(icon.icon, size: 28)),
            ),
          ),
          Text(
            text,
            style: GoogleFonts.poppins(
              textStyle: TextStyle(
                fontSize: 14,
                color: Color(0xFF191C1E),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
      onPressed: () {},
    );
  }
}

// ================================================================
// YANGI WIDGET: CountdownTimerWidget
// Vazifasi: rasmdagi kabi "Flash Sale Ending In" bloki + Hrs/Min/Sec
// raqamlarini har sekundda yangilab turadi.
//
// Ishlash prinsipi:
// 1. `duration` - boshlang'ich qolgan vaqt (tashqaridan beriladi)
// 2. Timer.periodic har 1 sekundda _remaining ni 1 sekundga kamaytiradi
// 3. setState() chaqirilib, ekran qayta chiziladi (raqamlar yangilanadi)
// 4. Vaqt tugasa (0 ga yetsa), timer to'xtatiladi (cancel)
// 5. dispose() da ham timer albatta to'xtatiladi - memory leak bo'lmasligi uchun
// ================================================================
class CountdownTimerWidget extends StatefulWidget {
  final Duration duration;

  const CountdownTimerWidget({super.key, required this.duration});

  @override
  State<CountdownTimerWidget> createState() => _CountdownTimerWidgetState();
}

class _CountdownTimerWidgetState extends State<CountdownTimerWidget> {
  late Duration _remaining; // qolgan vaqt (doim yangilanib turadi)
  Timer? _timer; // sekundlarni sanaydigan taymer

  @override
  void initState() {
    super.initState();
    _remaining = widget.duration;
    // Har 1 sekundda bir marta ishlaydigan taymer
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remaining.inSeconds <= 0) {
        timer.cancel(); // vaqt tugadi - taymerni to'xtatamiz
      } else {
        setState(() {
          _remaining -= const Duration(seconds: 1); // 1 sekund kamaytiramiz
        });
      }
    });
  }

  @override
  void dispose() {
    // Widget ekrandan o'chirilganda taymer ham o'chishi SHART,
    // aks holda "memory leak" va xatoliklar chiqishi mumkin
    _timer?.cancel();
    super.dispose();
  }

  // Raqamlarni har doim 2 xonali qilib ko'rsatish uchun yordamchi funksiya
  // Masalan: 4 -> "04", 22 -> "22"
  String _twoDigits(int n) => n.toString().padLeft(2, '0');

  @override
  Widget build(BuildContext context) {
    final hours = _twoDigits(_remaining.inHours);
    final minutes = _twoDigits(_remaining.inMinutes.remainder(60));
    final seconds = _twoDigits(_remaining.inSeconds.remainder(60));

    return Container(
      width: 358,
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      decoration: BoxDecoration(
        color: Color(0xFFE6E8EB), // rasmdagi och kulrang fon
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          // --- Sarlavha: ⚡ Flash Sale Ending In ---
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.bolt, color: Color(0xFFBC000C), size: 22),
              // SizedBox(width: 6),
              Text(
                "Flash Sale Ending In",
                style: GoogleFonts.poppins(
                  textStyle: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF191C1E),
                  ),
                ),
              ),
            ],
          ),
          // --- Raqamlar qatori: HH : MM : SS ---
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _TimeBox(value: hours, label: "Hrs"),
              _TimeSeparator(),
              _TimeBox(value: minutes, label: "Min"),
              _TimeSeparator(),
              _TimeBox(value: seconds, label: "Sec"),
            ],
          ),
        ],
      ),
    );
  }
}

// Har bir qora quti (masalan "04") + pastidagi "Hrs" yozuvi
class _TimeBox extends StatelessWidget {
  final String value;
  final String label;
  const _TimeBox({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 48,
          height: 48,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Color(0xFF2D3133), // to'q kulrang/qora quti
            borderRadius: BorderRadius.circular(14),
          ),
          child: Text(
            value,
            style: GoogleFonts.poppins(
              textStyle: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ),
        SizedBox(height: 6),
        Text(
          label,
          style: GoogleFonts.poppins(
            textStyle: TextStyle(
              fontSize: 11,
              color: Color(0xFF191C1E),
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
            ),
          ),
        ),
      ],
    );
  }
}

// Qutilar orasidagi ":" belgisi
class _TimeSeparator extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Text(
        ":",
        style: GoogleFonts.poppins(
          textStyle: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Color(0xFF191C1E),
          ),
        ),
      ),
    );
  }
}

// ignore: camel_case_types
class HomePage_ProductCards extends StatelessWidget {
  final String image;
  final String title;
  final String price;
  final String oldPrice;
  final String discount;
  final double rating;
  final double imageHeight;
  final VoidCallback? onFavorite;
  final VoidCallback? onAddToCart;

  const HomePage_ProductCards({
    super.key,
    required this.image,
    required this.title,
    required this.price,
    required this.oldPrice,
    required this.discount,
    required this.rating,
    this.imageHeight = 171,
    this.onFavorite,
    this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 160,
      height: 345,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.white,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: imageHeight,
                child: Stack(
                  children: [
                    SizedBox(
                      width: double.maxFinite,
                      height: imageHeight,
                      child: Image.asset(image, fit: BoxFit.cover),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 8, right: 8, top: 2),
                      child: Row(
                        children: [
                          Container(
                            width: 46,
                            height: 20,
                            decoration: BoxDecoration(
                              color: const Color(0xFFBC000C),
                              borderRadius: BorderRadius.circular(9999),
                            ),
                            child: Center(
                              child: Text(
                                discount,
                                style: GoogleFonts.poppins(
                                  fontSize: 11,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                          Spacer(),
                          Padding(
                            padding: const EdgeInsets.only(left: 5, top: 5),
                            child: Container(
                              width: 28,
                              height: 34,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(9999),
                                gradient: LinearGradient(
                                  colors: [
                                    Colors.white.withOpacity(0.7),
                                    Colors.white.withOpacity(0.3),
                                  ],
                                ),
                              ),
                              child: CupertinoButton(
                                padding: EdgeInsets.zero,
                                onPressed: onFavorite,
                                child: const Icon(
                                  Icons.favorite_border_outlined,
                                  size: 18,
                                  color: Color(0xFF727784),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.only(left: 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.star,
                          size: 20,
                          color: Color(0xFFEAB308),
                        ),
                        Text(
                          rating.toString(),
                          style: GoogleFonts.poppins(
                            fontSize: 11,
                            color: const Color(0xFF424752),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        color: const Color(0xFF191C1E),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2.5),
                    Row(
                      spacing: 5,
                      children: [
                        Text(
                          price,
                          style: GoogleFonts.poppins(
                            fontSize: 20,
                            color: const Color(0xFF00408B),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          oldPrice,
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: const Color(0xFF727784),
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Spacer(),
              Center(
                child: CupertinoButton(
                  padding: EdgeInsets.zero,
                  onPressed: onAddToCart,
                  child: Container(
                    width: 139,
                    height: 36,
                    decoration: BoxDecoration(
                      color: const Color(0xFF0057B8),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.shopping_cart_outlined,
                          size: 14,
                          color: Colors.white,
                        ),
                        Text(
                          "Add to Cart",
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 5),
            ],
          ),
        ),
      ),
    );
  }
}
