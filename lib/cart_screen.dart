import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/cart_provider.dart';
import 'models/cart_item.dart';
import 'Homepage.dart';
import 'profile_screen.dart';

class CartScreen
    extends
        StatefulWidget {
  const CartScreen({
    super.key,
  });

  @override
  State<
    CartScreen
  >
  createState() => _CartScreenState();
}

class _CartScreenState
    extends
        State<
          CartScreen
        > {
  int _currentIndex = 1;

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        foregroundColor: Colors.white,
        backgroundColor: Color(
          0xff013783,
        ),
        title: const Text(
          'Cart',
        ),
      ),
      body:
          Consumer<
            CartProvider
          >(
            builder:
                (
                  context,
                  cart,
                  child,
                ) {
                  if (cart.items.isEmpty) {
                    return const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.shopping_cart_outlined,
                            size: 64,
                            color: Colors.grey,
                          ),
                          SizedBox(
                            height: 16,
                          ),
                          Text(
                            'Your cart is empty',
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  return Column(
                    children: [
                      Expanded(
                        child: ListView.builder(
                          itemCount: cart.items.length,
                          itemBuilder:
                              (
                                context,
                                index,
                              ) {
                                final item = cart.items[index];
                                return _buildCartItem(
                                  item,
                                );
                              },
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.all(
                          16,
                        ),
                        decoration: BoxDecoration(
                          color: Color(
                            0xff013783,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(
                                0.3,
                              ),
                              spreadRadius: 1,
                              blurRadius: 5,
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'Total:',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  '\$${cart.totalPrice.toStringAsFixed(2)}',
                                  style: const TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.green,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 16,
                            ),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: () {
                                  cart.clearCart();
                                  ScaffoldMessenger.of(
                                    context,
                                  ).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        'Purchase successful',
                                      ),
                                      backgroundColor: Colors.green,
                                      duration: Duration(
                                        seconds: 2,
                                      ),
                                    ),
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 16,
                                  ),
                                ),
                                child: const Text(
                                  'Checkout',
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                },
          ),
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
                  0) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder:
                        (
                          context,
                        ) => const Homepage(),
                  ),
                );
              } else if (index ==
                  2) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder:
                        (
                          context,
                        ) => const ProfileScreen(),
                  ),
                );
              }
            },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(
              Icons.home,
            ),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.shopping_cart,
            ),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.person,
            ),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _buildCartItem(
    CartItem item,
  ) {
    return Card(
      color: Colors.grey.shade200,
      margin: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 4,
      ),
      child: Padding(
        padding: const EdgeInsets.all(
          8.0,
        ),
        child: Row(
          children: [
            // Product Image
            ClipRRect(
              borderRadius: BorderRadius.circular(
                8,
              ),
              child:
                  item.product.image !=
                      null
                  ? Image.network(
                      item.product.image!,
                      width: 80,
                      height: 80,
                      fit: BoxFit.cover,
                      errorBuilder:
                          (
                            context,
                            error,
                            stackTrace,
                          ) {
                            return Container(
                              width: 80,
                              height: 80,
                              color: Colors.grey[300],
                              child: const Icon(
                                Icons.image_not_supported,
                              ),
                            );
                          },
                    )
                  : Container(
                      width: 80,
                      height: 80,
                      color: Colors.grey[300],
                      child: const Icon(
                        Icons.image_not_supported,
                      ),
                    ),
            ),
            const SizedBox(
              width: 12,
            ),
            // Product Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.product.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(
                    height: 4,
                  ),
                  Text(
                    '\$${item.product.price.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(
                    height: 4,
                  ),
                  Text(
                    'Total: \$${item.totalPrice.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
            // Quantity Controls
            Column(
              children: [
                _QuantityButton(
                  icon: Icons.add,
                  onPressed: () {
                    context
                        .read<
                          CartProvider
                        >()
                        .incrementQuantity(
                          item.product.id,
                        );
                  },
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 4,
                  ),
                  child: Text(
                    '${item.quantity}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                _QuantityButton(
                  icon: Icons.remove,
                  onPressed: () {
                    context
                        .read<
                          CartProvider
                        >()
                        .decrementQuantity(
                          item.product.id,
                        );
                  },
                ),
              ],
            ),
            const SizedBox(
              width: 8,
            ),
            // Remove Button
            IconButton(
              icon: const Icon(
                Icons.delete_outline,
                color: Colors.red,
              ),
              onPressed: () {
                context
                    .read<
                      CartProvider
                    >()
                    .removeFromCart(
                      item.product.id,
                    );
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(
                  SnackBar(
                    content: Text(
                      '${item.product.title} removed from cart',
                    ),
                    duration: const Duration(
                      seconds: 1,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _QuantityButton
    extends
        StatefulWidget {
  final IconData icon;
  final VoidCallback onPressed;

  const _QuantityButton({
    required this.icon,
    required this.onPressed,
  });

  @override
  State<
    _QuantityButton
  >
  createState() => _QuantityButtonState();
}

class _QuantityButtonState
    extends
        State<
          _QuantityButton
        > {
  @override
  Widget build(
    BuildContext context,
  ) {
    return GestureDetector(
      onTap: widget.onPressed,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          border: Border.all(
            color: Colors.grey,
          ),
          borderRadius: BorderRadius.circular(
            4,
          ),
        ),
        child: Icon(
          widget.icon,
          size: 18,
        ),
      ),
    );
  }
}
