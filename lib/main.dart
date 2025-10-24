// lib/main.dart - VFit Complete - All Features
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';
import 'package:geocoding/geocoding.dart' as geo;
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:fluttertoast/fluttertoast.dart';

void main() => runApp(const VFitApp());

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.dark;
  ThemeMode get themeMode => _themeMode;
  bool get isDarkMode => _themeMode == ThemeMode.dark;
  void toggleTheme(bool isDark) {
    _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }
}

class VFitApp extends StatefulWidget {
  const VFitApp({super.key});
  @override
  State<VFitApp> createState() => _VFitAppState();
}

class _VFitAppState extends State<VFitApp> {
  final ThemeProvider _themeProvider = ThemeProvider();
  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _themeProvider,
      builder: (context, child) {
        return MaterialApp(
          title: 'VFit',
          debugShowCheckedModeBanner: false,
          themeMode: _themeProvider.themeMode,
          darkTheme: ThemeData(
            brightness: Brightness.dark,
            scaffoldBackgroundColor: const Color(0xFF08060A),
            colorScheme: const ColorScheme.dark(
              primary: Color(0xFF00E5FF),
              secondary: Color(0xFFFF00D6),
            ),
            useMaterial3: true,
          ),
          theme: ThemeData(
            brightness: Brightness.light,
            scaffoldBackgroundColor: Colors.grey[50],
            colorScheme: ColorScheme.light(
              primary: Colors.deepPurple,
              secondary: Colors.pinkAccent,
            ),
            useMaterial3: true,
          ),
          home: LoginPage(themeProvider: _themeProvider),
        );
      },
    );
  }
}

class Session {
  static String role = 'user';
  static String? email;
  static void clear() {
    role = 'user';
    email = null;
  }
}

class GymCenter {
  final String id, name, address, phone;
  final List<String> sportTypes, images;
  final double lat, lng, pricePerSession, rating;
  GymCenter({
    required this.id,
    required this.name,
    required this.sportTypes,
    required this.address,
    required this.lat,
    required this.lng,
    required this.phone,
    required this.images,
    required this.pricePerSession,
    this.rating = 4.5,
  });
}

class Booking {
  final String id, gymId, userId, status;
  final DateTime dateTime;
  Booking({
    required this.id,
    required this.gymId,
    required this.userId,
    required this.dateTime,
    this.status = 'Confirmed',
  });
}

class DataStore {
  static final DataStore instance = DataStore._();
  DataStore._();
  final List<GymCenter> gyms = [
    GymCenter(
      id: '1',
      name: 'FitHub Elite',
      sportTypes: ['Gym', 'CrossFit'],
      address: 'Koramangala, Bangalore',
      lat: 12.9352,
      lng: 77.6245,
      phone: '+91 9876543210',
      images: [
        'https://images.unsplash.com/photo-1534438327276-14e5300c3a48?w=800'
      ],
      pricePerSession: 500,
      rating: 4.8,
    ),
    GymCenter(
      id: '2',
      name: 'SportZone Arena',
      sportTypes: ['Badminton', 'Tennis'],
      address: 'Indiranagar, Bangalore',
      lat: 12.9716,
      lng: 77.6412,
      phone: '+91 9876543211',
      images: [
        'https://images.unsplash.com/photo-1626224583764-f87db24ac4ea?w=800'
      ],
      pricePerSession: 400,
      rating: 4.6,
    ),
    GymCenter(
      id: '3',
      name: 'Aqua Sports Club',
      sportTypes: ['Swimming', 'Water Polo'],
      address: 'Whitefield, Bangalore',
      lat: 12.9698,
      lng: 77.7499,
      phone: '+91 9876543212',
      images: [
        'https://images.unsplash.com/photo-1576610616656-d3aa5d1f4534?w=800'
      ],
      pricePerSession: 350,
      rating: 4.7,
    ),
  ];
  final List<Booking> bookings = [];
  void addBooking(Booking b) => bookings.add(b);
  void removeBooking(Booking b) => bookings.remove(b);
}

class LoginPage extends StatefulWidget {
  final ThemeProvider themeProvider;
  const LoginPage({super.key, required this.themeProvider});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String selectedRole = 'user';
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  @override
  void dispose() {
    emailCtrl.dispose();
    passCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cyan = Theme.of(context).colorScheme.primary;
    final magenta = Theme.of(context).colorScheme.secondary;
    return Scaffold(
      body: SafeArea(
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: isDark
                  ? [const Color(0xFF050406), const Color(0xFF0B0720)]
                  : [Colors.white, Colors.grey[100]!],
            ),
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 40),
                Container(
                  height: 100,
                  width: 100,
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF0D0D10) : Colors.grey[200],
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: cyan.withOpacity(0.5),
                        blurRadius: 30,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: Icon(Icons.fitness_center,
                      color: isDark ? Colors.white : cyan, size: 50),
                ),
                const SizedBox(height: 20),
                ShaderMask(
                  shaderCallback: (bounds) =>
                      LinearGradient(colors: [cyan, magenta])
                          .createShader(bounds),
                  child: Text(
                    'VFit',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.black,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Your Ultimate Fitness Companion',
                  style: TextStyle(
                    color: isDark ? Colors.white54 : Colors.grey[600],
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 32),
                TextField(
                  controller: emailCtrl,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.email, color: cyan),
                    hintText: 'Email',
                    hintStyle: TextStyle(
                        color: isDark ? Colors.white54 : Colors.grey[600]),
                    filled: true,
                    fillColor:
                        isDark ? const Color(0x1AFFFFFF) : Colors.grey[100],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(color: cyan.withOpacity(0.3)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(color: cyan, width: 2),
                    ),
                  ),
                  style: TextStyle(color: isDark ? Colors.white : Colors.black),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: passCtrl,
                  obscureText: true,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.lock, color: magenta),
                    hintText: 'Password',
                    hintStyle: TextStyle(
                        color: isDark ? Colors.white54 : Colors.grey[600]),
                    filled: true,
                    fillColor:
                        isDark ? const Color(0x1AFFFFFF) : Colors.grey[100],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(color: magenta.withOpacity(0.3)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(color: magenta, width: 2),
                    ),
                  ),
                  style: TextStyle(color: isDark ? Colors.white : Colors.black),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ChoiceChip(
                      label: const Text('User'),
                      selected: selectedRole == 'user',
                      selectedColor: cyan.withOpacity(0.3),
                      onSelected: (_) => setState(() => selectedRole = 'user'),
                    ),
                    const SizedBox(width: 12),
                    ChoiceChip(
                      label: const Text('Trainer'),
                      selected: selectedRole == 'trainer',
                      selectedColor: magenta.withOpacity(0.3),
                      onSelected: (_) =>
                          setState(() => selectedRole = 'trainer'),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: [cyan, magenta]),
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: cyan.withOpacity(0.5),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      minimumSize: const Size.fromHeight(50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    onPressed: () {
                      Session.role = selectedRole;
                      Session.email = emailCtrl.text.isEmpty
                          ? 'user@vfit.com'
                          : emailCtrl.text;
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              RootPage(themeProvider: widget.themeProvider),
                        ),
                      );
                    },
                    child: const Text(
                      'Continue',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class RootPage extends StatefulWidget {
  final ThemeProvider themeProvider;
  const RootPage({super.key, required this.themeProvider});
  @override
  State<RootPage> createState() => _RootPageState();
}

class _RootPageState extends State<RootPage> {
  int _index = 0;
  late final List<Widget> pages;
  late final List<NavigationDestination> navItems;
  @override
  void initState() {
    super.initState();
    if (Session.role == 'trainer') {
      pages = [
        const TrainerPage(),
        const BookingsPage(),
        ProfilePage(themeProvider: widget.themeProvider),
      ];
      navItems = const [
        NavigationDestination(
            icon: Icon(Icons.fitness_center), label: 'Post Gym'),
        NavigationDestination(
            icon: Icon(Icons.calendar_month), label: 'Bookings'),
        NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
      ];
    } else {
      pages = [
        const ExplorePage(),
        const MapsScreen(),
        const PaymentScreen(),
        const BookingsPage(),
        ProfilePage(themeProvider: widget.themeProvider),
      ];
      navItems = const [
        NavigationDestination(icon: Icon(Icons.explore), label: 'Explore'),
        NavigationDestination(icon: Icon(Icons.map), label: 'Maps'),
        NavigationDestination(icon: Icon(Icons.payment), label: 'Payment'),
        NavigationDestination(
            icon: Icon(Icons.calendar_month), label: 'Bookings'),
        NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
      ];
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: navItems,
        backgroundColor: isDark ? const Color(0xFF0B0B10) : Colors.white,
        indicatorColor: Theme.of(context).colorScheme.primary.withOpacity(0.2),
      ),
    );
  }
}

class MapsScreen extends StatefulWidget {
  const MapsScreen({super.key});
  @override
  State<MapsScreen> createState() => _MapsScreenState();
}

class _MapsScreenState extends State<MapsScreen> {
  GoogleMapController? _mapController;
  final Location _location = Location();
  LatLng _currentPosition = const LatLng(12.9716, 77.5946);
  bool _isLoading = true;
  String _address = 'Fetching location...';
  Set<Marker> _markers = {};

  @override
  void initState() {
    super.initState();
    _initializeLocation();
  }

  Future<void> _initializeLocation() async {
    bool serviceEnabled = await _location.serviceEnabled();
    if (!serviceEnabled) {
      serviceEnabled = await _location.requestService();
      if (!serviceEnabled) {
        setState(() {
          _isLoading = false;
          _address = 'Location service disabled';
        });
        return;
      }
    }
    PermissionStatus permissionGranted = await _location.hasPermission();
    if (permissionGranted == PermissionStatus.denied) {
      permissionGranted = await _location.requestPermission();
      if (permissionGranted != PermissionStatus.granted) {
        setState(() {
          _isLoading = false;
          _address = 'Location permission denied';
        });
        return;
      }
    }
    try {
      LocationData locationData = await _location.getLocation();
      if (locationData.latitude != null && locationData.longitude != null) {
        setState(() {
          _currentPosition =
              LatLng(locationData.latitude!, locationData.longitude!);
          _isLoading = false;
        });
        _updateMarker(_currentPosition);
        _getAddressFromLatLng(_currentPosition);
        _mapController
            ?.animateCamera(CameraUpdate.newLatLngZoom(_currentPosition, 15.0));
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
        _address = 'Error: $e';
      });
    }
    _location.onLocationChanged.listen((LocationData locationData) {
      if (locationData.latitude != null && locationData.longitude != null) {
        setState(() {
          _currentPosition =
              LatLng(locationData.latitude!, locationData.longitude!);
        });
        _updateMarker(_currentPosition);
      }
    });
  }

  void _updateMarker(LatLng position) {
    setState(() {
      _markers = {
        Marker(
          markerId: const MarkerId('current_location'),
          position: position,
          infoWindow: InfoWindow(title: 'Your Location', snippet: _address),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
        ),
      };
    });
  }

  Future<void> _getAddressFromLatLng(LatLng position) async {
    try {
      List<geo.Placemark> placemarks = await geo.placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );
      if (placemarks.isNotEmpty) {
        geo.Placemark place = placemarks[0];
        setState(() {
          _address =
              '${place.street}, ${place.subLocality}, ${place.locality}, ${place.postalCode}';
        });
      }
    } catch (e) {
      setState(() {
        _address =
            'Lat: ${position.latitude.toStringAsFixed(4)}, Lng: ${position.longitude.toStringAsFixed(4)}';
      });
    }
  }

  void _onMapCreated(GoogleMapController controller) {
    _mapController = controller;
  }

  @override
  void dispose() {
    _mapController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cyan = Theme.of(context).colorScheme.primary;
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                ShaderMask(
                  shaderCallback: (bounds) => LinearGradient(
                    colors: [cyan, Theme.of(context).colorScheme.secondary],
                  ).createShader(bounds),
                  child: Text(
                    'Nearby Gyms',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.black,
                    ),
                  ),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.my_location),
                  onPressed: () {
                    _mapController?.animateCamera(
                        CameraUpdate.newLatLngZoom(_currentPosition, 15.0));
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child: _isLoading
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircularProgressIndicator(color: cyan),
                        const SizedBox(height: 16),
                        const Text('Loading map...'),
                      ],
                    ),
                  )
                : Stack(
                    children: [
                      GoogleMap(
                        onMapCreated: _onMapCreated,
                        initialCameraPosition: CameraPosition(
                          target: _currentPosition,
                          zoom: 15.0,
                        ),
                        myLocationEnabled: true,
                        myLocationButtonEnabled: false,
                        mapType: MapType.normal,
                        markers: _markers,
                        onTap: (LatLng position) {
                          setState(() => _currentPosition = position);
                          _updateMarker(position);
                          _getAddressFromLatLng(position);
                        },
                      ),
                      Positioned(
                        bottom: 16,
                        left: 16,
                        right: 16,
                        child: Card(
                          color:
                              isDark ? const Color(0xFF0B0B10) : Colors.white,
                          elevation: 4,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(Icons.location_on, color: cyan),
                                    const SizedBox(width: 8),
                                    const Text(
                                      'Current Location',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(_address,
                                    style: const TextStyle(fontSize: 14)),
                                const SizedBox(height: 4),
                                Text(
                                  'Lat: ${_currentPosition.latitude.toStringAsFixed(6)}, Lng: ${_currentPosition.longitude.toStringAsFixed(6)}',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: isDark
                                        ? Colors.grey[600]
                                        : Colors.grey[500],
                                  ),
                                ),
                              ],
                            ),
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

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});
  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  late Razorpay _razorpay;
  final _amountController = TextEditingController();
  static const String razorpayKey = 'rzp_test_RV3VHh8EFbo5QJ';

  @override
  void initState() {
    super.initState();
    _razorpay = Razorpay();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
  }

  @override
  void dispose() {
    _razorpay.clear();
    _amountController.dispose();
    super.dispose();
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) {
    Fluttertoast.showToast(
      msg: "Payment Success! 🎉",
      backgroundColor: Colors.green,
      textColor: Colors.white,
    );
    if (mounted) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          backgroundColor: Theme.of(context).brightness == Brightness.dark
              ? const Color(0xFF0B0B10)
              : Colors.white,
          title: const Row(
            children: [
              Icon(Icons.check_circle, color: Colors.green, size: 32),
              SizedBox(width: 12),
              Text('Payment Successful'),
            ],
          ),
          content: Text('Payment ID: ${response.paymentId}'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    Fluttertoast.showToast(
      msg: "Payment Failed ❌",
      backgroundColor: Colors.red,
    );
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    Fluttertoast.showToast(msg: "Wallet: ${response.walletName}");
  }

  void _openCheckout(double amount, String planName) {
    try {
      _razorpay.open({
        'key': razorpayKey,
        'amount': (amount * 100).toInt(),
        'name': 'VFit',
        'description': planName,
        'prefill': {
          'contact': '9876543210',
          'email': Session.email ?? 'customer@vfit.com'
        },
        'theme': {'color': '#9C27B0'},
        'currency': 'INR',
      });
    } catch (e) {
      Fluttertoast.showToast(msg: "Error: $e", backgroundColor: Colors.red);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cyan = Theme.of(context).colorScheme.primary;
    final magenta = Theme.of(context).colorScheme.secondary;
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ShaderMask(
              shaderCallback: (bounds) =>
                  LinearGradient(colors: [cyan, magenta]).createShader(bounds),
              child: Text(
                'Subscription Plans',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : Colors.black,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [cyan, magenta]),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Column(
                children: [
                  Icon(Icons.card_membership, size: 64, color: Colors.white),
                  SizedBox(height: 16),
                  Text(
                    'Choose Your Plan',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            _buildPlanCard(
                'Basic Plan',
                999,
                ['Workouts', 'Tracking', 'Support'],
                Colors.blue,
                false,
                isDark),
            const SizedBox(height: 16),
            _buildPlanCard(
                'Premium Plan',
                2999,
                ['All Basic', 'Advanced', 'Nutrition'],
                Colors.purple,
                true,
                isDark),
            const SizedBox(height: 16),
            _buildPlanCard('Pro Plan', 4999, ['All Premium', 'Trainer', '24/7'],
                Colors.orange, false, isDark),
            const SizedBox(height: 32),
            TextField(
              controller: _amountController,
              keyboardType: TextInputType.number,
              style: TextStyle(color: isDark ? Colors.white : Colors.black),
              decoration: InputDecoration(
                labelText: 'Custom Amount (₹)',
                prefixIcon: Icon(Icons.currency_rupee, color: cyan),
                filled: true,
                fillColor: isDark ? const Color(0x1AFFFFFF) : Colors.grey[100],
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [cyan, magenta]),
                borderRadius: BorderRadius.circular(12),
              ),
              child: ElevatedButton(
                onPressed: () {
                  final amount = double.tryParse(_amountController.text);
                  if (amount != null && amount > 0) {
                    _openCheckout(amount, 'Custom');
                  } else {
                    Fluttertoast.showToast(
                        msg: "Enter valid amount", backgroundColor: Colors.red);
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text('Pay Now',
                    style: TextStyle(
                        fontSize: 16,
                        color: Colors.white,
                        fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlanCard(String title, int price, List<String> features,
      Color color, bool popular, bool isDark) {
    return Card(
      color: isDark ? const Color(0xFF0B0B10) : Colors.white,
      elevation: popular ? 8 : 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: popular ? BorderSide(color: color, width: 2) : BorderSide.none,
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(title,
                        style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: color)),
                    Text('₹$price',
                        style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: color)),
                  ],
                ),
                const SizedBox(height: 20),
                ...features.map((f) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Row(
                        children: [
                          Icon(Icons.check_circle, size: 20, color: color),
                          const SizedBox(width: 12),
                          Text(f),
                        ],
                      ),
                    )),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                          colors: [color, color.withOpacity(0.7)]),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ElevatedButton(
                      onPressed: () => _openCheckout(price.toDouble(), title),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: Text(popular ? 'Choose Premium' : 'Select Plan',
                          style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white)),
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (popular)
            Positioned(
              top: 0,
              right: 0,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                decoration: BoxDecoration(
                  gradient:
                      LinearGradient(colors: [color, color.withOpacity(0.7)]),
                  borderRadius: const BorderRadius.only(
                      topRight: Radius.circular(16),
                      bottomLeft: Radius.circular(16)),
                ),
                child: const Text('POPULAR',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold)),
              ),
            ),
        ],
      ),
    );
  }
}

class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});
  @override
  Widget build(BuildContext context) {
    final gyms = DataStore.instance.gyms;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cyan = Theme.of(context).colorScheme.primary;
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                ShaderMask(
                  shaderCallback: (bounds) => LinearGradient(colors: [
                    cyan,
                    Theme.of(context).colorScheme.secondary
                  ]).createShader(bounds),
                  child: Text('Explore',
                      style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.black)),
                ),
                const Spacer(),
                IconButton(icon: const Icon(Icons.search), onPressed: () {}),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: gyms.length,
              itemBuilder: (_, i) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: GymCard(gym: gyms[i]),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class GymCard extends StatelessWidget {
  final GymCenter gym;
  const GymCard({super.key, required this.gym});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cyan = Theme.of(context).colorScheme.primary;
    final magenta = Theme.of(context).colorScheme.secondary;
    return Card(
      color: isDark ? const Color(0xFF0B0B10) : Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 8,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            child: Stack(
              children: [
                Image.network(
                  gym.images.first,
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    height: 180,
                    color: isDark ? const Color(0xFF1A1A2E) : Colors.grey[300],
                    child: Center(
                        child: Icon(Icons.fitness_center,
                            size: 60,
                            color: isDark ? Colors.white54 : Colors.grey[600])),
                  ),
                ),
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                        gradient: LinearGradient(colors: [cyan, magenta]),
                        borderRadius: BorderRadius.circular(20)),
                    child: Row(
                      children: [
                        const Icon(Icons.star, size: 16, color: Colors.white),
                        const SizedBox(width: 4),
                        Text(gym.rating.toString(),
                            style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.white)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(gym.name,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 20)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.location_on, size: 16, color: cyan),
                    const SizedBox(width: 4),
                    Expanded(
                        child: Text(gym.address,
                            style: TextStyle(
                                color: isDark
                                    ? Colors.white54
                                    : Colors.grey[600]))),
                  ],
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: gym.sportTypes
                      .map((s) => Chip(
                          label: Text(s, style: const TextStyle(fontSize: 12)),
                          backgroundColor: magenta.withOpacity(0.2),
                          side: BorderSide.none))
                      .toList(),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Text('₹${gym.pricePerSession.toStringAsFixed(0)}',
                        style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: cyan)),
                    Text('/session',
                        style: TextStyle(
                            color: isDark ? Colors.white54 : Colors.grey[600])),
                    const Spacer(),
                    Container(
                      decoration: BoxDecoration(
                          gradient: LinearGradient(colors: [cyan, magenta]),
                          borderRadius: BorderRadius.circular(12)),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent),
                        onPressed: () => _showBookingDialog(context, gym),
                        child: const Text('Book Now',
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.white)),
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

  void _showBookingDialog(BuildContext context, GymCenter gym) {
    DateTime? selectedDate;
    TimeOfDay? selectedTime;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => Dialog(
          backgroundColor: isDark ? const Color(0xFF0B0B10) : Colors.white,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Book ${gym.name}',
                    style: const TextStyle(
                        fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 20),
                ListTile(
                  leading: const Icon(Icons.calendar_today),
                  title: const Text('Select Date'),
                  subtitle: Text(selectedDate != null
                      ? selectedDate.toString().split(' ')[0]
                      : 'Choose date'),
                  onTap: () async {
                    final date = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime.now(),
                        lastDate: DateTime.now().add(const Duration(days: 30)));
                    if (date != null) setState(() => selectedDate = date);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.access_time),
                  title: const Text('Select Time'),
                  subtitle: Text(selectedTime != null
                      ? selectedTime!.format(context)
                      : 'Choose time'),
                  onTap: () async {
                    final time = await showTimePicker(
                        context: context, initialTime: TimeOfDay.now());
                    if (time != null) setState(() => selectedTime = time);
                  },
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                        child: TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Cancel'))),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                            gradient: LinearGradient(colors: [
                              Theme.of(context).colorScheme.primary,
                              Theme.of(context).colorScheme.secondary
                            ]),
                            borderRadius: BorderRadius.circular(12)),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              shadowColor: Colors.transparent),
                          onPressed: () {
                            if (selectedDate == null || selectedTime == null) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                      content: Text('Select date and time'),
                                      backgroundColor: Colors.red));
                              return;
                            }
                            DataStore.instance.addBooking(Booking(
                                id: DateTime.now().toString(),
                                gymId: gym.id,
                                userId: Session.email ?? 'user',
                                dateTime: DateTime(
                                    selectedDate!.year,
                                    selectedDate!.month,
                                    selectedDate!.day,
                                    selectedTime!.hour,
                                    selectedTime!.minute)));
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                                content: Text('Booked ${gym.name}!'),
                                backgroundColor: Colors.green));
                          },
                          child: const Text('Confirm',
                              style: TextStyle(color: Colors.white)),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class TrainerPage extends StatefulWidget {
  const TrainerPage({super.key});
  @override
  State<TrainerPage> createState() => _TrainerPageState();
}

class _TrainerPageState extends State<TrainerPage> {
  final name = TextEditingController();
  final addr = TextEditingController();
  final price = TextEditingController();
  final phone = TextEditingController();
  String sport = 'Gym';

  @override
  void dispose() {
    name.dispose();
    addr.dispose();
    price.dispose();
    phone.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final gyms = DataStore.instance.gyms;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cyan = Theme.of(context).colorScheme.primary;
    final magenta = Theme.of(context).colorScheme.secondary;
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ShaderMask(
              shaderCallback: (bounds) =>
                  LinearGradient(colors: [cyan, magenta]).createShader(bounds),
              child: Text('Post Gym',
                  style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.black)),
            ),
            const SizedBox(height: 20),
            _field(name, 'Gym Name', Icons.fitness_center, isDark),
            const SizedBox(height: 12),
            _field(addr, 'Address', Icons.location_on, isDark),
            const SizedBox(height: 12),
            _field(phone, 'Phone', Icons.phone, isDark),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                    child:
                        _field(price, 'Price', Icons.currency_rupee, isDark)),
                const SizedBox(width: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                      color:
                          isDark ? const Color(0x1AFFFFFF) : Colors.grey[100],
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: cyan.withOpacity(0.3))),
                  child: DropdownButton<String>(
                    value: sport,
                    dropdownColor:
                        isDark ? const Color(0xFF0B0B10) : Colors.white,
                    underline: Container(),
                    items: [
                      'Gym',
                      'Badminton',
                      'Tennis',
                      'Football',
                      'Swimming'
                    ]
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                    onChanged: (v) => setState(() => sport = v ?? 'Gym'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [cyan, magenta]),
                  borderRadius: BorderRadius.circular(14)),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    padding: const EdgeInsets.symmetric(vertical: 16)),
                onPressed: () {
                  if (name.text.isEmpty ||
                      addr.text.isEmpty ||
                      price.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                        content: Text('Fill all fields'),
                        backgroundColor: Colors.red));
                    return;
                  }
                  DataStore.instance.gyms.add(GymCenter(
                    id: DateTime.now().millisecondsSinceEpoch.toString(),
                    name: name.text,
                    sportTypes: [sport],
                    address: addr.text,
                    lat: 12.97 + (DateTime.now().millisecond % 100) / 1000,
                    lng: 77.59 + (DateTime.now().millisecond % 100) / 1000,
                    phone: phone.text.isEmpty ? '+91 9000000000' : phone.text,
                    images: [
                      'https://images.unsplash.com/photo-1534438327276-14e5300c3a48?w=800'
                    ],
                    pricePerSession: double.tryParse(price.text) ?? 300,
                  ));
                  setState(() {
                    name.clear();
                    addr.clear();
                    phone.clear();
                    price.clear();
                  });
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                      content: Text('Gym posted!'),
                      backgroundColor: Colors.green));
                },
                child: const Text('Post Gym',
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white)),
              ),
            ),
            const SizedBox(height: 24),
            Text('Your Gyms (${gyms.length})',
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: gyms.length,
              itemBuilder: (_, i) => Card(
                color: isDark ? const Color(0xFF0B0B10) : Colors.white,
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: CircleAvatar(
                      backgroundColor: cyan.withOpacity(0.2),
                      child: Icon(Icons.fitness_center, color: cyan)),
                  title: Text(gyms[i].name),
                  subtitle: Text(gyms[i].sportTypes.join(', ')),
                  trailing: Text(
                      '₹${gyms[i].pricePerSession.toStringAsFixed(0)}',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, color: cyan)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _field(
          TextEditingController c, String h, IconData icon, bool isDark) =>
      TextField(
        controller: c,
        style: TextStyle(color: isDark ? Colors.white : Colors.black),
        decoration: InputDecoration(
          hintText: h,
          hintStyle:
              TextStyle(color: isDark ? Colors.white54 : Colors.grey[600]),
          prefixIcon: Icon(icon, color: Theme.of(context).colorScheme.primary),
          filled: true,
          fillColor: isDark ? const Color(0x1AFFFFFF) : Colors.grey[100],
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none),
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(
                  color:
                      Theme.of(context).colorScheme.primary.withOpacity(0.3))),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(
                  color: Theme.of(context).colorScheme.primary, width: 2)),
        ),
      );
}

class BookingsPage extends StatefulWidget {
  const BookingsPage({super.key});
  @override
  State<BookingsPage> createState() => _BookingsPageState();
}

class _BookingsPageState extends State<BookingsPage> {
  @override
  Widget build(BuildContext context) {
    final bookings = DataStore.instance.bookings;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cyan = Theme.of(context).colorScheme.primary;
    final magenta = Theme.of(context).colorScheme.secondary;
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                ShaderMask(
                  shaderCallback: (bounds) =>
                      LinearGradient(colors: [cyan, magenta])
                          .createShader(bounds),
                  child: Text('My Bookings',
                      style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.black)),
                ),
                const Spacer(),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                      gradient: LinearGradient(colors: [cyan, magenta]),
                      borderRadius: BorderRadius.circular(20)),
                  child: Text('${bookings.length} Total',
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, color: Colors.white)),
                ),
              ],
            ),
          ),
          Expanded(
            child: bookings.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.calendar_today,
                            size: 80, color: cyan.withOpacity(0.3)),
                        const SizedBox(height: 16),
                        Text('No bookings yet',
                            style: TextStyle(
                                fontSize: 18,
                                color: isDark
                                    ? Colors.white54
                                    : Colors.grey[600])),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: bookings.length,
                    itemBuilder: (_, i) {
                      final booking = bookings[i];
                      final gym = DataStore.instance.gyms.firstWhere(
                          (g) => g.id == booking.gymId,
                          orElse: () => DataStore.instance.gyms.first);
                      return Card(
                        color: isDark ? const Color(0xFF0B0B10) : Colors.white,
                        margin: const EdgeInsets.only(bottom: 12),
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(16),
                          leading: Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                gradient:
                                    LinearGradient(colors: [cyan, magenta])),
                            child: const Icon(Icons.fitness_center,
                                color: Colors.white, size: 30),
                          ),
                          title: Text(gym.name,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16)),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  Icon(Icons.calendar_today,
                                      size: 14, color: cyan),
                                  const SizedBox(width: 4),
                                  Text(
                                      booking.dateTime.toString().split(' ')[0],
                                      style: TextStyle(
                                          color: isDark
                                              ? Colors.white54
                                              : Colors.grey[600])),
                                ],
                              ),
                            ],
                          ),
                          trailing: IconButton(
                            icon: Icon(Icons.cancel_outlined,
                                color: Colors.red.shade300),
                            onPressed: () {
                              showDialog(
                                context: context,
                                builder: (context) => AlertDialog(
                                  backgroundColor: isDark
                                      ? const Color(0xFF0B0B10)
                                      : Colors.white,
                                  title: const Text('Cancel Booking?'),
                                  content: Text('Cancel ${gym.name}?'),
                                  actions: [
                                    TextButton(
                                        onPressed: () => Navigator.pop(context),
                                        child: const Text('No')),
                                    ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.red),
                                      onPressed: () {
                                        setState(() => DataStore.instance
                                            .removeBooking(booking));
                                        Navigator.pop(context);
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(const SnackBar(
                                                content: Text('Cancelled'),
                                                backgroundColor: Colors.red));
                                      },
                                      child: const Text('Yes'),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class ProfilePage extends StatelessWidget {
  final ThemeProvider themeProvider;
  const ProfilePage({super.key, required this.themeProvider});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cyan = Theme.of(context).colorScheme.primary;
    final magenta = Theme.of(context).colorScheme.secondary;
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ShaderMask(
              shaderCallback: (bounds) =>
                  LinearGradient(colors: [cyan, magenta]).createShader(bounds),
              child: Text('Profile',
                  style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.black)),
            ),
            const SizedBox(height: 30),
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [cyan, magenta]),
                  shape: BoxShape.circle),
              child: Container(
                padding: const EdgeInsets.all(30),
                decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF0B0B10) : Colors.grey[100],
                    shape: BoxShape.circle),
                child: Icon(
                    Session.role == 'trainer'
                        ? Icons.fitness_center
                        : Icons.person,
                    size: 60,
                    color: isDark ? Colors.white : cyan),
              ),
            ),
            const SizedBox(height: 20),
            Text(Session.email ?? 'Guest',
                style:
                    const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [cyan, magenta]),
                  borderRadius: BorderRadius.circular(20)),
              child: Text(Session.role.toUpperCase(),
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, color: Colors.white)),
            ),
            const SizedBox(height: 30),
            Card(
              color: isDark ? const Color(0xFF0B0B10) : Colors.white,
              margin: const EdgeInsets.only(bottom: 12),
              child: SwitchListTile(
                secondary: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      color: cyan.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(10)),
                  child: Icon(isDark ? Icons.dark_mode : Icons.light_mode,
                      color: cyan),
                ),
                title: const Text('Dark Mode',
                    style: TextStyle(fontWeight: FontWeight.w600)),
                subtitle: Text(isDark ? 'Dark enabled' : 'Light enabled',
                    style: TextStyle(
                        color: isDark ? Colors.white54 : Colors.grey[600])),
                value: isDark,
                onChanged: (v) => themeProvider.toggleTheme(v),
              ),
            ),
            _buildMenuItem(context, Icons.person_outline, 'Edit Profile', cyan,
                isDark, () {}),
            _buildMenuItem(
                context, Icons.settings, 'Settings', magenta, isDark, () {}),
            _buildMenuItem(context, Icons.help_outline, 'Help', Colors.orange,
                isDark, () {}),
            _buildMenuItem(
                context, Icons.info_outline, 'About', Colors.blue, isDark, () {
              showAboutDialog(
                  context: context,
                  applicationName: 'VFit',
                  applicationVersion: '1.0.0',
                  applicationIcon: const Icon(Icons.fitness_center));
            }),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                  gradient: const LinearGradient(
                      colors: [Colors.red, Colors.redAccent]),
                  borderRadius: BorderRadius.circular(14)),
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    padding: const EdgeInsets.symmetric(vertical: 16)),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      backgroundColor:
                          isDark ? const Color(0xFF0B0B10) : Colors.white,
                      title: const Text('Logout'),
                      content: const Text('Sure?'),
                      actions: [
                        TextButton(
                            onPressed: () => Navigator.pop(ctx),
                            child: const Text('Cancel')),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red),
                          onPressed: () {
                            Session.clear();
                            Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => LoginPage(
                                        themeProvider: themeProvider)),
                                (r) => false);
                          },
                          child: const Text('Logout'),
                        ),
                      ],
                    ),
                  );
                },
                icon: const Icon(Icons.logout, color: Colors.white),
                label: const Text('Logout',
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _buildMenuItem(BuildContext context, IconData icon,
      String title, Color color, bool isDark, VoidCallback onTap) {
    return Card(
      color: isDark ? const Color(0xFF0B0B10) : Colors.white,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(10)),
          child: Icon(icon, color: color),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        trailing: Icon(Icons.arrow_forward_ios, size: 16, color: color),
        onTap: onTap,
      ),
    );
  }
}
