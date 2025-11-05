import 'package:brighto/utils/app_colors.dart';
import 'package:brighto/utils/app_text_styles.dart';
import 'package:brighto/widget/product_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<List<Color>> _gradients = [
    [AppColors.pink, Colors.pinkAccent],
    [AppColors.orange, Colors.deepOrangeAccent],
    [AppColors.blue, Colors.lightBlueAccent],
    [AppColors.lime, Colors.greenAccent],
  ];

  final List<String> _images = [
    "assets/pink.png",
    "assets/borwn.png",
    "assets/blue.png",
    "assets/golden.png",
  ];

  final List<String> _names = [
    "Brighto Super Emulsion",
    "Brighto Weather Shield",
    "Brighto Matt Finish",
    "Brighto Golden Touch",
  ];

  final List<String> _prices = [
    "Rs. 615.00",
    "Rs. 1200.00",
    "Rs. 950.00",
    "Rs. 1500.00",
  ];

  int _currentIndex = 0;
  bool _isNext = true;
  int _selectedBottomIndex = 0;

  void _next() {
    setState(() {
      _isNext = true;
      _currentIndex = (_currentIndex + 1) % _gradients.length;
    });
  }

  void _previous() {
    setState(() {
      _isNext = false;
      _currentIndex =
          (_currentIndex - 1 + _gradients.length) % _gradients.length;
    });
  }

  void _onBottomNavTap(int index) {
    setState(() {
      _selectedBottomIndex = index;
      _currentIndex = index % _gradients.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 800),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: _gradients[_currentIndex],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.menu, color: Colors.white),
            onPressed: () {},
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.favorite_border, color: Colors.white),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(
                Icons.shopping_cart_outlined,
                color: Colors.white,
              ),
              onPressed: () {},
            ),
          ],
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: OrientationBuilder(
              builder: (context, orientation) {
                return orientation == Orientation.portrait
                    ? _buildPortraitLayout()
                    : _buildLandscapeLayout();
              },
            ),
          ),
        ),

        bottomNavigationBar: Container(
          decoration: const BoxDecoration(
            border: Border(top: BorderSide(color: Colors.white, width: 2)),
          ),
          child: BottomNavigationBar(
            currentIndex: _selectedBottomIndex,
            onTap: _onBottomNavTap,
            backgroundColor: Colors.transparent,
            elevation: 0,
            selectedItemColor: Colors.white,
            unselectedItemColor: Colors.white70,
            type: BottomNavigationBarType.fixed,
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
              BottomNavigationBarItem(
                icon: Icon(Icons.category),
                label: "Categories",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.favorite),
                label: "Favorites",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person),
                label: "Profile",
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 📲 Portrait Layout
  Widget _buildPortraitLayout() {
    return Column(
      children: [
        _searchBar(),
        const SizedBox(height: 20),
        _productName(),
        const SizedBox(height: 20),
        ProductImage(
          imagePath: _images[_currentIndex],
          index: _currentIndex,
          currentIndex: _currentIndex,
          isNext: _isNext,
        ),
        const SizedBox(height: 20),
        _productPrice(),
        const SizedBox(height: 40),
        _bottomButtons(),
      ],
    );
  }

  /// 💻 Landscape Layout
  Widget _buildLandscapeLayout() {
    return Row(
      children: [
        Expanded(
          flex: 1,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _searchBar(),
              const SizedBox(height: 20),
              _productName(),
              const SizedBox(height: 20),
              _productPrice(),
              const SizedBox(height: 40),
              _bottomButtons(),
            ],
          ),
        ),
        Expanded(
          flex: 1,
          child: Center(
            child: ProductImage(
              imagePath: _images[_currentIndex],
              index: _currentIndex,
              currentIndex: _currentIndex,
              isNext: _isNext,
            ),
          ),
        ),
      ],
    );
  }

  /// 🔍 Search Bar
  Widget _searchBar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16.0),
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Search',
          border: InputBorder.none,
          icon: Icon(Icons.search, color: _gradients[_currentIndex][0]),
        ),
      ),
    );
  }

  /// 🏷️ Product Name
  Widget _productName() {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 600),
      child: Text(
        _names[_currentIndex],
        key: ValueKey<int>(_currentIndex),
        style: AppTextStyles.poppinsRegular.copyWith(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  /// 💰 Product Price
  Widget _productPrice() {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 600),
      child: Text(
        _prices[_currentIndex],
        key: ValueKey<int>(_currentIndex),
        style: AppTextStyles.poppinsRegular.copyWith(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }

  /// ⬅️➡️ Bottom Buttons
  Widget _bottomButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        GestureDetector(
          onTap: _previous,
          child: _arrowButton(CupertinoIcons.left_chevron),
        ),
        Container(
          height: 50,
          width: 160,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.25),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Text(
              "Add to Cart",
              style: AppTextStyles.poppinsRegular.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
        GestureDetector(
          onTap: _next,
          child: _arrowButton(CupertinoIcons.right_chevron),
        ),
      ],
    );
  }

  /// 🔘 Arrow Button
  Widget _arrowButton(IconData icon) {
    return Container(
      height: 50,
      width: 50,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.25),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, color: Colors.white, size: 24),
    );
  }
}
