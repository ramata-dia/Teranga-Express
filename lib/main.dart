import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:animations/animations.dart';

// Imports pour le système de panier
import 'cart_models.dart';
import 'cart_service.dart';
import 'cart_page.dart';
import 'checkout_page.dart';

// Imports des autres pages (à garder de votre code original)
import 'achat_vente_page.dart';
import 'repas_page.dart';
import 'livraison_page.dart';
import 'courses_page.dart';
import 'supermarches_page.dart';
import 'lieux_page.dart';
import 'navigateur_page.dart';
import 'cargo_page.dart';
import 'package:myresgister/pages/ride_booking_page.dart';
import 'package:myresgister/pages/driver_tracking_page.dart';
import 'package:myresgister/pages/transport_selection_page.dart';

void main() {
  runApp(
    const MaterialApp(debugShowCheckedModeBanner: false, home: WelcomeScreen()),
  );
}

// ============================================================================
// MODÈLE PRODUIT (gardé de votre code original)
// ============================================================================

class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final String category;
  final double rating;
  final int reviews;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.category,
    this.rating = 4.5,
    this.reviews = 0,
  });
}

class ProductData {
  static List<Product> getProducts() {
    return [
      Product(
        id: '7',
        name: 'Produits SkinCare',
        description: 'Produits SkinCare Lait de Corps tres unifiant, 512GB',
        price: 850000,
        imageUrl: 'assets/images/skincare2.jpg',
        category: 'Électronique',
        rating: 4.7,
        reviews: 98,
      ),
      Product(
        id: '8',
        name: 'Produits SkinCare',
        description: 'Produits SkinCare Lait de Corps tres unifiant, 512GB',
        price: 850000,
        imageUrl: 'assets/images/skincare1.jpg',
        category: 'Électronique',
        rating: 4.8,
        reviews: 289,
      ),
      Product(
        id: '9',
        name: 'Produit Cosmetique',
        description: 'Produit Cosmetique Lait de Corps tres unifiant',
        price: 750000,
        imageUrl: 'assets/images/image6.jpg',
        category: 'Électronique',
        rating: 4.9,
        reviews: 145,
      ),
      Product(
        id: '10',
        name: 'Produit Cosmetique',
        description: 'Produit Cosmetique Lait de Corps tres unifiant',
        price: 750000,
        imageUrl: 'assets/images/image5.jpg',
        category: 'Électronique',
        rating: 4.7,
        reviews: 98,
      ),
      Product(
        id: '11',
        name: 'Lait Naturel',
        description: 'Lait Naturel de Corps, a base de Karité',
        price: 650000,
        imageUrl: 'assets/images/lait.png',
        category: 'Électronique',
        rating: 4.8,
        reviews: 176,
      ),
      Product(
        id: '12',
        name: 'Réfrigérateur Samsung 400L',
        description: 'Réfrigérateur double porte, classe A++',
        price: 450000,
        imageUrl: 'assets/images/frigo_samsung.jpg',
        category: 'Électronique',
        rating: 4.7,
        reviews: 234,
      ),
      Product(
        id: '13',
        name: 'Cuisinière à Gaz LG 4 Feux',
        description: 'Cuisinière avec four à gaz, 4 brûleurs',
        price: 185000,
        imageUrl: 'assets/images/cuisiniere_gaz.jpg',
        category: 'Électronique',
        rating: 4.5,
        reviews: 167,
      ),
      Product(
        id: '14',
        name: 'Climatiseur Split Midea 12000 BTU',
        description: 'Climatiseur inverter, silencieux',
        price: 320000,
        imageUrl: 'assets/images/climatiseur.jpg',
        category: 'Électronique',
        rating: 4.6,
        reviews: 189,
      ),
      Product(
        id: '15',
        name: 'Machine à Laver Samsung 8Kg',
        description: 'Lave-linge automatique, 14 programmes',
        price: 280000,
        imageUrl: 'assets/images/machine_laver.jpg',
        category: 'Électronique',
        rating: 4.8,
        reviews: 312,
      ),
      Product(
        id: '16',
        name: 'Micro-ondes Sharp 25L',
        description: 'Four micro-ondes grill, 900W',
        price: 65000,
        imageUrl: 'assets/images/micro_ondes.jpg',
        category: 'Électronique',
        rating: 4.4,
        reviews: 145,
      ),
      Product(
        id: '17',
        name: 'Congélateur Vertical Hisense 200L',
        description: 'Congélateur avec 6 tiroirs, No Frost',
        price: 295000,
        imageUrl: 'assets/images/congelateur.jpg',
        category: 'Électronique',
        rating: 4.5,
        reviews: 98,
      ),
      Product(
        id: '18',
        name: 'Lave-vaisselle Bosch 12 Couverts',
        description: 'Lave-vaisselle encastrable, A++',
        price: 385000,
        imageUrl: 'assets/images/lave_vaisselle.jpg',
        category: 'Électronique',
        rating: 4.7,
        reviews: 156,
      ),
    ];
  }
}

// ============================================================================
// ÉCRAN D'ACCUEIL AVEC BADGE PANIER
// ============================================================================

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({Key? key}) : super(key: key);

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  final CartService _cartService = CartService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Text(
              "TERANGA",
              style: TextStyle(
                color: Color(0xFF2D7A3E),
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(width: 6),
            Text(
              "EXPRESS",
              style: TextStyle(
                color: Colors.orange,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 2,
        iconTheme: const IconThemeData(color: Color(0xFF2D7A3E)),
        actions: [
          // Badge du panier avec compteur
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                color: const Color(0xFF2D7A3E),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const CartPage()),
                  ).then((_) => setState(() {}));
                },
              ),
              if (_cartService.cart.totalItems > 0)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 16,
                      minHeight: 16,
                    ),
                    child: Text(
                      '${_cartService.cart.totalItems}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.menu),
            color: const Color(0xFF2D7A3E),
            onPressed: () {},
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              _mainServices(context),
              const SizedBox(height: 24),
              _featuredProducts(context),
              const SizedBox(height: 24),
              _secondaryServices(context),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _mainServices(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.85,
        children: [
          _animatedServiceCard(
            context,
            "Achat & Vente",
            "assets/images/image1.jpg",
            Colors.orange,
            const AchatVentePage(),
          ),
          _animatedServiceCard(
            context,
            "Repas",
            "assets/images/image2.jpg",
            Colors.red,
            RepasPage(),
          ),
          _animatedServiceCard(
            context,
            "Livraison",
            "assets/images/image3.jpg",
            Colors.green,
            RideBookingPage(),
          ),
          _animatedServiceCard(
            context,
            "Courses",
            "assets/images/image4.jpg",
            Colors.pink,
            CoursesPage(),
          ),
        ],
      ),
    );
  }

  Widget _featuredProducts(BuildContext context) {
    final products = ProductData.getProducts();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Produits Populaires',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const ProductListPage(category: 'Tous'),
                    ),
                  ).then((_) => setState(() {}));
                },
                child: const Text('Voir tout'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 240,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: products.length,
            itemBuilder: (context, index) {
              return _productCard(context, products[index]);
            },
          ),
        ),
      ],
    );
  }

  Widget _productCard(BuildContext context, Product product) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetailPage(product: product),
          ),
        ).then((_) => setState(() {}));
      },
      child: Container(
        width: 160,
        margin: const EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(12),
              ),
              child: Image.asset(
                product.imageUrl,
                height: 120,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 120,
                    color: Colors.grey.shade300,
                    child: const Icon(Icons.image, size: 50),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.orange, size: 14),
                      const SizedBox(width: 4),
                      Text(
                        '${product.rating}',
                        style: const TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${product.price} F CFA',
                    style: const TextStyle(
                      color: Color(0xFF2D7A3E),
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _secondaryServices(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _animatedSmallCard(
            context,
            "Supermarchés",
            Icons.storefront_outlined,
            Colors.orange,
            const ProductListPage(category: 'Supermarché'),
          ),
          _animatedSmallCard(
            context,
            "Lieux",
            Icons.location_on,
            Colors.green,
            const LieuxPage(),
          ),
          _animatedSmallCard(
            context,
            "Navigateur",
            Icons.navigation,
            Colors.blue,
            const NavigateurPage(),
          ),
          _animatedSmallCard(
            context,
            "Cargo",
            Icons.local_shipping,
            Colors.red,
            const CargoPage(),
          ),
        ],
      ),
    );
  }

  Widget _animatedServiceCard(
    BuildContext context,
    String title,
    String imageUrl,
    Color color,
    Widget page,
  ) {
    return OpenContainer(
      closedElevation: 0,
      closedColor: Colors.transparent,
      openColor: Colors.transparent,
      transitionDuration: const Duration(milliseconds: 500),
      closedBuilder: (context, action) => Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            children: [
              Image.asset(
                imageUrl,
                height: double.infinity,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: color.withOpacity(0.2),
                    child: Icon(Icons.image, size: 60, color: color),
                  );
                },
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Colors.black.withOpacity(0.7)],
                  ),
                ),
              ),
              Positioned(
                bottom: 12,
                left: 12,
                right: 12,
                child: Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    shadows: [
                      Shadow(
                        color: Colors.black,
                        offset: Offset(0, 1),
                        blurRadius: 4,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      openBuilder: (context, action) => page,
    );
  }

  Widget _animatedSmallCard(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    Widget page,
  ) {
    return OpenContainer(
      closedElevation: 0,
      closedColor: Colors.transparent,
      openColor: Colors.transparent,
      transitionDuration: const Duration(milliseconds: 500),
      closedBuilder: (context, action) => Column(
        children: [
          Container(
            height: 64,
            width: 64,
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: color, size: 30),
          ),
          const SizedBox(height: 6),
          SizedBox(
            width: 70,
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 12),
            ),
          ),
        ],
      ),
      openBuilder: (context, action) => page,
    );
  }
}

class ProductListPage extends StatefulWidget {
  final String category;
  const ProductListPage({Key? key, required this.category}) : super(key: key);

  @override
  State<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends State<ProductListPage> {
  final CartService _cartService = CartService();

  @override
  Widget build(BuildContext context) {
    final products = widget.category == 'Tous'
        ? ProductData.getProducts()
        : ProductData.getProducts()
              .where((p) => p.category == widget.category)
              .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.category),
        backgroundColor: const Color(0xFF2D7A3E),
        foregroundColor: Colors.white,
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const CartPage()),
                  ).then((_) => setState(() {}));
                },
              ),
              if (_cartService.cart.totalItems > 0)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 16,
                      minHeight: 16,
                    ),
                    child: Text(
                      '${_cartService.cart.totalItems}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.75,
        ),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProductDetailPage(product: product),
                ),
              ).then((_) => setState(() {}));
            },
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(12),
                    ),
                    child: Image.asset(
                      product.imageUrl,
                      height: 140,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          height: 140,
                          color: Colors.grey.shade300,
                          child: const Icon(Icons.image, size: 50),
                        );
                      },
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            product.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const Spacer(),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '${product.price} F',
                                style: const TextStyle(
                                  color: Color(0xFF2D7A3E),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.star,
                                    color: Colors.orange,
                                    size: 14,
                                  ),
                                  Text(
                                    ' ${product.rating}',
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class ProductDetailPage extends StatefulWidget {
  final Product product;
  const ProductDetailPage({Key? key, required this.product}) : super(key: key);

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  final CartService _cartService = CartService();

  void _addToCart() {
    setState(() {
      _cartService.cart.addItem(widget.product);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Produit ajouté au panier'),
        duration: const Duration(seconds: 2),
        action: SnackBarAction(
          label: 'VOIR',
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const CartPage()),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            backgroundColor: const Color(0xFF2D7A3E),
            actions: [
              Stack(
                children: [
                  IconButton(
                    icon: const Icon(Icons.shopping_cart),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const CartPage(),
                        ),
                      ).then((_) => setState(() {}));
                    },
                  ),
                  if (_cartService.cart.totalItems > 0)
                    Positioned(
                      right: 8,
                      top: 8,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 16,
                          minHeight: 16,
                        ),
                        child: Text(
                          '${_cartService.cart.totalItems}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                ],
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Image.asset(
                widget.product.imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey.shade300,
                    child: const Icon(Icons.image, size: 100),
                  );
                },
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          widget.product.name,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.orange.shade50,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.star,
                              color: Colors.orange,
                              size: 20,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '${widget.product.rating}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${widget.product.reviews} avis',
                    style: TextStyle(color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2D7A3E).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        const Text(
                          'Prix: ',
                          style: TextStyle(fontSize: 18, color: Colors.black87),
                        ),
                        Text(
                          '${widget.product.price} F CFA',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF2D7A3E),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Description',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    widget.product.description,
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.5,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.delivery_dining,
                              color: Color(0xFF2D7A3E),
                            ),
                            SizedBox(width: 12),
                            Text(
                              'Livraison en 30 minutes',
                              style: TextStyle(fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                        SizedBox(height: 12),
                        Row(
                          children: [
                            Icon(Icons.check_circle, color: Color(0xFF2D7A3E)),
                            SizedBox(width: 12),
                            Text(
                              'Produit frais et de qualité',
                              style: TextStyle(fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomSheet: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: SafeArea(
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.favorite_border),
                  label: const Text('Favoris'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    side: const BorderSide(color: Color(0xFF2D7A3E)),
                    foregroundColor: const Color(0xFF2D7A3E),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: ElevatedButton.icon(
                  onPressed: _addToCart,
                  icon: const Icon(Icons.add_shopping_cart),
                  label: const Text('Ajouter au panier'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2D7A3E),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
