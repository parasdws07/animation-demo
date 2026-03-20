import 'package:animation_demo/constants/text_constants.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(TextConstants.home, style: TextStyle(color: Colors.black)),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ///Animated Welcome
            TweenAnimationBuilder(
              tween: Tween(begin: 0.0, end: 1.0),
              duration: const Duration(milliseconds: 600),
              builder: (context, value, child) {
                return Opacity(
                  opacity: value,
                  child: Transform.translate(
                    offset: Offset(0, 20 * (1 - value)),
                    child: child,
                  ),
                );
              },
              child: const Text(
                TextConstants.welcome,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              TextConstants.dashboard,
              style: TextStyle(color: Colors.black54, fontSize: 16),
            ),

            const SizedBox(height: 30),

            ///Animated Cards
            Row(
              children: [
                Expanded(
                  child: _animatedCard(
                    0,
                    TextConstants.tasks,
                    Icons.task,
                    Colors.blue,
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: _animatedCard(
                    200,
                    TextConstants.messages,
                    Icons.message,
                    Colors.green,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

            Row(
              children: [
                Expanded(
                  child: _animatedCard(
                    400,
                    TextConstants.profile,
                    Icons.person,
                    Colors.orange,
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: _animatedCard(
                    600,
                    TextConstants.settings,
                    Icons.settings,
                    Colors.purple,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            Center(
              child: TweenAnimationBuilder(
                tween: Tween(begin: 0.8, end: 1.0),
                duration: const Duration(milliseconds: 800),
                builder: (context, value, child) {
                  return Transform.scale(scale: value, child: child);
                },
                // child: ElevatedButton(
                //   style: ElevatedButton.styleFrom(
                //     backgroundColor: Colors.pink,
                //     padding: const EdgeInsets.symmetric(
                //       horizontal: 30,
                //       vertical: 12,
                //     ),
                //   ),
                //   // onPressed: () {
                //   //   Navigator.pop(context);
                //   // },
                //   // child: const Text(
                //   //   "Logout",
                //   //   style: TextStyle(color: Colors.white),
                //   // ),
                // ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _animatedCard(int delay, String title, IconData icon, Color color) {
    return TweenAnimationBuilder(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 500 + delay),
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 30 * (1 - value)),
            child: child,
          ),
        );
      },
      child: _buildCard(title, icon, color),
    );
  }

  Widget _buildCard(String title, IconData icon, Color color) {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(20),
      child: Container(
        height: 120,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 30),
            const SizedBox(height: 10),
            Text(title, style: const TextStyle(color: Colors.black)),
          ],
        ),
      ),
    );
  }
}
