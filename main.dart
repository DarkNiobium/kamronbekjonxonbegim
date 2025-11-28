import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const Gacha(),
    );
  }
}

class Gacha extends StatefulWidget {
  const Gacha({super.key});

  @override
  State<Gacha> createState() => _GachaState();
}

class _GachaState extends State<Gacha> {
  List<Map<String, dynamic>> posts = [
    {
      "img": "https://images.unsplash.com/photo-1507525428034-b723cf961d3e",
      "likes": 230,
      "comments": 15
    },
    {
      "img": "https://images.unsplash.com/photo-1518173946687-a4c8892bbd9f",
      "likes": 80,
      "comments": 5
    },
    {
      "img": "https://turonworld.uz/files/imgonline-com-ua-Resize-vQsSLtapSiuAAYAg_150703wc.jpg",
      "likes": 1120,
      "comments": 74
    },
    {
      "img": "https://images.unsplash.com/photo-1501785888041-af3ef285b470",
      "likes": 540,
      "comments": 21
    },
    {
      "img": "https://images.unsplash.com/photo-1500530855697-b586d89ba3ee",
      "likes": 330,
      "comments": 9
    },
    {
      "img": "https://images.unsplash.com/photo-1469474968028-56623f02e42e",
      "likes": 902,
      "comments": 58
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff4c4f5a),
      drawer: const ProfileDrawer(),
      appBar: AppBar(
        backgroundColor: const Color(0xff4c4f5a),
        elevation: 0,
        leading: Builder(
          builder: (context) {
            return IconButton(
              icon: const Icon(Icons.menu, color: Colors.white),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            );
          },
        ),
        title: Container(
          height: 40,
          decoration: BoxDecoration(
            color: Colors.black26,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const TextField(
            decoration: InputDecoration(
              hintText: "Search",
              hintStyle: TextStyle(color: Colors.white70),
              prefixIcon: Icon(Icons.search, color: Colors.white),
              border: InputBorder.none,
            ),
            style: TextStyle(color: Colors.white),
          ),
        ),
        actions: [
          const Icon(Icons.notifications, color: Colors.white),
          const SizedBox(width: 12),
          const Icon(Icons.send, color: Colors.white),
          const SizedBox(width: 12),
          Container(
            margin: const EdgeInsets.only(right: 12),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Colors.orangeAccent, Colors.redAccent],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text("Add photo",
                style: TextStyle(color: Colors.white)),
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                "Stories",
                style: TextStyle(fontSize: 20, color: Colors.white),
              ),
            ),
            SizedBox(
              height: 100,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _storyAddButton(),
                  _storyItem("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSE15VPB_FZpsHXyZrw4wqj7Gpbeqm6179Zaw&s"),
                  _storyItem("https://upload.wikimedia.org/wikipedia/commons/thumb/3/38/Soulja.jpg/330px-Soulja.jpg"),
                  _storyItem("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRbOvFc2VyYwBDKch3-pPvl4Gs6sLI3H8SZbQ&s"),
_storyItem("https://static01.nyt.com/images/2025/05/22/multimedia/22cul-newboy-review-gbjh/22cul-newboy-review-gbjh-articleLarge.jpg?quality=75&auto=webp&disable=upscale"),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "Feed",
                style: TextStyle(fontSize: 20, color: Colors.white),
              ),
            ),
            const SizedBox(height: 12),
            GridView.builder(
              padding: const EdgeInsets.all(16),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: posts.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.78,
              ),
              itemBuilder: (context, index) {
                return _feedGridItem(posts[index]);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _storyAddButton() => Container(
        margin: const EdgeInsets.only(left: 16, right: 12),
        width: 70,
        height: 70,
        decoration: const BoxDecoration(
          color: Colors.black26,
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.add, color: Colors.white, size: 32),
      );

  Widget _storyItem(String img) => Container(
        margin: const EdgeInsets.only(right: 12),
        width: 70,
        height: 70,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.orangeAccent, width: 3),
          image: DecorationImage(image: NetworkImage(img), fit: BoxFit.cover),
        ),
      );

  Widget _feedGridItem(Map post) => Container(
        decoration: BoxDecoration(
          color: Colors.black26,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                post["img"],
                height: 150,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 8),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 14,
                    backgroundImage:
                        NetworkImage("https://i.pravatar.cc/100?img=30"),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 6),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                children: [
                  const Icon(Icons.favorite_border, color: Colors.white),
                  const SizedBox(width: 4),
                  Text("${post["likes"]}",
                      style: const TextStyle(color: Colors.white)),
                  const SizedBox(width: 12),
                  const Icon(Icons.comment, color: Colors.white),
                  const SizedBox(width: 4),
                  Text("${post["comments"]}",
                      style: const TextStyle(color: Colors.white)),
                ],
              ),
            ),
          ],
        ),
      );
}

class ProfileDrawer extends StatefulWidget {
  const ProfileDrawer({super.key});

  @override
  State<ProfileDrawer> createState() => _ProfileDrawerState();
}

class _ProfileDrawerState extends State<ProfileDrawer> {
  int selectedIndex = -1; // Bosilgan itemni saqlash

  @override
  Widget build(BuildContext context) {
    const headerColor = Colors.white;
    const subtitleColor = Color(0xFFBDBDBD);
return Drawer(
      backgroundColor: const Color(0xFF3F4046),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFff7a18), Color(0xFFaf002d), Color(0xFF2b86c5)],
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.camera_alt, color: Colors.white, size: 20),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    "Instagram",
                    style: TextStyle(
                        fontWeight: FontWeight.w600, fontSize: 20, color: headerColor),
                  ),
                ],
              ),
              const SizedBox(height: 25),
              const CircleAvatar(
                radius: 56,
                backgroundImage: NetworkImage(
                    "https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=400&q=80"),
              ),
              const SizedBox(height: 18),
              const Text(
                "Qadirova Nozima",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: headerColor),
              ),
              const SizedBox(height: 6),
              const Text("@mi-nozi", style: TextStyle(color: subtitleColor)),
              const SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _stat("46", "Posts"),
                  _divider(),
                  _stat("2.8k", "Foll"),
                  _divider(),
                  _stat("458", "Null"),
                ],
              ),
              const SizedBox(height: 18),
              const Divider(color: Color(0xFF5A5A5A)),
              const SizedBox(height: 18),
              Expanded(
                child: ListView(
                  children: [
                    _item(Icons.grid_on, "Feed", 0),
                    _item(Icons.search, "Explore", 1),
                    _item(Icons.notifications_none, "Notifications", 2),
                    _item(Icons.send_outlined, "Direct", 3),
                    _item(Icons.show_chart_outlined, "Stats", 4),
                    _item(Icons.settings_outlined, "Settings", 5),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _item(IconData icon, String title, int index) {
    final isSelected = selectedIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedIndex = index;
        });
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            Icon(icon, color: isSelected ? Colors.red : Colors.white70),
            const SizedBox(width: 16),
            Text(
              title,
              style: TextStyle(
                color: isSelected ? Colors.red : Colors.white,
                fontSize: 16,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _stat(String value, String title) => Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(title, style: const TextStyle(color: Colors.white70)),
        ],
      );

  Widget _divider() => Container(height: 30, width: 1, color: Colors.white24);
}
