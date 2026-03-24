import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_icons_plus/flutter_icons_plus.dart';

class Recipe {
  Recipe({
    required this.imageUrl,
    required this.title,
    required this.description,
    required this.ratting,
    required this.ingredients,
    required this.images,
  });

  final String imageUrl;
  final String title;
  final String description;
  final double ratting;
  final List<String> ingredients;
  final List<String> images;
}

final List<Recipe> recipes = [
  Recipe(
    imageUrl:
        "https://ichef.bbci.co.uk/food/ic/food_16x9_448/recipes/classic_cornish_pasty_67037_16x9.jpg",
    title: "Classic Cornish pasty",
    ratting: 5,
    images: [
      'https://ichef.bbci.co.uk/food/ic/food_16x9_448/recipes/classic_cornish_pasty_67037_16x9.jpg',
    ],
    ingredients: ['Beef', 'Potatoes', 'Swede', 'Onion'],
    description:
        'A traditional Cornish pasty filled with beef, potatoes, swede, and onion, wrapped in a golden, flaky pastry.',
  ),
  Recipe(
    images: [
      'https://ichef.bbci.co.uk/food/ic/food_16x9_448/recipes/classic_cornish_pasty_67037_16x9.jpg',
    ],
    ingredients: ['Beef', 'Potatoes', 'Swede', 'Onion'],
    description:
        'A traditional Cornish pasty filled with beef, potatoes, swede, and onion, wrapped in a golden, flaky pastry.',
    imageUrl:
        "https://blog-paleohacks.s3.amazonaws.com/wp-content/uploads/2014/09/SCHEMA-PHOTO-paleo-fruit-salad.jpg?x16148",
    title: "Fruit Salad",
    ratting: 3.5,
  ),
  Recipe(
    images: [
      'https://ichef.bbci.co.uk/food/ic/food_16x9_448/recipes/classic_cornish_pasty_67037_16x9.jpg',
    ],
    ingredients: ['Beef', 'Potatoes', 'Swede', 'Onion'],
    description:
        'A traditional Cornish pasty filled with beef, potatoes, swede, and onion, wrapped in a golden, flaky pastry.',
    imageUrl:
        "http://maliksfuzion.com/wp-content/uploads/2017/09/fillet-burger-meal.jpg",
    title: "Burger",
    ratting: 1.5,
  ),
  Recipe(
    images: [
      'https://ichef.bbci.co.uk/food/ic/food_16x9_448/recipes/classic_cornish_pasty_67037_16x9.jpg',
    ],
    ingredients: ['Beef', 'Potatoes', 'Swede', 'Onion'],
    description:
        'A traditional Cornish pasty filled with beef, potatoes, swede, and onion, wrapped in a golden, flaky pastry.',
    imageUrl:
        "https://www.gannett-cdn.com/-mm-/dfd18086b204d13ea814432e447bf496dfde5579/c=326-0-5433-3840/local/-/media/2018/07/17/IAGroup/DesMoines/636674359916676842-0717-NEW-STATEFAIR-FOODS-00032.jpg?width=520&height=390&fit=crop",
    title: "Burger",
    ratting: 1.5,
  ),
  Recipe(
    images: [
      'https://ichef.bbci.co.uk/food/ic/food_16x9_448/recipes/classic_cornish_pasty_67037_16x9.jpg',
    ],
    ingredients: ['Beef', 'Potatoes', 'Swede', 'Onion'],
    description:
        'A traditional Cornish pasty filled with beef, potatoes, swede, and onion, wrapped in a golden, flaky pastry.',
    imageUrl:
        "https://ichef.bbci.co.uk/food/ic/food_16x9_832/recipes/one_pot_chorizo_and_15611_16x9.jpg",
    title: "Pasta",
    ratting: 4.6,
  ),
  Recipe(
    images: [
      'https://ichef.bbci.co.uk/food/ic/food_16x9_448/recipes/classic_cornish_pasty_67037_16x9.jpg',
    ],
    ingredients: ['Beef', 'Potatoes', 'Swede', 'Onion'],
    description:
        'A traditional Cornish pasty filled with beef, potatoes, swede, and onion, wrapped in a golden, flaky pastry.',
    imageUrl:
        "https://images-gmi-pmc.edge-generalmills.com/3007ccc3-f7a9-46ee-99c2-67118ec7b07d.jpg",
    title: "Fruit Salad",
    ratting: 2.5,
  ),
];

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) =>
      Scaffold(body: Builder(builder: _buildBody));

  Widget _buildBody(BuildContext context) => BodyBg(
    child: Stack(
      children: <Widget>[
        SafeArea(
          child: Column(
            children: <Widget>[
              Container(
                padding: EdgeInsets.symmetric(vertical: 16, horizontal: 32),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Text(
                      "New Receipes",
                      style: TextStyle(
                        fontFamily: 'Montserrat',
                        fontWeight: FontWeight.bold,
                        fontSize: 24,
                        color: Colors.white,
                      ),
                    ),
                    CircleAvatar(
                      radius: 32,
                      backgroundImage: NetworkImage(
                        "https://www.avatarapi.com/images/person2.jpg",
                      ),
                    ),
                  ],
                ),
              ),
              Flexible(
                child: ListView.builder(
                  padding: EdgeInsets.only(bottom: 72),
                  itemCount: recipes.length,
                  itemBuilder: (context, index) =>
                      RecipeCard(recipes[index], onTap: () {}),
                ),
              ),
            ],
          ),
        ),
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
            child: Material(
              shape: Border(top: BorderSide(color: Color(0x11000000))),
              color: Color(0x55FFFFFF),
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    IconButton(
                      color: Color(0xFFD8DADF),
                      icon: Icon(Feather.userPlus),
                      onPressed: () {},
                    ),
                    IconButton(
                      color: Color(0xFFD8DADF),
                      icon: Icon(Feather.userPlus),
                      onPressed: () {},
                    ),
                    IconButton(
                      color: Color(0xFFF76767),
                      icon: Icon(Feather.userPlus),
                      onPressed: () {},
                    ),
                    IconButton(
                      color: Color(0xFFD8DADF),
                      icon: Icon(Feather.userPlus),
                      onPressed: () {},
                    ),
                    IconButton(
                      color: Color(0xFFD8DADF),
                      icon: Icon(Feather.userPlus),
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

class BodyBg extends StatelessWidget {
  final Widget child;

  const BodyBg({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.fromWidth(double.infinity),
      painter: BgPainter(color: Color(0xFF131235)),
      child: child,
    );
  }
}

class BgPainter extends CustomPainter {
  final Color? color;

  BgPainter({required Color color}) : color = color ?? Color(0xFF131235);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color!;
    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(0, .4 * size.height)
      ..quadraticBezierTo(
        .3 * size.width,
        .45 * size.height,
        size.width,
        .2 * size.height,
      )
      ..lineTo(size.width, 0);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}

class RecipeCard extends StatelessWidget {
  const RecipeCard(
    this.recipe, {
    super.key,
    required this.onTap,
    this.elevation = 0,
  });

  final Recipe recipe;
  final double elevation;
  final GestureTapCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Card(
            margin: EdgeInsets.all(24),
            elevation: elevation,
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(16)),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.all(Radius.circular(16)),
              child: Stack(
                children: [
                  Image.network(recipe.imageUrl),
                  Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    child: Builder(builder: _buildTitle),
                  ),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 22,
          child: Center(
            child: Material(
              borderRadius: BorderRadius.all(Radius.circular(24)),
              color: Colors.white,
              elevation: 7,
              child: InkWell(
                onTap: () {
                  onTap();
                },
                borderRadius: BorderRadius.all(Radius.circular(24)),
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 8, horizontal: 24),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Text(
                        "Prepare",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          fontFamily: 'Montserrat',
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 8),
                        child: Icon(Feather.userPlus),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTitle(BuildContext context) => Container(
    padding: EdgeInsets.only(right: 24, left: 24, top: 8, bottom: 56),
    decoration: BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment(0, 0),
        end: Alignment(0, 1),
        colors: [Colors.white, Color(0x00FFFFFF)],
      ),
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.only(top: 12, bottom: 4),
          child: Text(
            recipe.title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              fontFamily: 'Montserrat',
            ),
          ),
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Text(
              "{recipe.ratting}",
              style: TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: Colors.black54,
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8),
              child: RattingBar(value: recipe.ratting),
            ),
          ],
        ),
      ],
    ),
  );
}

class RattingBar extends StatelessWidget {
  RattingBar({
    super.key,
    this.value = 0,
    this.max = 5,
    this.iconSize = 18,
    Color? color,
    Color? emptyColor,
    IconData? icon,
    IconData? emptyIcon,
  }) : icon = icon ?? Icons.star,
       emptyIcon = emptyIcon ?? Icons.star,
       color = color ?? const Color(0xFF7AE2AA),
       emptyColor =
           emptyColor ??
           (color ?? const Color(0xFF7AE2AA)).withValues(alpha: .2);

  final double value;
  final Color color;
  final Color emptyColor;
  final double max;
  final IconData icon;
  final IconData emptyIcon;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    final List<Widget> icons = [];
    for (var i = 0; i < max; i++) {
      icons.add(
        Icon(
          i <= value ? icon : emptyIcon,
          size: iconSize,
          color: i <= value ? color : emptyColor,
        ),
      );
    }
    return Row(crossAxisAlignment: CrossAxisAlignment.center, children: icons);
  }
}
