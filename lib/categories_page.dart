import 'dart:core';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CategoriesPage extends StatelessWidget {
  const CategoriesPage({super.key});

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
                  SizedBox(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: "Search devices, accessories...",
                        hintStyle: GoogleFonts.poppins(
                          textStyle: const TextStyle(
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
                        fillColor: const Color(0xFFF2F4F7),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 15),
                  Row(
                    children: [
                      Text(
                        "Categories",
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
                    children: [
                      Text(
                        "Explore our premium selection of tech.",
                        style: GoogleFonts.poppins(
                          textStyle: const TextStyle(
                            fontSize: 15,
                            color: Color(0xFF424752),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  Column(
                    spacing: 15,
                    children: [
                      Row(
                        spacing: 15,
                        children: [
                          CategoriesPageProductCards(
                            image: "assets/categoriespage_photo1.jpg",
                            name: "Smartphones",
                            items: "124 Items",
                          ),
                          //////////////
                          CategoriesPageProductCards(
                            image: "assets/categoriespage_photo2.jpg",
                            name: "Computers",
                            items: "86 Items",
                          ),
                        ],
                      ),
                      Row(
                        spacing: 15,
                        children: [
                          CategoriesPageProductCards(
                            image: "assets/categoriespage_photo3.jpg",
                            name: "Home\nAppliances",
                            items: "54 Items",
                            imageHeight: 75,
                          ),
                          CategoriesPageProductCards(
                            image: "assets/categoriespage_photo4.jpg",
                            name: "Audio & Video",
                            items: "92 Items",
                          ),
                        ],
                      ),
                      Row(
                        spacing: 15,
                        children: [
                          CategoriesPageProductCards(
                            image: "assets/categoriespage_photo5.jpg",
                            name: "Accessories",
                            items: "215 Items",
                          ),
                          CategoriesPageProductCards(
                            image: "assets/categoriespage_photo6.jpg",
                            name: "Gaming",
                            items: "67 Items",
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

class CategoriesPageProductCards extends StatelessWidget {
  final String image;
  final String name;
  final String items;
  final double imageHeight;

  const CategoriesPageProductCards({
    super.key,
    required this.image,
    required this.name,
    required this.items,
    this.imageHeight = 99,
  });

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      padding: EdgeInsets.zero,
      child: SizedBox(
        width: 160,
        height: 171,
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
                  width: double.infinity,
                  child: Image.asset(image, fit: BoxFit.cover),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 16, top: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          color: const Color(0xFF191C1E),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        items,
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
              ],
            ),
          ),
        ),
      ),
      onPressed: () {},
    );
  }
}
