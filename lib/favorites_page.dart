import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ColoredBox(
        color: Color(0xFFF7F9FC),
        child: ListView(
          children: [
            Padding(
              padding: EdgeInsets.only(
                left: 12.5,
                right: 12.5,
                top: 12.5,
                bottom: 5,
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(
                        "Your Favorites",
                        style: GoogleFonts.poppins(
                          textStyle: const TextStyle(
                            fontSize: 20,
                            color: Color(0xFF191C1E),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Text(
                        "6 items saved to your wishlist",
                        style: GoogleFonts.poppins(
                          textStyle: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF424752),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                      const Spacer(),
                      CupertinoButton(
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                        child: Row(
                          children: [
                            Icon(
                              Icons.share_outlined,
                              size: 18,
                              color: Color(0xFF00408B),
                            ),
                            Text(
                              "Share All",
                              style: GoogleFonts.poppins(
                                textStyle: const TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF00408B),
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                          ],
                        ),
                        onPressed: () {},
                      ),
                    ],
                  ),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 12.5, bottom: 15),
                      child: Row(
                        spacing: 10,
                        children: [
                          BoxedItems(
                            itemsName: "All Items",
                            boxColor: Color(0xFF00408B),
                            itemsColor: Color(0xFFFFFFFF),
                            width: 95,
                          ),
                          BoxedItems(
                            itemsName: "Smartphones",
                            boxColor: Color(0xFFF2F4F7),
                            itemsColor: Color(0xFF424752),
                            width: 120,
                          ),
                          BoxedItems(
                            itemsName: "Laptops",
                            boxColor: Color(0xFFF2F4F7),
                            itemsColor: Color(0xFF424752),
                            width: 95,
                          ),
                          BoxedItems(
                            itemsName: "Audio",
                            boxColor: Color(0xFFF2F4F7),
                            itemsColor: Color(0xFF424752),
                            width: 80,
                          ),
                          BoxedItems(
                            itemsName: "Gaming",
                            boxColor: Color(0xFFF2F4F7),
                            itemsColor: Color(0xFF424752),
                            width: 95,
                          ),
                          BoxedItems(
                            itemsName: "Wearables",
                            boxColor: Color(0xFFF2F4F7),
                            itemsColor: Color(0xFF424752),
                            width: 110,
                          ),
                          BoxedItems(
                            itemsName: "Accessories",
                            boxColor: Color(0xFFF2F4F7),
                            itemsColor: Color(0xFF424752),
                            width: 115,
                          ),
                        ],
                      ),
                    ),
                  ),
                  Column(
                    spacing: 15,
                    children: [
                      Row(
                        children: [
                          FavoritesCards(
                            image: "assets/favoritespage_photo1.jpg",
                            productName: "SonicPro X9\nNoise Canceling",
                            aboutProduct: "Midnight Black",
                            price: "\$299",
                            creditPrice: "25",
                            onFavorite: () {},
                            onAddToCart: () {},
                          ),
                          Spacer(),
                          FavoritesCards(
                            image: "assets/favoritespage_photo2.jpg",
                            productName: "ZenBook Pro\nUltra i4 M3",
                            aboutProduct: "Titanium Silver",
                            price: "\$1,499",
                            creditPrice: "125",
                            onFavorite: () {},
                            onAddToCart: () {},
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          FavoritesCards(
                            image: "assets/favoritespage_photo3.jpg",
                            productName: "Titan Watch\nSeries II TE",
                            aboutProduct: "Pacific Blue",
                            price: "\$399",
                            creditPrice: "34",
                            onFavorite: () {},
                            onAddToCart: () {},
                          ),
                          Spacer(),
                          FavoritesCards(
                            image: "assets/favoritespage_photo4.jpg",
                            productName: "HyperClick RGB\nWireless Mouse",
                            aboutProduct: "Carbon Gray",
                            price: "\$89",
                            creditPrice: "7",
                            onFavorite: () {},
                            onAddToCart: () {},
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          FavoritesCards(
                            image: "assets/favoritespage_photo5.jpg",
                            productName: "VisionCurve 34\"\nUltraWide...",
                            aboutProduct: "Deep Graphite",
                            price: "\$649",
                            creditPrice: "54",
                            onFavorite: () {},
                            onAddToCart: () {},
                          ),
                          Spacer(),
                          Row(
                            children: [
                              FavoritesCards(
                                image: "assets/favoritespage_photo6.jpg",
                                productName: "Lumix Prime Z-\n10 Mirrorless",
                                aboutProduct: "Classic Black",
                                price: "\$2,199",
                                creditPrice: "183",
                                onFavorite: () {},
                                onAddToCart: () {},
                              ),
                            ],
                          ),
                        ],
                      ),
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
                        ],
                      ),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          spacing: 10,
                          children: [
                            RecommendedCards(
                              image: "assets/favoritespage_photo7.jpg",
                              text: "WaveMini Speaker",
                              price: "\$49",
                            ),
                            RecommendedCards(
                              image: "assets/favoritespage_photo8.jpg",
                              text: "SmartBeam Bulb…",
                              price: "\$39",
                            ),
                          ],
                        ),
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

class BoxedItems extends StatelessWidget {
  final String itemsName;
  final double width;
  final Color boxColor;
  final Color itemsColor;

  const BoxedItems({
    super.key,
    required this.itemsName,
    required this.width,
    required this.boxColor,
    required this.itemsColor,
  });

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      padding: EdgeInsets.zero,
      child: SizedBox(
        width: width,
        height: 38,
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: boxColor,
          ),
          child: Center(
            child: Text(
              itemsName,
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: itemsColor,
                fontWeight: FontWeight.w500,
                letterSpacing: 0.1,
              ),
            ),
          ),
        ),
      ),
      onPressed: () {},
    );
  }
}

class FavoritesCards extends StatelessWidget {
  final String image;
  final String productName;
  final String aboutProduct;
  final String price;
  final String creditPrice;
  final VoidCallback? onFavorite;
  final VoidCallback? onAddToCart;

  const FavoritesCards({
    super.key,
    required this.image,
    required this.productName,
    required this.aboutProduct,
    required this.price,
    required this.creditPrice,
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
          color: Color(0xFFFFFFFF),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 160,
                width: 160,
                child: Stack(
                  children: [
                    SizedBox(
                      width: double.maxFinite,
                      height: 169,
                      child: Image.asset(image, fit: BoxFit.cover),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 125, top: 5),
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
                            Icons.favorite,
                            size: 18,
                            color: Color(0xFFBC000C),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15, top: 5),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      productName,
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        color: const Color(0xFF191C1E),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      aboutProduct,
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        color: const Color(0xFF424752),
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0.5,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      price,
                      style: GoogleFonts.poppins(
                        fontSize: 20,
                        color: const Color(0xFF00408B),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      "As low as $creditPrice/mo",
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        color: const Color(0xFF424752),
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
              ),
              Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CupertinoButton(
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
                ],
              ),
              SizedBox(height: 5),
            ],
          ),
        ),
      ),
    );
  }
}

class RecommendedCards extends StatelessWidget {
  final String image;
  final String text;
  final String price;
  const RecommendedCards({
    super.key,
    required this.image,
    required this.text,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 192,
      height: 240,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Color(0xFFF2F4F7),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          // crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 160,
                    width: 160,
                    child: Stack(
                      children: [
                        SizedBox(
                          width: double.maxFinite,
                          height: 160,
                          child: Image.asset(image, fit: BoxFit.cover),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 5),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  text,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    color: const Color(0xFF191C1E),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  price,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    color: const Color(0xFF00408B),
                    fontWeight: FontWeight.bold,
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
