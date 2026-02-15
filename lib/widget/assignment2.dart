import 'package:flutter/material.dart';



class AssignmentScreen extends StatelessWidget {
  AssignmentScreen({super.key});

  final List<Map<String, String>> courses = [
    {
      "title": "Full Stack Web Development with JavaScript (MERN)",
      "image": "https://via.placeholder.com/400x200",
      "info": "৮০ দিন | ১৬ মডিউল",
    },
    {
      "title": "Full Stack Web Development with Python, Django & React",
      "image": "https://via.placeholder.com/400x200",
      "info": "৯০ দিন | ১৮ মডিউল",
    },
    {
      "title": "Full Stack Web Development with ASP.NET Core",
      "image": "https://via.placeholder.com/400x200",
      "info": "৭৫ দিন | ১৫ মডিউল",
    },
    {
      "title": "SQA: Manual & Automated Testing",
      "image": "https://via.placeholder.com/400x200",
      "info": "৬০ দিন | ১২ মডিউল",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("মডিউল ১৬ এর এসাইনমেন্ট"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          itemCount: courses.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // ✅ 2 cards per row
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.70,
          ),
          itemBuilder: (context, index) {
            return CourseCard(
              title: courses[index]["title"]!,
              image: courses[index]["image"]!,
              info: courses[index]["info"]!,
            );
          },
        ),
      ),
    );
  }
}

class CourseCard extends StatelessWidget {
  final String title;
  final String image;
  final String info;

  const CourseCard({
    super.key,
    required this.title,
    required this.image,
    required this.info,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.network(
              image,
              height: 120,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  info,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {},
                    child: const Text("বিস্তারিত দেখুন →"),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
