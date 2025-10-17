// lib/screen/friend_screen.dart
import 'package:flutter/material.dart';
import '../models/friend.dart';

class FriendScreen extends StatelessWidget {
  FriendScreen({super.key});

  // List เพื่อน (ลบ const ออกแล้ว)
  final List<Friend> friends = [
    Friend(
      name: "Mark Sirirot",
      nickname: "มาร์ก",
      age: 21,
      birthplace: "กรุงเทพฯ",
      favoriteFood: "ส้มตำ",
      favoriteActivity: "เล่นเกม, ดูหนัง, ฟังเพลง",
      imageUrl: "https://scontent.fkdt3-1.fna.fbcdn.net/v/t39.30808-6/502997847_1740294020176578_5442384718389726080_n.jpg?_nc_cat=105&ccb=1-7&_nc_sid=6ee11a&_nc_ohc=0nTNba3h-i8Q7kNvwGhfwqY&_nc_oc=Adk7sTn9kubelheD8z_Nt2DfhbEZ-eMOkWUH6MYfSh8csGZ8zLKK906XI8_methAQ6k&_nc_zt=23&_nc_ht=scontent.fkdt3-1.fna&_nc_gid=h_0f0oyeZl-aR9kbkzruVg&oh=00_AfeiEvu0Y6diidvc6RWoBpcE7NTuZm5pjvLBWGUEN_biJQ&oe=68F6DA87",
    ),
    Friend(
      name: "Somchai Sukjai",
      nickname: "นิว",
      age: 26,
      birthplace: "เชียงใหม่",
      favoriteFood: "ข้าวมันไก่",
      favoriteActivity: "ฟุตบอล, ดูซีรีส์",
      imageUrl: "https://scontent.fkdt3-1.fna.fbcdn.net/v/t39.30808-6/499829607_1735261180679862_2385433869755519299_n.jpg?_nc_cat=100&ccb=1-7&_nc_sid=a5f93a&_nc_ohc=vZtfQce2CYAQ7kNvwHUpnbm&_nc_oc=Adk2HgHyKyNd5vgp5pNE1dYJFc50hxfvtVQpCuZVBnFFKgXhbOvw-Zp6lXbSzJD_GvY&_nc_zt=23&_nc_ht=scontent.fkdt3-1.fna&_nc_gid=AyEvTak3lMGMotOeEhs6_A&oh=00_Afd9R6qlafM7QbwZxsDQLgDV4NmP9vOebudHcVYsXtSaLg&oe=68F6E014",
    ),
    Friend(
      name: "Somsri Sae",
      nickname: "เต้",
      age: 24,
      birthplace: "ภูเก็ต",
      favoriteFood: "พิซซ่า",
      favoriteActivity: "ว่ายน้ำ, ฟังเพลง",
      imageUrl: "https://scontent.fkdt3-1.fna.fbcdn.net/v/t39.30808-6/499935491_1735259137346733_7849813196097126277_n.jpg?_nc_cat=107&ccb=1-7&_nc_sid=a5f93a&_nc_ohc=uFUoB79fHOkQ7kNvwF7vbH2&_nc_oc=AdmM1LP32V9UUwymA-U65NkHLJ_NynZaUbHU80tSDJGR7rR8rVJigd4XOpGVjDlFQTo&_nc_zt=23&_nc_ht=scontent.fkdt3-1.fna&_nc_gid=hlRsP4xMpZ7HSsj2Qqgl2g&oh=00_Afe1W2bJFpbkkchNUx1JC-IJ_bKUWwn5LoxRn-j3zouMfg&oe=68F6D757",
    ),
    Friend(
      name: "Pimchanok Phum",
      nickname: "พี",
      age: 23,
      birthplace: "ขอนแก่น",
      favoriteFood: "ขนมหวาน",
      favoriteActivity: "วาดรูป, ฟังเพลง",
      imageUrl: "https://scontent.fkdt3-1.fna.fbcdn.net/v/t39.30808-6/490429010_1704821513723829_391673291182896491_n.jpg?_nc_cat=102&ccb=1-7&_nc_sid=a5f93a&_nc_ohc=HcdMdtZi3hIQ7kNvwEyt1WO&_nc_oc=AdnQNtR1Ok8OybLP1CFdGl9Zot1UPfxEfUICCHtE3Bcb3jLtxNHtswbs6kllIZRhcKA&_nc_zt=23&_nc_ht=scontent.fkdt3-1.fna&_nc_gid=qRenYGPTYzYobZ63QQ4-1w&oh=00_AfdT06rb8kBZNUW551MlWcTvAZWHfQYGRNXo5ou6sy_XHQ&oe=68F6E2C2",
    ),
    Friend(
      name: "Nattapong Jai",
      nickname: "ต๋อง",
      age: 27,
      birthplace: "นครราชสีมา",
      favoriteFood: "สเต็ก",
      favoriteActivity: "วิ่ง, เล่นเกม",
      imageUrl: "https://scontent.fkdt3-1.fna.fbcdn.net/v/t39.30808-6/490387367_1704820793723901_1686680427529123825_n.jpg?_nc_cat=102&ccb=1-7&_nc_sid=a5f93a&_nc_ohc=oVAhDtelxAEQ7kNvwG52uyY&_nc_oc=Admt1pwk2Xq9pgm6H3xxcvu8iZvzwWYs5d_UamJobhYiZ3k6nuqw4jOEisgq3YuHEhE&_nc_zt=23&_nc_ht=scontent.fkdt3-1.fna&_nc_gid=3o2WngAJBrFI7kxBkhYIuQ&oh=00_AfcRzltnJ-ZvHOlOO_b816xjwcIMQE4ogpU4tjv1nGOuAA&oe=68F6E55A",
    ),
  ];

  // ฟังก์ชันสลับสีพื้นหลัง
  Color getBackgroundColor(int index) {
    return index % 2 == 0 ? Colors.blue.shade50 : Colors.green.shade50;
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: friends.length,
      itemBuilder: (context, index) {
        final friend = friends[index];
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: getBackgroundColor(index),
            borderRadius: BorderRadius.circular(10),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 4,
                offset: Offset(2, 2),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // ข้อมูลเพื่อน
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      friend.name,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    Text(
                      "Nickname: ${friend.nickname}",
                      style: const TextStyle(fontSize: 16, color: Colors.black54),
                    ),
                    Text(
                      "Age: ${friend.age}",
                      style: const TextStyle(fontSize: 16, color: Colors.black54),
                    ),
                    Text(
                      "Birthplace: ${friend.birthplace}",
                      style: const TextStyle(fontSize: 16, color: Colors.black54),
                    ),
                    Text(
                      "Favorite Food: ${friend.favoriteFood}",
                      style: const TextStyle(fontSize: 16, color: Colors.black54),
                    ),
                    Text(
                      "Favorite Activity: ${friend.favoriteActivity}",
                      style: const TextStyle(fontSize: 16, color: Colors.black54),
                    ),
                  ],
                ),
              ),

              // รูปเพื่อน
              ClipRRect(
                borderRadius: BorderRadius.circular(40),
                child: Image.network(
                  friend.imageUrl,
                  width: 70,
                  height: 70,
                  fit: BoxFit.cover,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
