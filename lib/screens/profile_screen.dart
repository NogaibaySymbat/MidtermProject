import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../data/app_state.dart';
import '../theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    return state.isLoggedIn ? const _ProfileView() : const _LoginView();
  }
}

// ─── LOGIN / REGISTER ──────────────────────────────────────────────────────────
class _LoginView extends StatefulWidget {
  const _LoginView();
  @override
  State<_LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<_LoginView> {
  bool _isRegister = false;
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _obscure = true;

  @override
  void dispose() {
    _nameCtrl.dispose(); _emailCtrl.dispose();
    _phoneCtrl.dispose(); _passCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    final email = _emailCtrl.text.trim();
    if (email.isEmpty || _passCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('Please fill in all fields', style: GoogleFonts.lato()),
        backgroundColor: Colors.red.shade700,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ));
      return;
    }
    final name = _nameCtrl.text.trim();
    context.read<AppState>().login(
      name.isEmpty ? email.split('@').first : name,
      email,
      _phoneCtrl.text.trim(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.creamLight,
      body: Stack(
        children: [
          Positioned(
            top: 0, left: 0, right: 0,
            child: Container(
              height: 260,
              decoration: const BoxDecoration(
                color: AppColors.brown,
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(40)),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 40),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.favorite, color: AppColors.accent, size: 22),
                      const SizedBox(width: 8),
                      Text('Coffee Lover',
                          style: GoogleFonts.playfairDisplay(
                              color: Colors.white, fontSize: 28, fontStyle: FontStyle.italic)),
                      const SizedBox(width: 8),
                      Icon(Icons.favorite, color: AppColors.accent, size: 22),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _isRegister ? 'Create your account' : 'Welcome back!',
                    style: GoogleFonts.lato(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 220, left: 24, right: 24, bottom: 0,
            child: SingleChildScrollView(
              child: Container(
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(28),
                  boxShadow: [
                    BoxShadow(color: AppColors.brownMedium.withOpacity(0.15),
                        blurRadius: 20, offset: const Offset(0, 8)),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(_isRegister ? 'Sign Up' : 'Sign In',
                        style: GoogleFonts.playfairDisplay(
                            fontSize: 24, fontWeight: FontWeight.w800, color: AppColors.brownDark)),
                    const SizedBox(height: 24),
                    if (_isRegister) ...[
                      _Field(ctrl: _nameCtrl, label: 'Full Name', icon: Icons.person_outline),
                      const SizedBox(height: 16),
                    ],
                    _Field(ctrl: _emailCtrl, label: 'Email Address',
                        icon: Icons.email_outlined, type: TextInputType.emailAddress),
                    const SizedBox(height: 16),
                    if (_isRegister) ...[
                      _Field(ctrl: _phoneCtrl, label: 'Phone Number',
                          icon: Icons.phone_outlined, type: TextInputType.phone),
                      const SizedBox(height: 16),
                    ],
                    Container(
                      decoration: BoxDecoration(
                          color: AppColors.greyLight, borderRadius: BorderRadius.circular(14)),
                      child: Row(
                        children: [
                          const SizedBox(width: 16),
                          Icon(Icons.lock_outline, color: AppColors.brownMedium, size: 20),
                          const SizedBox(width: 10),
                          Expanded(
                            child: TextField(
                              controller: _passCtrl,
                              obscureText: _obscure,
                              style: GoogleFonts.lato(color: AppColors.brownDark),
                              decoration: InputDecoration(
                                hintText: 'Password',
                                hintStyle: GoogleFonts.lato(color: AppColors.grey),
                                border: InputBorder.none, filled: false,
                                contentPadding: const EdgeInsets.symmetric(vertical: 16),
                              ),
                            ),
                          ),
                          IconButton(
                            icon: Icon(_obscure ? Icons.visibility_off : Icons.visibility,
                                color: AppColors.grey, size: 20),
                            onPressed: () => setState(() => _obscure = !_obscure),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 28),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _submit,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.brown,
                          padding: const EdgeInsets.symmetric(vertical: 18),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                        ),
                        child: Text(_isRegister ? 'Create Account' : 'Sign In',
                            style: GoogleFonts.playfairDisplay(
                                fontSize: 17, fontWeight: FontWeight.w700)),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          _isRegister ? 'Already have an account?' : "Don't have an account?",
                          style: GoogleFonts.lato(color: AppColors.grey, fontSize: 13),
                        ),
                        GestureDetector(
                          onTap: () => setState(() => _isRegister = !_isRegister),
                          child: Text(
                            _isRegister ? ' Sign In' : ' Sign Up',
                            style: GoogleFonts.lato(color: AppColors.brownMedium,
                                fontWeight: FontWeight.w700, fontSize: 13),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── PROFILE VIEW ──────────────────────────────────────────────────────────────
class _ProfileView extends StatefulWidget {
  const _ProfileView();
  @override
  State<_ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<_ProfileView> {
  bool _editing = false;
  late TextEditingController _nameCtrl;
  late TextEditingController _emailCtrl;
  late TextEditingController _phoneCtrl;

  @override
  void initState() {
    super.initState();
    final user = context.read<AppState>().currentUser!;
    _nameCtrl = TextEditingController(text: user.name);
    _emailCtrl = TextEditingController(text: user.email);
    _phoneCtrl = TextEditingController(text: user.phone);
  }

  @override
  void dispose() {
    _nameCtrl.dispose(); _emailCtrl.dispose(); _phoneCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final user = state.currentUser!;

    return Scaffold(
      backgroundColor: AppColors.creamLight,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ── HEADER ──
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: AppColors.brown,
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(40)),
              ),
              padding: const EdgeInsets.fromLTRB(24, 60, 24, 32),
              child: Column(
                children: [
                  // First letter avatar
                  Container(
                    width: 90,
                    height: 90,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.brownMedium,
                      border: Border.all(color: Colors.white, width: 3),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      user.name.isNotEmpty ? user.name[0].toUpperCase() : '?',
                      style: GoogleFonts.playfairDisplay(
                        color: Colors.white, fontSize: 36, fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(user.name,
                      style: GoogleFonts.playfairDisplay(
                          color: Colors.white, fontSize: 22, fontWeight: FontWeight.w700)),
                  // Show email only if different from name
                  if (user.email.isNotEmpty && user.email != user.name) ...[
                    const SizedBox(height: 4),
                    Text(user.email,
                        style: GoogleFonts.lato(color: Colors.white70, fontSize: 13)),
                  ],
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _StatChip(label: 'Orders', value: '${user.orders}'),
                      _StatChip(label: 'Favourites', value: '${state.favoriteCoffees.length}'),
                      _StatChip(label: 'Points', value: '${user.points}'),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // ── PROFILE INFO ──
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(color: AppColors.brownMedium.withOpacity(0.1),
                        blurRadius: 12, offset: const Offset(0, 4)),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Profile Info',
                            style: GoogleFonts.playfairDisplay(
                                fontSize: 18, fontWeight: FontWeight.w700,
                                color: AppColors.brownDark)),
                        GestureDetector(
                          onTap: () {
                            if (_editing) {
                              state.updateProfile(_nameCtrl.text.trim(),
                                  _emailCtrl.text.trim(), _phoneCtrl.text.trim());
                            }
                            setState(() => _editing = !_editing);
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                            decoration: BoxDecoration(
                              color: _editing ? AppColors.brown : AppColors.greyLight,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(_editing ? 'Save' : 'Edit',
                                style: GoogleFonts.lato(
                                    color: _editing ? Colors.white : AppColors.brownDark,
                                    fontWeight: FontWeight.w600, fontSize: 13)),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    if (_editing) ...[
                      _Field(ctrl: _nameCtrl, label: 'Name', icon: Icons.person_outline),
                      const SizedBox(height: 12),
                      _Field(ctrl: _emailCtrl, label: 'Email', icon: Icons.email_outlined,
                          type: TextInputType.emailAddress),
                      const SizedBox(height: 12),
                      _Field(ctrl: _phoneCtrl, label: 'Phone', icon: Icons.phone_outlined,
                          type: TextInputType.phone),
                    ] else ...[
                      _InfoRow(icon: Icons.person_outline, label: 'Name', value: user.name),
                      _InfoRow(icon: Icons.email_outlined, label: 'Email', value: user.email),
                      _InfoRow(icon: Icons.phone_outlined, label: 'Phone',
                          value: user.phone.isEmpty ? 'Not set' : user.phone),
                    ],
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // ── MENU ──
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(color: AppColors.brownMedium.withOpacity(0.1),
                        blurRadius: 12, offset: const Offset(0, 4)),
                  ],
                ),
                child: Column(
                  children: [
                    _MenuOption(icon: Icons.receipt_long_outlined, label: 'Order History',
                        onTap: () => Navigator.push(context,
                            MaterialPageRoute(builder: (_) => const _OrderHistoryPage()))),
                    _Divider(),
                    _MenuOption(icon: Icons.location_on_outlined, label: 'Delivery Address',
                        onTap: () => Navigator.push(context,
                            MaterialPageRoute(builder: (_) => const _DeliveryAddressPage()))),
                    _Divider(),
                    _MenuOption(icon: Icons.payment_outlined, label: 'Payment Methods',
                        onTap: () => Navigator.push(context,
                            MaterialPageRoute(builder: (_) => const _PaymentMethodsPage()))),
                    _Divider(),
                    _MenuOption(icon: Icons.notifications_outlined, label: 'Notifications',
                        onTap: () => Navigator.push(context,
                            MaterialPageRoute(builder: (_) => const _NotificationsPage()))),
                    _Divider(),
                    _MenuOption(
                      icon: Icons.logout, label: 'Sign Out', color: Colors.red,
                      onTap: () => showDialog(
                        context: context,
                        builder: (_) => AlertDialog(
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                          title: Text('Sign Out',
                              style: GoogleFonts.playfairDisplay(fontWeight: FontWeight.w700)),
                          content: Text('Are you sure you want to sign out?',
                              style: GoogleFonts.lato(color: AppColors.grey)),
                          actions: [
                            TextButton(onPressed: () => Navigator.pop(context),
                                child: Text('Cancel', style: GoogleFonts.lato())),
                            ElevatedButton(
                              onPressed: () {
                                Navigator.pop(context);
                                context.read<AppState>().logout();
                              },
                              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                              child: Text('Sign Out', style: GoogleFonts.lato()),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

// ─── ORDER HISTORY ─────────────────────────────────────────────────────────────
class _OrderHistoryPage extends StatelessWidget {
  const _OrderHistoryPage();

  @override
  Widget build(BuildContext context) {
    final orders = context.watch<AppState>().currentUser?.orders ?? 0;
    return _SettingsPage(
      title: 'Order History',
      child: orders == 0
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.receipt_long_outlined, size: 80, color: AppColors.greyLight),
            const SizedBox(height: 16),
            Text('No orders yet',
                style: GoogleFonts.lato(color: AppColors.grey, fontSize: 16)),
            const SizedBox(height: 8),
            Text('Your completed orders will appear here',
                style: GoogleFonts.lato(color: AppColors.grey, fontSize: 13)),
          ],
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: orders,
        itemBuilder: (ctx, i) => Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(color: AppColors.brownMedium.withOpacity(0.08),
                  blurRadius: 8, offset: const Offset(0, 2)),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 44, height: 44,
                decoration: BoxDecoration(
                    color: AppColors.brown, borderRadius: BorderRadius.circular(12)),
                child: const Icon(Icons.coffee, color: Colors.white, size: 22),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Order #${1000 + i + 1}',
                        style: GoogleFonts.playfairDisplay(
                            fontWeight: FontWeight.w700, fontSize: 15,
                            color: AppColors.brownDark)),
                    Text('Completed',
                        style: GoogleFonts.lato(color: Colors.green, fontSize: 12)),
                  ],
                ),
              ),
              Text('+20 pts',
                  style: GoogleFonts.lato(
                      color: AppColors.accent, fontWeight: FontWeight.w600, fontSize: 13)),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── DELIVERY ADDRESS ──────────────────────────────────────────────────────────
class _DeliveryAddressPage extends StatefulWidget {
  const _DeliveryAddressPage();
  @override
  State<_DeliveryAddressPage> createState() => _DeliveryAddressPageState();
}

class _DeliveryAddressPageState extends State<_DeliveryAddressPage> {
  final _streetCtrl = TextEditingController();
  final _cityCtrl = TextEditingController();
  final _zipCtrl = TextEditingController();
  bool _saved = false;

  @override
  Widget build(BuildContext context) {
    return _SettingsPage(
      title: 'Delivery Address',
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.white, borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: AppColors.brownMedium.withOpacity(0.1),
                    blurRadius: 10, offset: const Offset(0, 4))],
              ),
              child: Column(
                children: [
                  _Field(ctrl: _streetCtrl, label: 'Street Address', icon: Icons.home_outlined),
                  const SizedBox(height: 12),
                  _Field(ctrl: _cityCtrl, label: 'City', icon: Icons.location_city_outlined),
                  const SizedBox(height: 12),
                  _Field(ctrl: _zipCtrl, label: 'ZIP Code', icon: Icons.pin_outlined,
                      type: TextInputType.number),
                ],
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  setState(() => _saved = true);
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text('Address saved!', style: GoogleFonts.lato()),
                    backgroundColor: Colors.green.shade700,
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ));
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.brown,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                ),
                child: Text('Save Address',
                    style: GoogleFonts.playfairDisplay(fontSize: 16, fontWeight: FontWeight.w700)),
              ),
            ),
            if (_saved)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.check_circle, color: Colors.green, size: 16),
                    const SizedBox(width: 6),
                    Text('Saved successfully',
                        style: GoogleFonts.lato(color: Colors.green, fontSize: 13)),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ─── PAYMENT METHODS ───────────────────────────────────────────────────────────
class _PaymentMethodsPage extends StatefulWidget {
  const _PaymentMethodsPage();
  @override
  State<_PaymentMethodsPage> createState() => _PaymentMethodsPageState();
}

class _PaymentMethodsPageState extends State<_PaymentMethodsPage> {
  int _selected = 0;
  bool _showAddForm = false;
  final _cardNumberCtrl = TextEditingController();
  final _cardNameCtrl = TextEditingController();
  final _expiryCtrl = TextEditingController();
  final _cvvCtrl = TextEditingController();

  final List<Map<String, dynamic>> _methods = [
    {'icon': Icons.credit_card, 'label': 'Visa •••• 4321', 'sub': 'Expires 12/27'},
    {'icon': Icons.account_balance_wallet_outlined, 'label': 'Apple Pay', 'sub': 'Connected'},
    {'icon': Icons.money, 'label': 'Cash on Delivery', 'sub': 'Pay when delivered'},
  ];

  void _addCard() {
    final num = _cardNumberCtrl.text.trim();
    if (num.length < 4) return;
    final last4 = num.substring(num.length - 4);
    setState(() {
      _methods.insert(0, {
        'icon': Icons.credit_card,
        'label': 'Card •••• $last4',
        'sub': 'Expires ${_expiryCtrl.text.trim()}',
      });
      _selected = 0;
      _showAddForm = false;
      _cardNumberCtrl.clear();
      _cardNameCtrl.clear();
      _expiryCtrl.clear();
      _cvvCtrl.clear();
    });
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text('Card added!', style: GoogleFonts.lato()),
      backgroundColor: Colors.green.shade700,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return _SettingsPage(
      title: 'Payment Methods',
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Cards list
          ..._methods.asMap().entries.map((e) {
            final i = e.key;
            final m = e.value;
            final isSelected = _selected == i;
            return GestureDetector(
              onTap: () => setState(() => _selected = i),
              child: Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                      color: isSelected ? AppColors.brown : Colors.transparent, width: 2),
                  boxShadow: [BoxShadow(color: AppColors.brownMedium.withOpacity(0.08),
                      blurRadius: 8, offset: const Offset(0, 2))],
                ),
                child: Row(
                  children: [
                    Container(
                      width: 44, height: 44,
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.brown : AppColors.greyLight,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(m['icon'] as IconData,
                          color: isSelected ? Colors.white : AppColors.brownMedium, size: 22),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(m['label'] as String,
                              style: GoogleFonts.lato(fontWeight: FontWeight.w600,
                                  fontSize: 14, color: AppColors.brownDark)),
                          Text(m['sub'] as String,
                              style: GoogleFonts.lato(color: AppColors.grey, fontSize: 12)),
                        ],
                      ),
                    ),
                    if (isSelected)
                      const Icon(Icons.check_circle, color: AppColors.brown, size: 22),
                  ],
                ),
              ),
            );
          }),

          const SizedBox(height: 8),

          // Add card button OR form
          if (!_showAddForm)
            OutlinedButton.icon(
              onPressed: () => setState(() => _showAddForm = true),
              icon: const Icon(Icons.add, color: AppColors.brown),
              label: Text('Add New Card',
                  style: GoogleFonts.lato(color: AppColors.brown, fontWeight: FontWeight.w600)),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: AppColors.brown),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              ),
            )
          else
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.white, borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: AppColors.brownMedium.withOpacity(0.1),
                    blurRadius: 10, offset: const Offset(0, 4))],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('New Card',
                      style: GoogleFonts.playfairDisplay(
                          fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.brownDark)),
                  const SizedBox(height: 16),
                  _Field(ctrl: _cardNumberCtrl, label: 'Card Number',
                      icon: Icons.credit_card, type: TextInputType.number),
                  const SizedBox(height: 12),
                  _Field(ctrl: _cardNameCtrl, label: 'Cardholder Name',
                      icon: Icons.person_outline),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _Field(ctrl: _expiryCtrl, label: 'MM/YY',
                            icon: Icons.calendar_today_outlined, type: TextInputType.number),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _Field(ctrl: _cvvCtrl, label: 'CVV',
                            icon: Icons.lock_outline, type: TextInputType.number),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => setState(() => _showAddForm = false),
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: AppColors.greyLight),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                          ),
                          child: Text('Cancel',
                              style: GoogleFonts.lato(
                                  color: AppColors.grey, fontWeight: FontWeight.w600)),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: _addCard,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.brown,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                          ),
                          child: Text('Add Card',
                              style: GoogleFonts.playfairDisplay(
                                  fontWeight: FontWeight.w700, fontSize: 15)),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

// ─── NOTIFICATIONS ─────────────────────────────────────────────────────────────
class _NotificationsPage extends StatefulWidget {
  const _NotificationsPage();
  @override
  State<_NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<_NotificationsPage> {
  bool _orders = true;
  bool _promos = true;
  bool _news = false;
  bool _sound = true;

  @override
  Widget build(BuildContext context) {
    return _SettingsPage(
      title: 'Notifications',
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _NotifSection(title: 'Push Notifications', children: [
            _NotifToggle(label: 'Order Updates',
                subtitle: 'Track your coffee orders in real time',
                value: _orders, onChanged: (v) => setState(() => _orders = v)),
            _NotifToggle(label: 'Promotions & Deals',
                subtitle: 'Get exclusive discounts and offers',
                value: _promos, onChanged: (v) => setState(() => _promos = v)),
            _NotifToggle(label: 'News & Updates',
                subtitle: 'New menu items and app features',
                value: _news, onChanged: (v) => setState(() => _news = v)),
          ]),
          const SizedBox(height: 16),
          _NotifSection(title: 'Sound & Vibration', children: [
            _NotifToggle(label: 'Notification Sound',
                subtitle: 'Play sound for alerts',
                value: _sound, onChanged: (v) => setState(() => _sound = v)),
          ]),
        ],
      ),
    );
  }
}

// ─── SHARED WIDGETS ────────────────────────────────────────────────────────────
class _SettingsPage extends StatelessWidget {
  final String title;
  final Widget child;
  const _SettingsPage({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.creamLight,
      appBar: AppBar(
        backgroundColor: AppColors.brown,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(title,
            style: GoogleFonts.playfairDisplay(
                color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700)),
      ),
      body: child,
    );
  }
}

class _Field extends StatelessWidget {
  final TextEditingController ctrl;
  final String label;
  final IconData icon;
  final TextInputType? type;
  const _Field({required this.ctrl, required this.label, required this.icon, this.type});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: AppColors.greyLight, borderRadius: BorderRadius.circular(14)),
      child: Row(
        children: [
          const SizedBox(width: 16),
          Icon(icon, color: AppColors.brownMedium, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: ctrl,
              keyboardType: type,
              style: GoogleFonts.lato(color: AppColors.brownDark),
              decoration: InputDecoration(
                hintText: label,
                hintStyle: GoogleFonts.lato(color: AppColors.grey),
                border: InputBorder.none, filled: false,
                contentPadding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ),
          const SizedBox(width: 16),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _InfoRow({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Icon(icon, color: AppColors.brownMedium, size: 20),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: GoogleFonts.lato(color: AppColors.grey, fontSize: 11)),
              Text(value, style: GoogleFonts.lato(
                  color: AppColors.brownDark, fontSize: 14, fontWeight: FontWeight.w600)),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  final String label;
  final String value;
  const _StatChip({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value,
            style: GoogleFonts.playfairDisplay(
                color: Colors.white, fontSize: 22, fontWeight: FontWeight.w700)),
        Text(label, style: GoogleFonts.lato(color: Colors.white70, fontSize: 12)),
      ],
    );
  }
}

class _MenuOption extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color? color;
  const _MenuOption({required this.icon, required this.label, required this.onTap, this.color});

  @override
  Widget build(BuildContext context) {
    final c = color ?? AppColors.brownDark;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Row(
          children: [
            Icon(icon, color: c, size: 22),
            const SizedBox(width: 16),
            Expanded(child: Text(label,
                style: GoogleFonts.lato(color: c, fontSize: 15, fontWeight: FontWeight.w500))),
            Icon(Icons.chevron_right, color: AppColors.grey, size: 20),
          ],
        ),
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Divider(height: 1, color: AppColors.greyLight),
    );
  }
}

class _NotifSection extends StatelessWidget {
  final String title;
  final List<Widget> children;
  const _NotifSection({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white, borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: AppColors.brownMedium.withOpacity(0.08),
            blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
            child: Text(title, style: GoogleFonts.playfairDisplay(
                fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.brownDark)),
          ),
          ...children,
        ],
      ),
    );
  }
}

class _NotifToggle extends StatelessWidget {
  final String label;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;
  const _NotifToggle(
      {required this.label, required this.subtitle, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: GoogleFonts.lato(
                    fontWeight: FontWeight.w600, fontSize: 14, color: AppColors.brownDark)),
                Text(subtitle, style: GoogleFonts.lato(color: AppColors.grey, fontSize: 12)),
              ],
            ),
          ),
          Switch(value: value, onChanged: onChanged, activeColor: AppColors.brown),
        ],
      ),
    );
  }
}