import 'package:flutter/material.dart';
import 'package:fooderlich/widgets/circle_image.dart';

class Card2 extends StatelessWidget {
  const Card2({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.all(16),
        constraints: const BoxConstraints.expand(width: 350, height: 450),
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/holla.jpg'),
            fit: BoxFit.cover,
          ),
          borderRadius: BorderRadius.all(Radius.circular(10.0)),
        ),
        child: Stack(
          children: [
            const Positioned(
              top: 10,
              left: 10,
              right: 10,
              child: AuthorCard(
                authorName: 'somkia ubita',
                title: 'Breakfast waffle',
                imageProvider: AssetImage('assets/images/profile.jpg'),
              ),
            ),
            // คำว่า Breakfast waffle (แนวตั้ง)
            Positioned(
              bottom: 30,
              left: 16,
              child: RotatedBox(
                quarterTurns: 3,
                child: Text(
                  'Breakfast waffle',
                  style: Theme.of(context).textTheme.displayLarge?.copyWith(
                    color: const Color.fromARGB(221, 255, 255, 255),
                    fontSize: 20, // ปรับขนาดให้ใหญ่ตามดีไซน์
                  ),
                ),
              ),
            ),
            // คำว่า Recipe (ล่างขวา)
            Positioned(
              bottom: 16,
              right: 16,
              child: Text(
                'Recipe',
                style: Theme.of(context).textTheme.displayLarge?.copyWith(
                  color: const Color.fromARGB(221, 255, 255, 255),
                  fontSize: 25, // ปรับขนาดให้เหมาะสม
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// แยก Widget AuthorCard เป็น StatefulWidget เพื่อจัดการสถานะการกดหัวใจ
class AuthorCard extends StatefulWidget {
  final String authorName;
  final String title;
  final ImageProvider imageProvider;
 
  const AuthorCard({
    super.key,
    required this.authorName,
    required this.title,
    required this.imageProvider,
  });

  @override
  State<AuthorCard> createState() => _AuthorCardState();
}
 
class _AuthorCardState extends State<AuthorCard> {
  // สร้างตัวแปรเก็บสถานะการกด Favorite
  bool _isFavorited = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // กลุ่มด้านขวา: ไอคอนหัวใจที่เปลี่ยนสถานะได้
            Row(
              children: [
                CircleImage(
                  imageProvider: widget.imageProvider,
                  radius: 25,
                  borderWidth: 2,
                  borderColor: Colors.white,
                ),
                const SizedBox(width: 4),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      widget.authorName,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      widget.title,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            // ฝั่งขวา: ปุ่มหัวใจ
            IconButton(
              icon: Icon(
                _isFavorited ? Icons.favorite : Icons.favorite_border,
              ),
              iconSize: 30,
              color: _isFavorited ? Colors.red : Colors.white,
              onPressed: () {
                setState(() {
                  _isFavorited = !_isFavorited;
                });
              },
            ),
          ],
      ),
    );
  } 
}