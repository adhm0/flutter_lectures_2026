import 'package:flutter/material.dart';
import 'package:flutter_lectures/constants.dart';

class Home extends StatelessWidget {
  Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Hello First App'),
        backgroundColor: Colors.grey.shade200,
        actions: [
          Container(
            child: IconButton(onPressed: () {}, icon: Icon(Icons.search)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Column(
          children: [CategorySection(), ListSection(), GridViewSection()],
        ),
      ),
    );
  }
}

class ListSection extends StatelessWidget {
  const ListSection({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      children: [
        ListTile(
          onTap: () {},
          title: Text('Connections'),
          subtitle: Text('Wi-Fi - Bluetooth - SIM manager'),
          leading: Icon(Icons.signal_wifi_4_bar, color: Colors.teal),
        ),
        ListTile(
          onTap: () {},
          title: Text('Wallpapers'),
          subtitle: Text('Lockscreen - HomeScreen - Themes'),
          leading: Icon(Icons.wallpaper_rounded, color: Colors.teal),
        ),
        ListTile(
          onTap: () {},
          title: Text('Sounds and Vibration'),
          subtitle: Text('Wi-Fi - Bluetooth - SIM manager'),
          leading: Icon(Icons.record_voice_over, color: Colors.teal),
        ),
        ListTile(
          onTap: () {},
          title: Text('Security'),
          subtitle: Text('Passwords - Fingerprints - Patterns'),
          leading: Icon(Icons.security, color: Colors.teal),
        ),
      ],
    );
  }
}

class CategorySection extends StatelessWidget {
  CategorySection({super.key});

  List<String> images = [
    '$imagePath/best_seller.png',
    '$imagePath/discount.png',
    '$imagePath/fitness.png',
    '$imagePath/food.png',
    '$imagePath/service.png',
    '$imagePath/sports.png',
  ];
  List<String> labels = [
    'Best Sellers',
    'Discount',
    'Fitness',
    'Food',
    'Services',
    'Sports',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 110,
      // color: Colors.grey.shade300,
      child: ListView.builder(
        itemCount: images.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return Column(
            children: [
              SizedBox(height: 10),
              Container(
                height: 70,
                width: 70,
                decoration: BoxDecoration(
                  image: DecorationImage(image: AssetImage(images[index])),
                ),
              ),
              Text(labels[index]),
            ],
          );
        },
      ),
    );
  }
}

class GridViewSection extends StatelessWidget {
  const GridViewSection({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,

      itemCount: 10,
      physics: NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.65,
      ),
      itemBuilder: (context, index) {
        return ProductItem();
      },
    );
  }
}

class ProductItem extends StatelessWidget {
  const ProductItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(8),
      height: 220,
      width: 160,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,

        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Container(
            height: 180,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/bike.png'),
              ),
            ),
          ),

          Container(
            height: 120,
            width: 160,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'Bike',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Spacer(),
                    Text(
                      '99\$',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 10),
                  ],
                ),
                Text(
                  maxLines: 2,
                  'this is desc of that bike , this is wonderful product , best of maountain advantures and great for overall health ',
                ),
                Row(
                  children: [
                    Spacer(),
                    ...List.generate(4, (index) {
                      return Icon(Icons.star, color: Colors.amber);
                    }),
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

class ListSection2 extends StatelessWidget {
  const ListSection2({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      children: [
        ListTile(
          onTap: () {},
          // trailing: IconButton(
          //   onPressed: () {},
          //   icon: Icon(Icons.delete, color: Colors.red),
          // ),
          leading: Icon(Icons.wifi, color: Colors.teal),
          title: Text('Connections'),
          subtitle: Text('WIFI - Bluetooth - SIM manager'),
        ),
        ListTile(
          onTap: () {},
          leading: Icon(Icons.voicemail, color: Colors.teal),
          title: Text('Sounds and Viprations'),
          subtitle: Text('Sound mode - Ringtone'),
        ),
        ListTile(
          onTap: () {},
          leading: Icon(Icons.wallpaper, color: Colors.teal),
          title: Text('Wallpaper and Style'),
          subtitle: Text('Themes - Wallpapers - Color Palette'),
        ),
        ListTile(
          onTap: () {},
          leading: Icon(Icons.home, color: Colors.teal),
          title: Text('Home Screen'),
          subtitle: Text('Layout - App Icon badges'),
        ),
      ],
    );
  }
}

class CategorySection2 extends StatelessWidget {
  CategorySection2({super.key});
  List<String> images = [
    '$imagePath/best_seller.png',
    '$imagePath/discount.png',
    '$imagePath/fitness.png',
    '$imagePath/food.png',
    '$imagePath/service.png',
    '$imagePath/sports.png',
    '$imagePath/best_seller.png',
    '$imagePath/discount.png',
    '$imagePath/fitness.png',
    '$imagePath/food.png',
    '$imagePath/service.png',
    '$imagePath/sports.png',
  ];

  List<String> categories = [
    'best Seller',
    'Discount',
    'Fitness',
    'Food',
    'Service',
    'Sports',
    'best Seller',
    'Discount',
    'Fitness',
    'Food',
    'Service',
    'Sports',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,

      margin: EdgeInsets.all(16),
      child: ListView.builder(
        shrinkWrap: true,

        itemCount: images.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {},
            child: Container(
              margin: EdgeInsets.all(4),
              child: Column(
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      image: DecorationImage(image: AssetImage(images[index])),
                      borderRadius: BorderRadius.circular(40),
                    ),
                  ),
                  Text(categories[index]),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
