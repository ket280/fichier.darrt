class Library {
  // Attributs privés
  String _name;
  List<String> _books;
  int _maxCapacity;

  // Constructeur principal
  Library(this._name, this._books, this._maxCapacity);

  // Constructeur nommé 'empty'
  Library.empty() : _name = "Inconnu", _books = [], _maxCapacity = 10;

  // Getters pour chaque attribut
  String get name => _name;
  List<String> get books => _books;
  int get maxCapacity => _maxCapacity;

  // Getter calculé 'isFull'
  bool get isFull => _books.length >= _maxCapacity;

  // Setter avec validation sur _maxCapacity (> 0)
  set maxCapacity(int value) {
    if (value > 0) {
      _maxCapacity = value;
    } else {
      print("Erreur : La capacité maximale doit être supérieure à 0.");
    }
  }

  // Méthode pour ajouter un livre
  void addBook(String bookName) {
    if (!isFull) {
      _books.add(bookName);
      print("'$bookName' a été ajouté à la bibliothèque.");
    } else {
      print("Impossible d'ajouter '$bookName' : La bibliothèque est pleine !");
    }
  }

  // Méthode pour retirer un livre
  void removeBook(String bookName) {
    if (_books.contains(bookName)) {
      _books.remove(bookName);
      print("'$bookName' a été retiré.");
    } else {
      print("Le livre '$bookName' n'existe pas dans la liste.");
    }
  }

  // Méthode pour lister les livres
  void listBooks() {
    if (_books.isEmpty) {
      print("La bibliothèque '$_name' est actuellement vide.");
    } else {
      print("Livres dans '$_name' :");
      for (var book in _books) {
        print("- $book");
      }
    }
  }
}

void main() {
  // Exemple d'utilisation
  var myLib = Library("Ma Bibliothèque", ["Dart 101"], 2);

  myLib.addBook("Flutter Expert");
  myLib.listBooks();

  print("Est-ce plein ? ${myLib.isFull}");

  // Test de l'ajout quand c'est plein
  myLib.addBook("C++ Basics");
}
