

#create book store or library

class Book:
    def __init__(self, name, author, isbn):
        self.name = name
        self.author = author
        self.isbn = isbn
        
    def greet(self):
        print("Hello my name is " + self.name)
        print(self.author)
        print(self.isbn)

class Library:
      def __init__(self,books=None):
          self.books=books if books is not None else []
          
      def add_book(self,book):
          self.books.append(book)
      
      def get_books(self):
        return self.books

      def find_by_name(self, name):
        for book in self.books:
            if book.name.lower() == name.lower():
                return book
        return None

      def find_by_isbn(self, isbn):
        for book in self.books:
            if book.isbn == isbn:
                return book
        return None
          
p1 = Book("srinivas story", "srinivas", 123456)
p2 = Book("svav", "svav author", 12345678)

books = [p1,p2]

my_library=Library(books)

'''all_books = my_Library.get_books()
found_book = my_Library.find_by_name("srinivas story")
found_by_id = my_Library.find_by_isbn(12345678)'''


# 1. Check get_books()
print("--- All Books ---")
all_books = my_library.get_books()
for book in all_books:
    print(book.name, "-", book.author, "-", book.isbn)

# 2. Check find_by_name()
print("\n--- Find by Name ---")
book_by_name = my_library.find_by_name("srinivas story")
if book_by_name:
    book_by_name.greet()
else:
    print("Book not found")

# 3. Check find_by_isbn()
print("\n--- Find by ISBN ---")
book_by_isbn = my_library.find_by_isbn(12345678)
if book_by_isbn:
    print(f"Found: {book_by_isbn.name} by {book_by_isbn.author}")
else:
    print("ISBN not found")









