import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final TextEditingController _promoController = TextEditingController();
  String _promoError = '';
  bool _isProcessingCheckout = false;

  @override
  void dispose() {
    _promoController.dispose();
    super.dispose();
  }

  // Trigger Promo code checking
  void _applyPromoCode(CartProvider cart) {
    setState(() {
      _promoError = '';
    });
    if (_promoController.text.isEmpty) return;

    final success = cart.applyPromo(_promoController.text);
    if (success) {
      _promoController.clear();
      FocusScope.of(context).unfocus();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Color(0xFF4E5E4E),
          behavior: SnackBarBehavior.floating,
          content: Text('Promo code successfully applied!'),
        ),
      );
    } else {
      setState(() {
        _promoError = 'Invalid promo code. Try "TUGAS10"';
      });
    }
  }

  // Checkout Processing Sheet
  void _processCheckout(BuildContext context, CartProvider cart) {
    const Color primaryColor = Color(0xFF4E5E4E);
    const Color textDark = Color(0xFF2A2D2A);
    const Color textLight = Color(0xFF6B726B);
    const Color backgroundColor = Color(0xFFFAF7F2);

    String selectedCard = 'Credit Card';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: textDark.withOpacity(0.4),
      builder: (context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setModalState) {
            return Container(
              padding: EdgeInsets.fromLTRB(
                28.0,
                16.0,
                28.0,
                MediaQuery.of(context).padding.bottom + 24.0,
              ),
              decoration: const BoxDecoration(
                color: backgroundColor,
                borderRadius: BorderRadius.vertical(top: Radius.circular(32.0)),
              ),
              child: _isProcessingCheckout
                  ? SizedBox(
                      height: 300,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation<Color>(primaryColor),
                            strokeWidth: 3,
                          ),
                          const SizedBox(height: 24.0),
                          Text(
                            'Processing your order...',
                            style: TextStyle(
                              fontSize: 16.0,
                              fontWeight: FontWeight.w600,
                              color: textDark.withOpacity(0.9),
                            ),
                          ),
                          const SizedBox(height: 8.0),
                          const Text(
                            'Securing payment channels safely.',
                            style: TextStyle(
                              fontSize: 13.0,
                              color: textLight,
                            ),
                          ),
                        ],
                      ),
                    )
                  : SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Top bar indicator
                          Center(
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 16.0),
                              width: 45,
                              height: 5,
                              decoration: BoxDecoration(
                                color: textDark.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),
                          const Text(
                            'Checkout Payment',
                            style: TextStyle(
                              fontSize: 22.0,
                              fontWeight: FontWeight.bold,
                              color: textDark,
                            ),
                          ),
                          const SizedBox(height: 16.0),
                          Text(
                            'SELECT PAYMENT METHOD',
                            style: TextStyle(
                              fontSize: 10.0,
                              fontWeight: FontWeight.bold,
                              color: textLight.withOpacity(0.7),
                              letterSpacing: 1.0,
                            ),
                          ),
                          const SizedBox(height: 10.0),

                          // Option 1: Credit Card
                          _buildPaymentOption(
                            title: 'Credit Card',
                            subtitle: 'Visa / Mastercard ending in 4922',
                            icon: Icons.credit_card,
                            isSelected: selectedCard == 'Credit Card',
                            onTap: () => setModalState(() => selectedCard = 'Credit Card'),
                            primaryColor: primaryColor,
                            textDark: textDark,
                            textLight: textLight,
                          ),

                          // Option 2: Bank Transfer
                          _buildPaymentOption(
                            title: 'Virtual Account',
                            subtitle: 'Instant transfer via Bank Mandiri / BCA',
                            icon: Icons.account_balance,
                            isSelected: selectedCard == 'Virtual Account',
                            onTap: () => setModalState(() => selectedCard = 'Virtual Account'),
                            primaryColor: primaryColor,
                            textDark: textDark,
                            textLight: textLight,
                          ),

                          // Option 3: E-Wallet
                          _buildPaymentOption(
                            title: 'GoPay / OVO',
                            subtitle: 'Direct authentication with e-wallets',
                            icon: Icons.wallet,
                            isSelected: selectedCard == 'GoPay / OVO',
                            onTap: () => setModalState(() => selectedCard = 'GoPay / OVO'),
                            primaryColor: primaryColor,
                            textDark: textDark,
                            textLight: textLight,
                          ),

                          const SizedBox(height: 24.0),

                          // Payment totals breakdown
                          Container(
                            padding: const EdgeInsets.all(16.0),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16.0),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'Total Charge',
                                  style: TextStyle(
                                    fontSize: 14.0,
                                    fontWeight: FontWeight.w600,
                                    color: textDark,
                                  ),
                                ),
                                Text(
                                  '\$${cart.total.toStringAsFixed(2)}',
                                  style: const TextStyle(
                                    fontSize: 18.0,
                                    fontWeight: FontWeight.bold,
                                    color: primaryColor,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 24.0),

                          // Trigger Pay Action
                          SizedBox(
                            width: double.infinity,
                            height: 52.0,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: primaryColor,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16.0),
                                ),
                                elevation: 0,
                              ),
                              onPressed: () async {
                                // Start simulated processing loader
                                setModalState(() {
                                  _isProcessingCheckout = true;
                                });

                                // Mock delay of 2.5 seconds
                                await Future.delayed(const Duration(milliseconds: 2500));

                                // Close bottom sheet
                                if (context.mounted) {
                                  Navigator.pop(context);
                                }
                                
                                // Show confirmation sheet
                                if (context.mounted) {
                                  _showSuccessOrderSheet(context, cart.total, cart.itemCount);
                                }

                                // Clear Cart State
                                cart.clearCart();

                                setState(() {
                                  _isProcessingCheckout = false;
                                });
                              },
                              child: const Text(
                                'Confirm and Pay Now',
                                style: TextStyle(
                                  fontSize: 15.0,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                  ),
            );
          },
        );
      },
    );
  }

  // Elegant Payment Option Tile builder
  Widget _buildPaymentOption({
    required String title,
    required String subtitle,
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
    required Color primaryColor,
    required Color textDark,
    required Color textLight,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12.0),
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.0),
          border: Border.all(
            color: isSelected ? primaryColor : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, color: isSelected ? primaryColor : textLight, size: 24),
            const SizedBox(width: 16.0),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14.0,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                      color: textDark,
                    ),
                  ),
                  const SizedBox(height: 2.0),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12.0,
                      color: textLight.withOpacity(0.8),
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
              color: isSelected ? primaryColor : textLight.withOpacity(0.4),
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  // Checkout Success Screen sheet
  void _showSuccessOrderSheet(BuildContext context, double finalTotal, int finalCount) {
    const Color primaryColor = Color(0xFF4E5E4E);
    const Color textDark = Color(0xFF2A2D2A);
    const Color textLight = Color(0xFF6B726B);
    const Color backgroundColor = Color(0xFFFAF7F2);

    final String orderInvoice = 'SG-${10000 + (DateTime.now().millisecond * 7) % 89999}';

    showModalBottomSheet(
      context: context,
      isDismissible: false,
      enableDrag: false,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.85,
          padding: const EdgeInsets.symmetric(horizontal: 28.0, vertical: 24.0),
          decoration: const BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.vertical(top: Radius.circular(32.0)),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Checkmark Graphic
              Container(
                width: 80,
                height: 80,
                decoration: const BoxDecoration(
                  color: primaryColor,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check,
                  color: Colors.white,
                  size: 40.0,
                ),
              ),
              const SizedBox(height: 24.0),

              // Title
              const Text(
                'Order Confirmed!',
                style: TextStyle(
                  fontSize: 26.0,
                  fontWeight: FontWeight.bold,
                  color: textDark,
                  letterSpacing: -0.3,
                ),
              ),
              const SizedBox(height: 8.0),
              Text(
                'Your sustainable items are on their way.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14.0,
                  color: textLight.withOpacity(0.9),
                ),
              ),

              const SizedBox(height: 32.0),

              // Receipt Summary container
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20.0),
                  boxShadow: [
                    BoxShadow(
                      color: textDark.withOpacity(0.02),
                      spreadRadius: 0,
                      blurRadius: 15,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'INVOICE ID',
                          style: TextStyle(
                            fontSize: 10.0,
                            fontWeight: FontWeight.bold,
                            color: textLight.withOpacity(0.6),
                            letterSpacing: 1.0,
                          ),
                        ),
                        Text(
                          orderInvoice,
                          style: const TextStyle(
                            fontSize: 12.0,
                            fontWeight: FontWeight.bold,
                            color: textDark,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12.0),
                    Divider(color: textDark.withOpacity(0.06), height: 1),
                    const SizedBox(height: 12.0),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Items Purchased',
                          style: TextStyle(
                            fontSize: 13.0,
                            color: textLight.withOpacity(0.9),
                          ),
                        ),
                        Text(
                          '$finalCount items',
                          style: const TextStyle(
                            fontSize: 13.0,
                            fontWeight: FontWeight.w600,
                            color: textDark,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10.0),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Status',
                          style: TextStyle(
                            fontSize: 13.0,
                            color: textLight.withOpacity(0.9),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE8F5E9),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Text(
                            'Paid Successfully',
                            style: TextStyle(
                              fontSize: 10.0,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF2E7D32),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16.0),
                    Divider(color: textDark.withOpacity(0.06), height: 1),
                    const SizedBox(height: 16.0),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Total Paid',
                          style: TextStyle(
                            fontSize: 14.0,
                            fontWeight: FontWeight.bold,
                            color: textDark,
                          ),
                        ),
                        Text(
                          '\$${finalTotal.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 18.0,
                            fontWeight: FontWeight.bold,
                            color: primaryColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40.0),

              // Done back home button
              SizedBox(
                width: double.infinity,
                height: 52.0,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16.0),
                    ),
                    elevation: 0,
                  ),
                  onPressed: () {
                    // Close the Modal sheet
                    Navigator.pop(context);
                    // Pop to home (catalog screen)
                    Navigator.pop(context);
                  },
                  child: const Text(
                    'Continue Shopping',
                    style: TextStyle(
                      fontSize: 15.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // Theme colors matching Earthy Boutique
    const Color primaryColor = Color(0xFF4E5E4E); // Sage Green
    const Color accentColor = Color(0xFFD38B6B);  // Terracotta
    const Color backgroundColor = Color(0xFFFAF7F2); // Warm Cream
    const Color textDark = Color(0xFF2A2D2A);
    const Color textLight = Color(0xFF6B726B);

    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: textDark, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Your Bag',
          style: TextStyle(
            color: textDark,
            fontWeight: FontWeight.bold,
            fontSize: 20.0,
          ),
        ),
        centerTitle: true,
      ),
      body: cart.items.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(24.0),
                      decoration: BoxDecoration(
                        color: primaryColor.withOpacity(0.06),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.shopping_bag_outlined,
                        size: 64,
                        color: primaryColor,
                      ),
                    ),
                    const SizedBox(height: 24.0),
                    const Text(
                      'Your bag is currently empty',
                      style: TextStyle(
                        fontSize: 18.0,
                        fontWeight: FontWeight.bold,
                        color: textDark,
                      ),
                    ),
                    const SizedBox(height: 8.0),
                    Text(
                      'Looks like you haven\'t added any artisanal goods to your collection yet.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14.0,
                        color: textLight.withOpacity(0.8),
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 28.0),
                    SizedBox(
                      height: 48.0,
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: primaryColor,
                          side: const BorderSide(color: primaryColor, width: 1.5),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                        ),
                        onPressed: () => Navigator.pop(context),
                        child: const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20.0),
                          child: Text(
                            'Browse Catalog',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14.0,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )
          : Column(
              children: [
                // Scrollable Shopping List
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
                    itemCount: cart.items.length,
                    itemBuilder: (context, index) {
                      final item = cart.items[index];
                      return Dismissible(
                        key: ValueKey(item.product.id),
                        direction: DismissDirection.endToStart,
                        onDismissed: (direction) {
                          cart.removeFromCart(item.product.id);
                          ScaffoldMessenger.of(context).clearSnackBars();
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              backgroundColor: accentColor,
                              behavior: SnackBarBehavior.floating,
                              content: Text('Removed ${item.product.name} from bag'),
                            ),
                          );
                        },
                        background: Container(
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 20.0),
                          margin: const EdgeInsets.symmetric(vertical: 8.0),
                          decoration: BoxDecoration(
                            color: accentColor.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(20.0),
                          ),
                          child: const Icon(
                            Icons.delete_outline,
                            color: accentColor,
                            size: 28,
                          ),
                        ),
                        child: Container(
                          margin: const EdgeInsets.symmetric(vertical: 8.0),
                          padding: const EdgeInsets.all(12.0),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20.0),
                            boxShadow: [
                              BoxShadow(
                                color: textDark.withOpacity(0.015),
                                spreadRadius: 0,
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              // Product Thumbnail
                              Container(
                                width: 75,
                                height: 75,
                                decoration: BoxDecoration(
                                  color: textDark.withOpacity(0.02),
                                  borderRadius: BorderRadius.circular(14.0),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(14.0),
                                  child: Image.network(
                                    item.product.imageUrl,
                                    fit: item.product.id == 'p4' ? BoxFit.contain : BoxFit.cover,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 14.0),

                              // Info Title / Pricing
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.product.name,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 14.5,
                                        fontWeight: FontWeight.bold,
                                        color: textDark,
                                      ),
                                    ),
                                    const SizedBox(height: 4.0),
                                    Text(
                                      '\$${item.product.price.toStringAsFixed(2)}',
                                      style: TextStyle(
                                        fontSize: 13.0,
                                        color: textLight.withOpacity(0.9),
                                      ),
                                    ),
                                    const SizedBox(height: 8.0),
                                    Text(
                                      'Subtotal: \$${item.totalPrice.toStringAsFixed(2)}',
                                      style: const TextStyle(
                                        fontSize: 13.0,
                                        fontWeight: FontWeight.bold,
                                        color: primaryColor,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              // Quantity Controls
                              Column(
                                children: [
                                  IconButton(
                                    padding: EdgeInsets.zero,
                                    constraints: const BoxConstraints(),
                                    icon: Icon(
                                      Icons.delete_outline,
                                      color: textLight.withOpacity(0.4),
                                      size: 18,
                                    ),
                                    onPressed: () => cart.removeFromCart(item.product.id),
                                  ),
                                  const SizedBox(height: 8),
                                  Container(
                                    decoration: BoxDecoration(
                                      color: textDark.withOpacity(0.04),
                                      borderRadius: BorderRadius.circular(30.0),
                                    ),
                                    child: Row(
                                      children: [
                                        GestureDetector(
                                          onTap: () => cart.decrementQuantity(item.product.id),
                                          child: const Padding(
                                            padding: EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                                            child: Icon(Icons.remove, size: 14, color: textDark),
                                          ),
                                        ),
                                        Text(
                                          '${item.quantity}',
                                          style: const TextStyle(
                                            fontSize: 13.0,
                                            fontWeight: FontWeight.bold,
                                            color: textDark,
                                          ),
                                        ),
                                        GestureDetector(
                                          onTap: () => cart.incrementQuantity(item.product.id),
                                          child: const Padding(
                                            padding: EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                                            child: Icon(Icons.add, size: 14, color: textDark),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                // Voucher Input & Breakdown Sticky Card
                Container(
                  padding: const EdgeInsets.all(20.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(28.0)),
                    boxShadow: [
                      BoxShadow(
                        color: textDark.withOpacity(0.03),
                        spreadRadius: 0,
                        blurRadius: 15,
                        offset: const Offset(0, -6),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      // Promo Code Section
                      if (cart.appliedPromo == null) ...[
                        Row(
                          children: [
                            Expanded(
                              child: SizedBox(
                                height: 44.0,
                                child: TextField(
                                  controller: _promoController,
                                  decoration: InputDecoration(
                                    hintText: 'Enter promo (e.g. TUGAS10)',
                                    hintStyle: TextStyle(
                                      color: textLight.withOpacity(0.5),
                                      fontSize: 13.0,
                                    ),
                                    filled: true,
                                    fillColor: textDark.withOpacity(0.03),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10.0),
                                      borderSide: BorderSide.none,
                                    ),
                                    contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 14.0,
                                      vertical: 0,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12.0),
                            SizedBox(
                              height: 44.0,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: primaryColor,
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10.0),
                                  ),
                                  elevation: 0,
                                ),
                                onPressed: () => _applyPromoCode(cart),
                                child: const Text(
                                  'Apply',
                                  style: TextStyle(
                                    fontSize: 13.0,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        if (_promoError.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(top: 6.0, left: 4.0),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                _promoError,
                                style: const TextStyle(color: accentColor, fontSize: 11.5),
                              ),
                            ),
                          ),
                      ] else ...[
                        // Applied Promo Active Chip
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 8.0),
                          decoration: BoxDecoration(
                            color: primaryColor.withOpacity(0.08),
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  const Icon(Icons.local_offer_outlined, color: primaryColor, size: 18),
                                  const SizedBox(width: 8.0),
                                  Text(
                                    'Promo applied: "${cart.appliedPromo}" (${(cart.discountRate * 100).toInt()}% OFF)',
                                    style: const TextStyle(
                                      color: primaryColor,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 12.5,
                                    ),
                                  ),
                                ],
                              ),
                              IconButton(
                                padding: EdgeInsets.zero,
                                constraints: const BoxConstraints(),
                                icon: const Icon(Icons.cancel, color: primaryColor, size: 18),
                                onPressed: () {
                                  cart.removePromo();
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      backgroundColor: accentColor,
                                      behavior: SnackBarBehavior.floating,
                                      content: Text('Promo code removed'),
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      ],

                      const SizedBox(height: 20.0),

                      // Bill calculations summary details
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Subtotal', style: TextStyle(color: textLight, fontSize: 13.5)),
                          Text('\$${cart.subtotal.toStringAsFixed(2)}',
                              style: const TextStyle(color: textDark, fontWeight: FontWeight.w600, fontSize: 13.5)),
                        ],
                      ),
                      const SizedBox(height: 8.0),
                      if (cart.discount > 0) ...[
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Promo Discount', style: TextStyle(color: accentColor, fontSize: 13.5)),
                            Text('-\$${cart.discount.toStringAsFixed(2)}',
                                style: const TextStyle(color: accentColor, fontWeight: FontWeight.bold, fontSize: 13.5)),
                          ],
                        ),
                        const SizedBox(height: 8.0),
                      ],
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('PPN Tax (11%)', style: TextStyle(color: textLight, fontSize: 13.5)),
                          Text('\$${cart.tax.toStringAsFixed(2)}',
                              style: const TextStyle(color: textDark, fontWeight: FontWeight.w600, fontSize: 13.5)),
                        ],
                      ),
                      const SizedBox(height: 8.0),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const Text('Shipping Fee', style: TextStyle(color: textLight, fontSize: 13.5)),
                              if (cart.subtotal >= 100.0) ...[
                                const SizedBox(width: 6.0),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 6.0, vertical: 2.0),
                                  decoration: BoxDecoration(
                                    color: primaryColor.withOpacity(0.08),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: const Text(
                                    'FREE > \$100',
                                    style: TextStyle(color: primaryColor, fontSize: 8.0, fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ],
                            ],
                          ),
                          Text(
                            cart.shippingFee == 0.0 ? 'FREE' : '\$${cart.shippingFee.toStringAsFixed(2)}',
                            style: TextStyle(
                              color: cart.shippingFee == 0.0 ? primaryColor : textDark,
                              fontWeight: FontWeight.bold,
                              fontSize: 13.5,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12.0),
                      Divider(color: textDark.withOpacity(0.08), height: 1.0),
                      const SizedBox(height: 12.0),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Grand Total',
                            style: TextStyle(
                              fontSize: 15.0,
                              fontWeight: FontWeight.bold,
                              color: textDark,
                            ),
                          ),
                          Text(
                            '\$${cart.total.toStringAsFixed(2)}',
                            style: const TextStyle(
                              fontSize: 19.0,
                              fontWeight: FontWeight.bold,
                              color: primaryColor,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20.0),

                      // Checkout button
                      SizedBox(
                        width: double.infinity,
                        height: 52.0,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryColor,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16.0),
                            ),
                            elevation: 0,
                          ),
                          onPressed: () => _processCheckout(context, cart),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.payment_outlined, size: 18),
                              SizedBox(width: 8),
                              Text(
                                'Proceed to Checkout',
                                style: TextStyle(
                                  fontSize: 15.0,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
