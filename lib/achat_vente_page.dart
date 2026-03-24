import 'package:flutter/material.dart';
import 'main.dart';

import 'cart_service.dart';

class AchatVentePage extends StatefulWidget {
  const AchatVentePage({Key? key}) : super(key: key);

  @override
  State<AchatVentePage> createState() => _AchatVentePageState();
}

class _AchatVentePageState extends State<AchatVentePage> {
  final CartService _cartService = CartService();
  String _selectedCategory = 'Tout';
  String _searchQuery = '';

  // Liste complète des produits (depuis votre code existant)
  final List<Product> _allProducts = [
    Product(
      id: '7',
      name: 'Produits SkinCare',
      description: 'Produits SkinCare Lait de Corps très unifiant, 512GB',
      price: 850000,
      imageUrl: 'assets/images/skincare2.jpg',
      category: 'Soins & Beauté',

      rating: 4.7,
    ),
    Product(
      id: '8',
      name: 'Produits SkinCare Premium',
      description:
          'Produits SkinCare Lait de Corps très unifiant, qualité supérieure',
      price: 850000,
      imageUrl: 'assets/images/skincare1.jpg',
      category: 'Soins & Beauté',

      rating: 4.8,
    ),
    Product(
      id: '9',
      name: 'Produit Cosmétique',
      description: 'Produit Cosmétique Lait de Corps très unifiant',
      price: 750000,
      imageUrl: 'assets/images/image6.jpg',
      category: 'Soins & Beauté',

      rating: 4.9,
    ),
    Product(
      id: '10',
      name: 'Produit Cosmétique Luxe',
      description:
          'Produit Cosmétique Lait de Corps très unifiant, formule enrichie',
      price: 750000,
      imageUrl: 'assets/images/image5.jpg',
      category: 'Soins & Beauté',

      rating: 4.7,
    ),
    Product(
      id: '11',
      name: 'Lait Naturel',
      description: 'Lait Naturel de Corps, à base de Karité',
      price: 650000,
      imageUrl: 'assets/images/lait.png',
      category: 'Soins & Beauté',

      rating: 4.8,
    ),
    Product(
      id: '12',
      name: 'Réfrigérateur Samsung 400L',
      description: 'Réfrigérateur double porte, classe A++',
      price: 450000,
      imageUrl: 'assets/images/frigo_samsung.jpg',
      category: 'Électroménager',

      rating: 4.7,
    ),
    Product(
      id: '13',
      name: 'Cuisinière à Gaz LG 4 Feux',
      description: 'Cuisinière avec four à gaz, 4 brûleurs',
      price: 185000,
      imageUrl: 'assets/images/cuisiniere_gaz.jpg',
      category: 'Électroménager',

      rating: 4.5,
    ),
    Product(
      id: '14',
      name: 'Climatiseur Split Midea 12000 BTU',
      description: 'Climatiseur inverter, silencieux',
      price: 320000,
      imageUrl: 'assets/images/climatiseur.jpg',
      category: 'Électroménager',

      rating: 4.6,
    ),
    Product(
      id: '15',
      name: 'Machine à Laver Samsung 8Kg',
      description: 'Lave-linge automatique, 14 programmes',
      price: 280000,
      imageUrl: 'assets/images/machine_laver.jpg',
      category: 'Électroménager',

      rating: 4.8,
    ),
    Product(
      id: '16',
      name: 'Micro-ondes Sharp 25L',
      description: 'Four micro-ondes grill, 900W',
      price: 65000,
      imageUrl: 'assets/images/micro_ondes.jpg',
      category: 'Électroménager',

      rating: 4.4,
    ),
    Product(
      id: '17',
      name: 'Congélateur Vertical Hisense 200L',
      description: 'Congélateur avec 6 tiroirs, No Frost',
      price: 295000,
      imageUrl: 'assets/images/congelateur.jpg',
      category: 'Électroménager',

      rating: 4.5,
    ),
    Product(
      id: '18',
      name: 'Lave-vaisselle Bosch 12 Couverts',
      description: 'Lave-vaisselle encastrable, A++',
      price: 385000,
      imageUrl: 'assets/images/lave_vaisselle.jpg',
      category: 'Électroménager',

      rating: 4.7,
    ),
  ];

  List<String> get _categories {
    final categories = _allProducts.map((p) => p.category).toSet().toList();
    categories.sort();
    categories.insert(0, 'Tout');
    return categories;
  }

  List<Product> get _filteredProducts {
    return _allProducts.where((product) {
      final matchesCategory =
          _selectedCategory == 'Tout' || product.category == _selectedCategory;
      final matchesSearch =
          product.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          product.description.toLowerCase().contains(
            _searchQuery.toLowerCase(),
          );
      return matchesCategory && matchesSearch;
    }).toList();
  }

  void _addToCart(Product product) {
    _cartService.cart.addItem(product);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${product.name} ajouté au panier'),
        duration: const Duration(seconds: 2),
        action: SnackBarAction(
          label: 'Voir',
          onPressed: () {
            Navigator.pushNamed(context, '/cart');
          },
        ),
        backgroundColor: Colors.green,
      ),
    );

    setState(() {}); // Rafraîchir pour mettre à jour le badge panier
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Achat & Vente'),
        backgroundColor: const Color(0xFF2D7A3E),
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          // Badge du panier
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    '/cart',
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
      body: Column(
        children: [
          // Barre de recherche
          Container(
            color: const Color(0xFF2D7A3E),
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: TextField(
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'Rechercher un produit...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
              ),
            ),
          ),

          // Filtres par catégorie
          Container(
            height: 50,
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _categories.length,
              itemBuilder: (context, index) {
                final category = _categories[index];
                final isSelected = category == _selectedCategory;

                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(category),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() {
                        _selectedCategory = category;
                      });
                    },
                    selectedColor: Colors.orange.shade100,
                    checkmarkColor: Colors.orange.shade700,
                    labelStyle: TextStyle(
                      color: isSelected
                          ? Colors.orange.shade700
                          : Colors.grey.shade700,
                      fontWeight: isSelected
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),
                );
              },
            ),
          ),

          // Compteur de produits
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${_filteredProducts.length} produit(s) trouvé(s)',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade600,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                if (_searchQuery.isNotEmpty || _selectedCategory != 'Tout')
                  TextButton.icon(
                    icon: const Icon(Icons.clear, size: 16),
                    label: const Text('Réinitialiser'),
                    onPressed: () {
                      setState(() {
                        _searchQuery = '';
                        _selectedCategory = 'Tout';
                      });
                    },
                  ),
              ],
            ),
          ),

          // Grille de produits
          Expanded(
            child: _filteredProducts.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.search_off,
                          size: 80,
                          color: Colors.grey.shade400,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Aucun produit trouvé',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey.shade600,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Essayez une autre recherche',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade500,
                          ),
                        ),
                      ],
                    ),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.all(16),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.7,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                        ),
                    itemCount: _filteredProducts.length,
                    itemBuilder: (context, index) {
                      final product = _filteredProducts[index];
                      return _buildProductCard(product);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductCard(Product product) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ProductDetailPage(product: product),
            ),
          ).then((_) => setState(() {}));
        },
        borderRadius: BorderRadius.circular(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image du produit
            Expanded(
              flex: 3,
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(12),
                    ),
                    child: Image.asset(
                      product.imageUrl,
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.grey.shade200,
                          child: Center(
                            child: Icon(
                              Icons.shopping_bag,
                              size: 60,
                              color: Colors.grey.shade400,
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  // Badge Catégorie
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.orange.shade700,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        product.category,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Informations du produit
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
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
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(
                              Icons.star,
                              size: 14,
                              color: Colors.orange.shade700,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              product.rating.toString(),
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey.shade600,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    // Prix et bouton Ajouter
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            '${product.price.toStringAsFixed(0)} F',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                              color: Colors.orange.shade700,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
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
  }
}
