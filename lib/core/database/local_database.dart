import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../../auth/login/domain/entities/login_entity.dart';
import '../../shopping/domain/entities/cart_item.dart';
import '../../home/domain/entities/item_entity.dart';

class LocalDatabase {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  _initDatabase() async {
    String path = join(await getDatabasesPath(), 'user_database.db');
    return await openDatabase(
      path,
      version: 3,
      onCreate: (db, version) async {
        await _createUsersTable(db);
        await _createCartTable(db);
        await _createFavoritesTable(db);
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await _createCartTable(db);
        }
        if (oldVersion < 3) {
          await _createFavoritesTable(db);
        }
      },
    );
  }

  Future<void> _createUsersTable(Database db) async {
    await db.execute('''
      CREATE TABLE users (
        clinetID INTEGER PRIMARY KEY,
        userName TEXT,
        token TEXT,
        needOtpVerfiy INTEGER
      )
    ''');
  }

  Future<void> _createCartTable(Database db) async {
    await db.execute('''
      CREATE TABLE cart (
        id INTEGER PRIMARY KEY,
        arabicName TEXT,
        englishName TEXT,
        price REAL,
        imagePath TEXT,
        arabicDescription TEXT,
        englishDescription TEXT,
        sectionId INTEGER,
        quantity INTEGER
      )
    ''');
  }

  Future<void> _createFavoritesTable(Database db) async {
    await db.execute('''
      CREATE TABLE favorites (
        id INTEGER PRIMARY KEY,
        arabicName TEXT,
        englishName TEXT,
        price REAL,
        imagePath TEXT,
        arabicDescription TEXT,
        englishDescription TEXT,
        sectionId INTEGER
      )
    ''');
  }

  // --- User Methods ---
  Future<void> saveUser(LoginDataEntity user) async {
    final db = await database;
    await db.insert(
      'users',
      {
        'clinetID': user.clinetID,
        'userName': user.userName,
        'token': user.token,
        'needOtpVerfiy': (user.needOtpVerfiy ?? false) ? 1 : 0,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<LoginDataEntity?> getUser() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('users');
    if (maps.isNotEmpty) {
      return LoginDataEntity(
        clinetID: maps[0]['clinetID'],
        userName: maps[0]['userName'],
        token: maps[0]['token'],
        needOtpVerfiy: maps[0]['needOtpVerfiy'] == 1,
      );
    }
    return null;
  }

  Future<void> deleteUser() async {
    final db = await database;
    await db.delete('users');
  }

  // --- Cart Methods ---
  Future<void> insertCartItem(CartItem cartItem) async {
    final db = await database;
    await db.insert(
      'cart',
      {
        'id': cartItem.item.id,
        'arabicName': cartItem.item.arabicName,
        'englishName': cartItem.item.englishName,
        'price': cartItem.item.price,
        'imagePath': cartItem.item.imagePath,
        'arabicDescription': cartItem.item.arabicDescription,
        'englishDescription': cartItem.item.englishDescription,
        'sectionId': cartItem.item.sectionId,
        'quantity': cartItem.quantity,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<CartItem>> getCartItems() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('cart');
    return List.generate(maps.length, (i) {
      return CartItem(
        item: ItemEntity(
          id: maps[i]['id'],
          arabicName: maps[i]['arabicName'],
          englishName: maps[i]['englishName'],
          price: maps[i]['price'],
          imagePath: maps[i]['imagePath'],
          arabicDescription: maps[i]['arabicDescription'],
          englishDescription: maps[i]['englishDescription'],
          sectionId: maps[i]['sectionId'],
        ),
        quantity: maps[i]['quantity'],
      );
    });
  }

  Future<void> updateCartItemQuantity(num id, int quantity) async {
    final db = await database;
    await db.update(
      'cart',
      {'quantity': quantity},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<void> deleteCartItem(num id) async {
    final db = await database;
    await db.delete(
      'cart',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<void> clearCart() async {
    final db = await database;
    await db.delete('cart');
  }

  // --- Favorites Methods ---
  Future<void> insertFavorite(ItemEntity item) async {
    final db = await database;
    await db.insert(
      'favorites',
      {
        'id': item.id,
        'arabicName': item.arabicName,
        'englishName': item.englishName,
        'price': item.price,
        'imagePath': item.imagePath,
        'arabicDescription': item.arabicDescription,
        'englishDescription': item.englishDescription,
        'sectionId': item.sectionId,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> deleteFavorite(num id) async {
    final db = await database;
    await db.delete('favorites', where: 'id = ?', whereArgs: [id]);
  }

  Future<List<ItemEntity>> getFavorites() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('favorites');
    return List.generate(maps.length, (i) {
      return ItemEntity(
        id: maps[i]['id'],
        arabicName: maps[i]['arabicName'],
        englishName: maps[i]['englishName'],
        price: maps[i]['price'],
        imagePath: maps[i]['imagePath'],
        arabicDescription: maps[i]['arabicDescription'],
        englishDescription: maps[i]['englishDescription'],
        sectionId: maps[i]['sectionId'],
      );
    });
  }

  Future<bool> isFavorite(num id) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('favorites', where: 'id = ?', whereArgs: [id]);
    return maps.isNotEmpty;
  }
}
