
import 'package:booknest_exam/controller/home_controller.dart';
import 'package:booknest_exam/model/book_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';


class HomeScreen extends StatelessWidget {
  HomeScreen({super.key, required this.name}) {
    controller.userName.value = name;
  }

  final String name;

  final controller = Get.put(HomeController());

  final Color purple = const Color(0xff6552B8);
  final Color background = const Color(0xffF7F6FA);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,

      body: SafeArea(
        child: Obx(() {
          if (controller.selectedIndex.value == 1) {
            return savedScreen();
          }

          if (controller.selectedIndex.value == 2) {
            return profileScreen();
          }

          return homeContent();
        }),
      ),

      // Bottom Navigation Bar
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          backgroundColor: Colors.white,
          currentIndex: controller.selectedIndex.value,
          selectedItemColor: purple,
          unselectedItemColor: Colors.grey,
          selectedFontSize: 12,
          unselectedFontSize: 12,
          type: BottomNavigationBarType.fixed,

          onTap: (index) {
            controller.selectedIndex.value = index;
          },

          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.bookmark_border),
              activeIcon: Icon(Icons.bookmark),
              label: 'Saved',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }

  // Home Screen Content
  Widget homeContent() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 35),

          // User Name
          Obx(
            () => Text(
              'Hello, ${controller.userName.value}',
              style: GoogleFonts.poppins(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: const Color(0xff20202A),
              ),
            ),
          ),

          const SizedBox(height: 3),

          Text(
            'What will you read today?',
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: Colors.grey,
            ),
          ),

          const SizedBox(height: 24),

          // Search Bar
          TextField(
            onChanged: (value) {
              controller.searchQuery.value = value;
            },
            decoration: InputDecoration(
              hintText: 'Search by title or author',
              hintStyle: GoogleFonts.poppins(
                fontSize: 13,
                color: Colors.grey,
              ),
              prefixIcon: const Icon(
                Icons.search,
                color: Colors.grey,
              ),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.all(14),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: Colors.grey.shade200,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: purple),
              ),
            ),
          ),

          const SizedBox(height: 20),

          Text(
            'Discover Books',
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 15),

          // Dynamic Book List
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return Center(
                  child: CircularProgressIndicator(
                    color: purple,
                  ),
                );
              }

              final books = controller.filteredBooks;

              if (books.isEmpty) {
                return Center(
                  child: Text(
                    'No books found',
                    style: GoogleFonts.poppins(
                      color: Colors.grey,
                    ),
                  ),
                );
              }

              return ListView.builder(
                itemCount: books.length,
                itemBuilder: (context, index) {
                  return bookCard(books[index]);
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  // Reusable Book Card
  Widget bookCard(BookModel book) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Row(
        children: [
          // Book Cover
          ClipRRect(
            borderRadius: BorderRadius.circular(7),
            child: SizedBox(
              height: 95,
              width: 65,
              child: book.image.startsWith('http')
                  ? Image.network(
                      book.image,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) =>
                          const Icon(Icons.menu_book),
                    )
                  : Image.asset(
                      book.image,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) =>
                          const Icon(Icons.menu_book),
                    ),
            ),
          ),

          const SizedBox(width: 14),

          // Book Information
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  book.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xff20202A),
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  book.author,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 5),

                // Rating
                Row(
                  children: [
                    const Icon(
                      Icons.star,
                      color: Color(0xffF5B544),
                      size: 18,
                    ),

                    const SizedBox(width: 5),

                    Text(
                      book.rating.toStringAsFixed(1),
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Bookmark Button
          Obx(() {
            final isSaved =
                controller.savedBookIds.contains(book.id);

            return IconButton(
              onPressed: () {
                controller.toggleBookmark(book.id);
              },
              style: IconButton.styleFrom(
                backgroundColor: isSaved
                    ? const Color(0xffEFEBFA)
                    : Colors.transparent,
              ),
              icon: Icon(
                isSaved
                    ? Icons.bookmark
                    : Icons.bookmark_border,
                color: isSaved ? purple : Colors.grey,
                size: 23,
              ),
            );
          }),
        ],
      ),
    );
  }

  // Saved Books Screen
  Widget savedScreen() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 15),

          Text(
            'Saved Books',
            style: GoogleFonts.poppins(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          Expanded(
            child: Obx(() {
              final books = controller.savedBooks;

              if (books.isEmpty) {
                return Center(
                  child: Text(
                    'No saved books yet',
                    style: GoogleFonts.poppins(
                      color: Colors.grey,
                    ),
                  ),
                );
              }

              return ListView.builder(
                itemCount: books.length,
                itemBuilder: (context, index) {
                  return bookCard(books[index]);
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  // Basic Profile Screen
  Widget profileScreen() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 40,
            backgroundColor: const Color(0xffEFEBFA),
            child: Icon(
              Icons.person_outline,
              size: 45,
              color: purple,
            ),
          ),

          const SizedBox(height: 15),

          Obx(
            () => Text(
              controller.userName.value,
              style: GoogleFonts.poppins(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
