import 'package:flutter/material.dart';

class RecipeCard extends StatelessWidget {
  final String image;
  final String title;
  final String calories;
  final String time;

  const RecipeCard({
    super.key,
    required this.image,
    required this.title,
    required this.calories,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 240,
      
      margin: const EdgeInsets.only(right: 15),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
         
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network(
                  image,
                  height: 160,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
             Positioned(
  top: 8,
  right: 8,
  child: Container(
    padding: const EdgeInsets.all(10),
    decoration: const BoxDecoration(
      color: Colors.white70,
      shape: BoxShape.circle,
    ),
    child: const Icon(
      Icons.favorite_border,
      color: Colors.redAccent,
      size: 22, 
    ),
  ),
),

            ],
          ),

          const SizedBox(height: 12),

          
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                height: 1.2,
              ),
            ),
          ),

          const SizedBox(height: 7),

          
         Padding(
  padding: const EdgeInsets.symmetric(horizontal: 8),
  child: Row(

    children: [
    
      Row(
        children: [
          Image.asset(
            "assets/calories.png",
            width: 14, 
            height: 14,
          ),
          const SizedBox(width: 4), 
          Text(
            calories,
            style: const TextStyle(fontSize: 12, color:  Color.fromARGB(255, 16, 13, 13)),
          ),
        ],
      ),

      const SizedBox(width: 6), 
      const Text("•", style: TextStyle(color: Color.fromARGB(255, 16, 13, 13))),

      const SizedBox(width: 6), 

    
      Row(
        children: [
          Image.asset(
            "assets/time.png",
            width: 14,
            height: 14,
          ),
          const SizedBox(width: 4),
          Text(
            time,
            style: const TextStyle(fontSize: 12, color: Color.fromARGB(255, 16, 13, 13)),
          ),
        ],
      ),
    ],
  ),

          ),
        ],
      ),
    );
  }
}



