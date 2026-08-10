import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ColoredBox(
        color: const Color(0xFFF7F9FC),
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
                  Row(
                    children: [
                      Text(
                        "Your Cart",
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
                        "3 Items in your selection",
                        style: GoogleFonts.poppins(
                          textStyle: const TextStyle(
                            fontSize: 16,
                            color: Color(0xFF424752),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                      const Spacer(),
                      CupertinoButton(
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                        child: Text(
                          "Clear All",
                          style: GoogleFonts.poppins(
                            textStyle: const TextStyle(
                              fontSize: 16,
                              color: Color(0xFF00408B),
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                        onPressed: () {},
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Column(
                    spacing: 15,
                    children: [
                      CartPage_ProductOrder(
                        image: "assets/cartpage_photo1.jpg",
                        productName: "Pro Sound Max",
                        trashIcon: const Icon(Icons.delete_outlined),
                        aboutProduct: "Matte Graphite",
                        price: "\$299",
                        itemCounter: 1,
                      ),
                      CartPage_ProductOrder(
                        image: "assets/cartpage_photo2.jpg",
                        productName: "X-Gen Pro",
                        trashIcon: const Icon(Icons.delete_outlined),
                        aboutProduct: "256GB • Alpine Blue",
                        price: "\$999",
                        itemCounter: 1,
                      ),
                      CartPage_ProductOrder(
                        image: "assets/cartpage_photo3.jpg",
                        productName: "TitanBook 14",
                        trashIcon: const Icon(Icons.delete_outlined),
                        aboutProduct: "M2 Pro • 16GB RAM",
                        price: "\$1499",
                        itemCounter: 1,
                      ),
                      Check(
                        subtotal: "\$2797",
                        shipping: "FREE",
                        discount: "-\$50",
                        total: "\$2747",
                        estimatedDelivery: "Oct 24 - Oct 27",
                      ),
                      SizedBox(
                        width: double.maxFinite,
                        height: 48,
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: "Promo Code",
                            hintStyle: GoogleFonts.poppins(
                              color: const Color(0xFF6B7280),
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                            ),
                            filled: true,
                            fillColor: const Color(0xFFE0E3E6),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 12,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide.none,
                            ),
                            suffixIcon: Padding(
                              padding: const EdgeInsets.all(4),
                              child: SizedBox(
                                width: 93.38,
                                child: CupertinoButton(
                                  padding: EdgeInsets.zero,
                                  color: const Color(0xFF00408B),
                                  borderRadius: BorderRadius.circular(12),
                                  onPressed: () {},
                                  child: Text(
                                    "Apply",
                                    style: GoogleFonts.poppins(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      CupertinoButton(
                        padding: EdgeInsets.zero,
                        child: SizedBox(
                          width: double.maxFinite,
                          height: 56,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: Color(0xFFE80F16),
                            ),
                            child: Row(
                              spacing: 2.5,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.shopping_cart_checkout,
                                  size: 24,
                                  color: Color(0xFFFFFBFF),
                                ),
                                Text(
                                  "Proceed to Checkout",
                                  style: GoogleFonts.poppins(
                                    textStyle: TextStyle(
                                      fontSize: 16,
                                      color: Color(0xFFFFFBFF),
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        onPressed: () {},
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

// ignore: camel_case_types
class CartPage_ProductOrder extends StatelessWidget {
  final String image;
  final String productName;
  final Icon trashIcon;
  final String aboutProduct;
  final String price;
  final int itemCounter;

  const CartPage_ProductOrder({
    super.key,
    required this.image,
    required this.productName,
    required this.trashIcon,
    required this.aboutProduct,
    required this.price,
    required this.itemCounter,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 358,
      height: 140,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.white,
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: 96,
                height: 96,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(image, fit: BoxFit.cover),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                productName,
                                style: GoogleFonts.poppins(
                                  textStyle: const TextStyle(
                                    fontSize: 16,
                                    color: Color(0xFF191C1E),
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            CupertinoButton(
                              padding: EdgeInsets.zero,
                              minimumSize: Size.zero,
                              child: Icon(
                                trashIcon.icon,
                                size: 22,
                                color: const Color(0xFF424752),
                              ),
                              onPressed: () {},
                            ),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(
                          aboutProduct,
                          style: GoogleFonts.poppins(
                            textStyle: const TextStyle(
                              fontSize: 14,
                              color: Color(0xFF424752),
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          price,
                          style: GoogleFonts.poppins(
                            textStyle: const TextStyle(
                              fontSize: 16,
                              color: Color(0xFF00408B),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        Container(
                          width: 110,
                          height: 36,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(9999),
                            color: const Color(0xFFECEEF1),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              CupertinoButton(
                                padding: EdgeInsets.zero,
                                child: Container(
                                  width: 32,
                                  height: 32,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.white,
                                  ),
                                  child: const Icon(
                                    Icons.remove,
                                    size: 18,
                                    color: Color(0xFF424752),
                                  ),
                                ),
                                onPressed: () {},
                              ),
                              Text(
                                "$itemCounter",
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: const Color(0xFF191C1E),
                                ),
                              ),
                              CupertinoButton(
                                padding: EdgeInsets.zero,
                                child: Container(
                                  width: 32,
                                  height: 32,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Color(0xFF0057B8),
                                  ),
                                  child: const Icon(
                                    Icons.add,
                                    size: 18,
                                    color: Colors.white,
                                  ),
                                ),
                                onPressed: () {},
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
      ),
    );
  }
}

class Check extends StatelessWidget {
  final String subtotal;
  final String shipping;
  final String discount;
  final String total;
  final String estimatedDelivery;
  const Check({
    super.key,
    required this.subtotal,
    required this.shipping,
    required this.discount,
    required this.total,
    required this.estimatedDelivery,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 358,
      height: 250,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Color(0xFFF2F4F7),
        ),
        child: Padding(
          padding: const EdgeInsets.only(
            left: 24,
            right: 24,
            top: 30,
            bottom: 24,
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Text(
                    "Order Summary",
                    style: GoogleFonts.poppins(
                      textStyle: TextStyle(
                        fontSize: 16,
                        color: Color(0xFF191C1E),
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12.5),
              Row(
                children: [
                  Text(
                    "Subtotal:",
                    style: GoogleFonts.poppins(
                      textStyle: TextStyle(
                        fontSize: 16,
                        color: Color(0xFF424752),
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  Spacer(),
                  Text(
                    subtotal,
                    style: GoogleFonts.poppins(
                      textStyle: TextStyle(
                        fontSize: 16,
                        color: Color(0xFF424752),
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Text(
                    "Shipping:",
                    style: GoogleFonts.poppins(
                      textStyle: TextStyle(
                        fontSize: 16,
                        color: Color(0xFF424752),
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  Spacer(),
                  Text(
                    shipping,
                    style: GoogleFonts.poppins(
                      textStyle: TextStyle(
                        fontSize: 16,
                        color: Color(0xFF00408B),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Text(
                    "Discount:",
                    style: GoogleFonts.poppins(
                      textStyle: TextStyle(
                        fontSize: 16,
                        color: Color(0xFF424752),
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  Spacer(),
                  Text(
                    discount,
                    style: GoogleFonts.poppins(
                      textStyle: TextStyle(
                        fontSize: 16,
                        color: Color(0xFFBC000C),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              SizedBox(
                width: 358,
                height: 1,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(9999),
                    color: Color(0xFFC2C6D4),
                  ),
                ),
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  Text(
                    "Total:",
                    style: GoogleFonts.poppins(
                      textStyle: TextStyle(
                        fontSize: 16,
                        color: Color(0xFF191C1E),
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  Spacer(),
                  Text(
                    total,
                    style: GoogleFonts.poppins(
                      textStyle: TextStyle(
                        fontSize: 20,
                        color: Color(0xFF00408B),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8),
              Row(
                children: [
                  Text(
                    "Estimated delivery:",
                    style: GoogleFonts.poppins(
                      textStyle: TextStyle(
                        fontSize: 16,
                        color: Color(0xFF424752),
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  Spacer(),
                  Text(
                    estimatedDelivery,
                    style: GoogleFonts.poppins(
                      textStyle: TextStyle(
                        fontSize: 16,
                        color: Color(0xFF424752),
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
