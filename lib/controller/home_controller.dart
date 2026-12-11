
import 'package:booknest_exam/model/book_model.dart';
import 'package:get/get.dart';


class HomeController extends GetxController {
  RxString userName = ''.obs;
  RxString searchQuery = ''.obs;

  RxList<BookModel> books = <BookModel>[].obs;
  RxList<String> savedBookIds = <String>[].obs;

  RxInt selectedIndex = 0.obs;
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    getBooks();
  }

  void getBooks() {
    books.assignAll([
      BookModel(
        id: '1',
        title: 'The Silent Forest',
        author: 'Daniel Brooks',
        image: 'assets/images/book1.png',
        rating: 4.7,
      ),
      BookModel(
        id: '2',
        title: 'The Hidden Forest',
        author: 'Sana Riaz',
        image: 'assets/images/book2.png',
        rating: 4.3,
      ),
      BookModel(
        id: '3',
        title: 'The Golden Forest',
        author: 'Rosa Lin',
        image: 'assets/images/book3.png',
        rating: 5.0,
      ),
      BookModel(
        id: '4',
        title: 'The Last Forest',
        author: 'Arif Nasir',
        image: 'assets/images/book4.png',
        rating: 4.2,
      ),
    ]);
  }

  // Search books by title or author
  List<BookModel> get filteredBooks {
    return books.where((book) {
      final query = searchQuery.value.toLowerCase();

      return book.title.toLowerCase().contains(query) ||
          book.author.toLowerCase().contains(query);
    }).toList();
  }

  // Save or remove a book
  void toggleBookmark(String id) {
    if (savedBookIds.contains(id)) {
      savedBookIds.remove(id);
    } else {
      savedBookIds.add(id);
    }
  }

  // Get saved books
  List<BookModel> get savedBooks {
    return books.where((book) {
      return savedBookIds.contains(book.id);
    }).toList();
  }
}
