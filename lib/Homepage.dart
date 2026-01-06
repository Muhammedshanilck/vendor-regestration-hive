import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/product_provider.dart';
import 'providers/cart_provider.dart';
import 'models/product_model.dart';
import 'cart_screen.dart';
import 'profile_screen.dart';

class Homepage
    extends
        StatefulWidget {
  const Homepage({
    super.key,
  });

  @override
  State<
    Homepage
  >
  createState() => _HomepageState();
}

class _HomepageState
    extends
        State<
          Homepage
        > {
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (
        _,
      ) {
        context
            .read<
              ProductProvider
            >()
            .fetchProducts();
      },
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Color(
          0xff013783,
        ),
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false,
        title: const Text(
          'Products',
        ),
        actions: [
          Consumer<
            CartProvider
          >(
            builder:
                (
                  context,
                  cart,
                  child,
                ) {
                  return Stack(
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.shopping_cart,
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:
                                  (
                                    context,
                                  ) => const CartScreen(),
                            ),
                          );
                        },
                      ),
                      if (cart.itemCount >
                          0)
                        Positioned(
                          right: 8,
                          top: 8,
                          child: Container(
                            padding: const EdgeInsets.all(
                              2,
                            ),
                            decoration: const BoxDecoration(
                              color: Colors.blue,
                              shape: BoxShape.circle,
                            ),
                            constraints: const BoxConstraints(
                              minWidth: 16,
                              minHeight: 16,
                            ),
                            child: Text(
                              '${cart.itemCount}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                    ],
                  );
                },
          ),
        ],
      ),
      body: _buildBody(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap:
            (
              index,
            ) {
              setState(
                () {
                  _currentIndex = index;
                },
              );
              if (index ==
                  1) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder:
                        (
                          context,
                        ) => const CartScreen(),
                  ),
                ).then(
                  (
                    _,
                  ) {
                    setState(
                      () {
                        _currentIndex = 0;
                      },
                    );
                  },
                );
              } else if (index ==
                  2) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder:
                        (
                          context,
                        ) => const ProfileScreen(),
                  ),
                ).then(
                  (
                    _,
                  ) {
                    setState(
                      () {
                        _currentIndex = 0;
                      },
                    );
                  },
                );
              }
            },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(
              Icons.home,
              color: Color(
                0xff013783,
              ),
            ),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.shopping_cart,
              color: Color(
                0xff013783,
              ),
            ),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.person,
              color: Color(
                0xff013783,
              ),
            ),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    return Consumer<
      ProductProvider
    >(
      builder:
          (
            context,
            productProvider,
            child,
          ) {
            if (productProvider.isLoading) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            if (productProvider.error !=
                null) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      size: 64,
                      color: Colors.red,
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    Text(
                      'Error: ${productProvider.error}',
                      style: const TextStyle(
                        color: Colors.red,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    ElevatedButton(
                      onPressed: () {
                        productProvider.fetchProducts();
                      },
                      child: const Text(
                        'Retry',
                      ),
                    ),
                  ],
                ),
              );
            }

            if (productProvider.products.isEmpty) {
              return const Center(
                child: Text(
                  'No products available',
                ),
              );
            }

            return GridView.builder(
              padding: const EdgeInsets.all(
                8,
              ),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: .60,
              ),
              itemCount: productProvider.products.length,
              itemBuilder:
                  (
                    context,
                    index,
                  ) {
                    final product = productProvider.products[index];
                    return _buildProductCard(
                      product,
                    );
                  },
            );
          },
    );
  }

  Widget _buildProductCard(
    Product product,
  ) {
    return SizedBox(
      height: 180,
      width: double.infinity,
      child: Card(
        color: Colors.grey.shade300,
        elevation: 2,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child:
                  product.image !=
                      null
                  ? Image.network(
                      product.image!,
                      fit: BoxFit.cover,
                      errorBuilder:
                          (
                            context,
                            error,
                            stackTrace,
                          ) {
                            return const Icon(
                              Icons.image_not_supported,
                              size: 64,
                            );
                          },
                    )
                  : const Icon(
                      Icons.image_not_supported,
                      size: 64,
                    ),
            ),
            Padding(
              padding: const EdgeInsets.all(
                8.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'ID: ${product.id}',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(
                    height: 4,
                  ),
                  Text(
                    product.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(
                    height: 4,
                  ),
                  Text(
                    '\$${product.price.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                  const SizedBox(
                    height: 8,
                  ),
                  Consumer<
                    CartProvider
                  >(
                    builder:
                        (
                          context,
                          cart,
                          child,
                        ) {
                          return SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              onPressed: () {
                                cart.addToCart(
                                  product,
                                );
                                ScaffoldMessenger.of(
                                  context,
                                ).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      '${product.title} added to cart',
                                    ),
                                    duration: const Duration(
                                      seconds: 1,
                                    ),
                                  ),
                                );
                              },
                              icon: const Icon(
                                Icons.add_shopping_cart,
                                size: 18,
                                color: Color(
                                  0xff013783,
                                ),
                              ),
                              label: const Text(
                                'Add to Cart',
                                style: TextStyle(
                                  color: Color(
                                    0xff013783,
                                  ),
                                ),
                              ),
                              style: ElevatedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 8,
                                ),
                              ),
                            ),
                          );
                        },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
