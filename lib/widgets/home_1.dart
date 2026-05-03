import 'package:flutter/material.dart';
import 'widgets/header_widget.dart';
import 'widgets/hero_section.dart';
import 'widgets/search_bar_widget.dart';
import 'widgets/specialties_section.dart';
import 'widgets/recommended_section.dart';
import 'widgets/navigation_widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              SizedBox(height: 10),
              HeaderWidget(),
              SizedBox(height: 30),
              HeroSection(),
              SizedBox(height: 25),
              SearchBarWidget(),
              SizedBox(height: 30),
              SpecialtiesSection(),
              SizedBox(height: 30),
              RecommendedSection(),
              SizedBox(height: 100),
            ],
          ),
        ),
      ),
      floatingActionButton: const CustomFAB(),
      bottomNavigationBar: const CustomBottomNav(),
    );
  }
}