

import 'package:flutter/material.dart';
import 'package:mobile_chess/core/theme/app_pallete.dart';
import 'package:mobile_chess/features/home/presentation/widgets/home_header.dart';
import 'package:mobile_chess/features/home/presentation/widgets/navigation_bar.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppPalette.backgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HomeHeader(
                greeting: 'Good evening',
                name: 'Pat W.',
                rating: 1842,
                avatarLetter: 'P',
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: AppNavagationBar(currentIndex: 0, onTap: (index){
        setState(() {
         // PageIndex= index;
        });
      }),
    );
  }
}