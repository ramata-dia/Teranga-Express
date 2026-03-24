import 'package:flutter/material.dart';
import '../model/restaurant_model.dart';
import '../services/restaurant_service.dart';

class RepasPage extends StatefulWidget {
  const RepasPage({Key? key}) : super(key: key);

  @override
  State<RepasPage> createState() => _RepasPageState();
}

class _RepasPageState extends State<RepasPage> {
  final RestaurantService _restaurantService = RestaurantService();
  final TextEditingController _searchController = TextEditingController();

  List<Restaurant> _allRestaurants = [];
  List<Restaurant> _filteredRestaurants = [];

  bool _isLoading = false;
  String? _errorMessage;

  final List<Map<String, String>> _categories = [
    {'label': '🍽️ Tout', 'value': 'all'},
    {'label': '🍕 Pizza', 'value': 'Italienne'},
    {'label': '🍔 Burgers', 'value': 'Fast-Food'},
    {'label': '🍣 Sushi', 'value': 'Japonaise'},
    {'label': '🥗 Salades', 'value': 'Végétarienne'},
    {'label': '🍜 Asiatique', 'value': 'Asiatique'},
  ];

  int _selectedCategory = 0;

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_applyFilters);
    _loadRestaurants();
  }

  /// ✅ Chargement sécurisé (anti-freeze)
  Future<void> _loadRestaurants() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final List<Restaurant> restaurants = _selectedCategory == 0
          ? await _restaurantService.getAllRestaurants()
          : await _restaurantService.getRestaurantsByCuisine(
              _categories[_selectedCategory]['value']!,
            );

      if (!mounted) return;

      setState(() {
        _allRestaurants = restaurants;
        _filteredRestaurants = restaurants;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _errorMessage = 'Erreur lors du chargement des restaurants';
        _isLoading = false;
      });
    }
  }

  void _applyFilters() {
    final query = _searchController.text.toLowerCase();

    if (!mounted) return;

    setState(() {
      _filteredRestaurants = _allRestaurants.where((r) {
        return r.nom.toLowerCase().contains(query) ||
            r.cuisine.toLowerCase().contains(query);
      }).toList();
    });
  }

  @override
  void dispose() {
    _searchController.dispose(); // ✅ important
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: CustomScrollView(
        slivers: [
          _buildAppBar(),
          SliverToBoxAdapter(
            child: Column(
              children: [
                const SizedBox(height: 16),
                _buildCategoriesRow(),
                const SizedBox(height: 24),
              ],
            ),
          ),
          _buildRestaurantsList(),
          const SliverToBoxAdapter(child: SizedBox(height: 80)),
        ],
      ),
    );
  }

  SliverAppBar _buildAppBar() {
    return SliverAppBar(
      expandedHeight: 180,
      pinned: true,
      backgroundColor: const Color(0xFF6366F1),
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Align(
                alignment: Alignment.bottomCenter,
                child: _buildSearchBar(),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 8)],
      ),
      child: TextField(
        controller: _searchController,
        decoration: const InputDecoration(
          icon: Icon(Icons.search),
          hintText: 'Rechercher un restaurant...',
          border: InputBorder.none,
        ),
      ),
    );
  }

  Widget _buildCategoriesRow() {
    return SizedBox(
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _categories.length,
        itemBuilder: (context, index) {
          final selected = _selectedCategory == index;

          return GestureDetector(
            onTap: () {
              setState(() => _selectedCategory = index);
              _loadRestaurants();
            },
            child: Container(
              margin: const EdgeInsets.only(right: 12),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: BoxDecoration(
                color: selected ? const Color(0xFF6366F1) : Colors.white,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Text(
                _categories[index]['label']!,
                style: TextStyle(
                  color: selected ? Colors.white : Colors.black87,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildRestaurantsList() {
    if (_isLoading) {
      return const SliverFillRemaining(
        child: Center(child: CircularProgressIndicator()),
      );
    }

    if (_errorMessage != null) {
      return SliverFillRemaining(
        child: Center(child: Text('Erreur de chargement')),
      );
    }

    if (_filteredRestaurants.isEmpty) {
      return const SliverFillRemaining(
        child: Center(child: Text('Aucun restaurant trouvé')),
      );
    }

    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) => _buildRestaurantCard(_filteredRestaurants[index]),
          childCount: _filteredRestaurants.length,
        ),
      ),
    );
  }

  Widget _buildRestaurantCard(Restaurant r) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6)],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Text(r.image, style: const TextStyle(fontSize: 36)),
        title: Text(r.nom, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('${r.cuisine} • ${r.temps}'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.star, color: Colors.amber, size: 18),
            Text(r.note.toString()),
          ],
        ),
      ),
    );
  }
}
