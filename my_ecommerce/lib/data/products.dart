
import '../models/product.dart';

// All product categories
const allCategory = 'All';

// Available categories
const categoryKeys = [
  allCategory,
  'festival',
  'electronics',
  'home',
];

// Product list
const dummyProducts = <Product>[
  Product(
    id: 'p1',
    name: 'Festive Pooja Thali',
    price: 899,
    image: 'assets/images/thali.png',
    category: 'home',
  ),

  Product(
    id: 'p2',
    name: 'Embroidered Juttis',
    price: 1500,
    image: 'assets/images/juttis.png',
    category: 'festival',
  ),

  Product(
    id: 'p3',
    name: 'Classic Sneakers',
    price: 2499,
    image: 'assets/images/sneakers.png',
    category: 'festival',
  ),

  Product(
    id: 'p4',
    name: 'Bluetooth Speaker',
    price: 1299,
    image: 'assets/images/speaker.png',
    category: 'electronics',
  ),

  Product(
    id: 'p5',
    name: 'Wireless Headphones',
    price: 1999,
    image: 'assets/images/headphones.png',
    category: 'electronics',
  ),

  Product(
    id: 'p6',
    name: 'Wired Earphones',
    price: 399,
    image: 'assets/images/earphones.png',
    category: 'electronics',
  ),

  Product(
    id: 'p7',
    name: 'Cotton Kurti',
    price: 749,
    image: 'assets/images/kurti.png',
    category: 'festival',
  ),

  Product(
    id: 'p8',
    name: 'Garam Masala Box',
    price: 349,
    image: 'assets/images/masala.png',
    category: 'home',
  ),
];
