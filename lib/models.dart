// ── models.dart ──────────────────────────────────────────────────────────────
// Plain data classes (no logic, no state) used across the whole feature.

class Category {
  final String name;
  final String emoji;
  const Category({required this.name, required this.emoji});
}

class Review {
  final String text;
  final int stars;
  final String author;
  const Review({required this.text, required this.stars, required this.author});
}

class Offer {
  final String label;
  final String badge;
  final String minSpend;
  const Offer({required this.label, required this.badge, required this.minSpend});
}

class Product {
  final String name;
  final String price;
  final String details;
  final String? lowStock;
  final String imageEmoji;

  const Product({
    required this.name,
    required this.price,
    required this.details,
    this.lowStock,
    required this.imageEmoji,
  });
}

// ── Static seed data ─────────────────────────────────────────────────────────

const List<Category> kCategories = [
  Category(name: 'Membership\nCards', emoji: '💳'),
  Category(name: 'Home &\nLifestyle', emoji: '🪑'),
  Category(name: 'Office\nSupplies', emoji: '✏️'),
  Category(name: 'Household\nGoods', emoji: '🧹'),
  Category(name: 'Fashion', emoji: '👗'),
  Category(name: 'Electronics', emoji: '🎧'),
  Category(name: 'Snacks', emoji: '🍟'),
  Category(name: 'Beauty &\nCosmeti...', emoji: '💄'),
  Category(name: 'Personal\nCare', emoji: '🧴'),
  Category(name: 'Skincare', emoji: '🧖'),
  Category(name: 'Bakery\n& Pastry', emoji: '🥐'),
  Category(name: 'Beverages', emoji: '🥤'),
  Category(name: 'Instant\nFood', emoji: '🍜'),
  Category(name: 'Health &\nMedicine', emoji: '💊'),
  Category(name: 'Ready-to-\nEat', emoji: '🍱'),
  Category(name: 'Pantry\nSupplies', emoji: '🥫'),
];

// Categories shown on the main Home page (first 11 + See All)
const List<Category> kHomeCategories = [
  Category(name: 'Membership\nCards', emoji: '💳'),
  Category(name: 'Home &\nLifestyle', emoji: '🪑'),
  Category(name: 'Office\nSupplies', emoji: '✏️'),
  Category(name: 'Household\nGoods', emoji: '🧹'),
  Category(name: 'Fashion', emoji: '👗'),
  Category(name: 'Electronics', emoji: '🎧'),
  Category(name: 'Snacks', emoji: '🍟'),
  Category(name: 'Beauty &\nCosmeti...', emoji: '💄'),
  Category(name: 'Personal\nCare', emoji: '🧴'),
  Category(name: 'Skincare', emoji: '🧖'),
  Category(name: 'Bakery\n& Pastry', emoji: '🥐'),
  Category(name: 'See All', emoji: '→'),
];

const List<Review> kReviews = [
  Review(
    text:
        'ชอบที่มีบริการท่องของขวัญมากๆเลย ใส่โจมาก ท่อตาม note และห่อเรียบหรูสมกับเป็น MUJI มากๆเลย',
    stars: 5,
    author: 'ไข่ต้ม',
  ),
  Review(
    text: 'สินค้าครบ ส่งเร็ว บรรจุภัณฑ์ดีมาก แนะนำเลยครับ',
    stars: 5,
    author: 'ป๋องแป๋ง',
  ),
  Review(
    text: 'ของดีมีคุณภาพ ราคาเหมาะสม ส่งไวมากค่ะ จะสั่งซื้ออีกแน่นอน',
    stars: 5,
    author: 'แมวเหมียว',
  ),
];

const List<Offer> kOffers = [
  Offer(label: '10% off', badge: 'MEGA', minSpend: 'Min. spend ฿450'),
  Offer(label: '8% off', badge: 'SAVE', minSpend: 'Min. spend ฿250'),
];

const List<Product> kProducts = [
  Product(
    name: 'POLYETHYLENE PETIT TUBE L',
    price: '49',
    details: '1 per pack',
    imageEmoji: '🧴',
  ),
  Product(
    name: 'POLYETHYLENE PETIT BOTTLE 30ML',
    price: '59',
    details: '1 per pack',
    imageEmoji: '🧴',
  ),
  Product(
    name: 'REFILL SMOOTH GEL INK BALLPOINT PEN',
    price: '25',
    details: '1 per pack',
    lowStock: 'Low in stock',
    imageEmoji: '🖊️',
  ),
  Product(
    name: 'Peanuts Chocolate Muji Brand 219g',
    price: '139',
    details: '1 per pack',
    imageEmoji: '🥜',
  ),
  Product(
    name: 'Aromatic Candle',
    price: '189',
    details: '1 per pack',
    imageEmoji: '🕯️',
  ),
  Product(
    name: 'Cotton Pads',
    price: '79',
    details: '1 per pack',
    lowStock: 'Low in stock',
    imageEmoji: '🧷',
  ),
];