import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp: Là widget gốc của ứng dụng, cung cấp các chức năng cơ bản như điều hướng, chủ đề.
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Profile Screen',
      // ThemeData: Định cấu hình chủ đề hình ảnh cho toàn bộ ứng dụng.
      theme: ThemeData(
        primarySwatch: Colors.lightGreen,
      ),
      // home: Màn hình chính sẽ được hiển thị khi ứng dụng khởi động.
      home: const ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Scaffold: Cung cấp cấu trúc bố cục cơ bản cho màn hình (với AppBar, Body, v.v.).
    return Scaffold(
      // AppBar: Thanh ứng dụng hiển thị ở đầu màn hình.
      appBar: AppBar(
        // Text: Widget để hiển thị một chuỗi văn bản.
        title: const Text('Profile'),
      ),
      // Column: Sắp xếp các widget con của nó theo một cột dọc.
      body: Column(
        children: [
          // SizedBox: Một widget có kích thước cụ thể, dùng để tạo khoảng trống hoặc giới hạn kích thước widget con.
          SizedBox(
            height: 200,
            // Stack: Cho phép các widget con xếp chồng lên nhau.
            child: Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                // Container: Một widget đa năng có thể chứa các widget khác, trang trí (màu sắc, hình dạng) và định kích thước.
                Container(
                  height: 150,
                  width: double.infinity,
                  color: Colors.blue, // Ảnh bìa
                ),
                // Positioned: Định vị một widget con bên trong Stack.
                Positioned(
                  top: 100,
                  child: Stack(
                    children: [
                      // Container: Dùng để tạo hình tròn cho avatar với viền và ảnh.
                      Container(
                        width: 100,
                        height: 100,
                        // BoxDecoration: Mô tả cách vẽ một Box (Container), bao gồm viền, bo góc, bóng, ảnh nền.
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                          border: Border.all(color: Colors.white, width: 4),
                          // DecorationImage: Vẽ một hình ảnh bên trong Box.
                          image: const DecorationImage(
                            // AssetImage: Tải hình ảnh từ thư mục assets của dự án.
                            image: AssetImage("images/avatar.webp"),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          height: 30,
                          width: 30,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.blue,
                          ),
                          // Icon: Một widget hiển thị một biểu tượng đồ họa.
                          child: const Icon(
                            Icons.edit,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Nhóm 6',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const Text(
            'Nhom6@gmail.com',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
          const SizedBox(height: 20),
          // Expanded: Mở rộng một widget con của Row, Column, hoặc Flex để nó chiếm không gian còn lại.
          Expanded(
            // Container: Dùng để tạo hộp thông tin với góc được bo tròn và có bóng đổ.
            child: Container(
              padding: const EdgeInsets.all(20),
              margin: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.3),
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                children: [
                  buildProfileRow(Icons.phone, '+1 123 456 7890'),
                  // Divider: Một đường kẻ ngang mỏng để ngăn cách các widget.
                  const Divider(),
                  buildProfileRow(Icons.location_on, 'Quận 5, TP.HCM'),
                  const Divider(),
                  buildProfileRow(Icons.work, 'Software Engineer'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget buildProfileRow(IconData icon, String text) {
    // Padding: Thêm một khoảng trống (đệm) xung quanh widget con của nó.
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      // Row: Sắp xếp các widget con của nó theo một hàng ngang.
      child: Row(
        children: [
          Icon(icon, color: Colors.blue),
          const SizedBox(width: 20),
          // Expanded: Đảm bảo Text chiếm hết không gian còn lại trong Row.
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}
