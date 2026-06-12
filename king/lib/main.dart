import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:king/logo_painter.dart';
import 'package:king/custom_vectors.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'King Fill - Skip the Filling Station Line',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFFB300),
          primary: const Color(0xFFFFB300),
          secondary: const Color(0xFF0A1C2A),
        ),
        textTheme: GoogleFonts.outfitTextTheme(Theme.of(context).textTheme),
        useMaterial3: true,
      ),
      home: const KingFillLandingPage(),
    );
  }
}

class KingFillLandingPage extends StatefulWidget {
  const KingFillLandingPage({super.key});

  @override
  State<KingFillLandingPage> createState() => _KingFillLandingPageState();
}

class _KingFillLandingPageState extends State<KingFillLandingPage> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();

  final GlobalKey _howItWorksKey = GlobalKey();
  final GlobalKey _featuresKey = GlobalKey();
  final GlobalKey _footerKey = GlobalKey();

  String _activeSection = 'how_it_works';

  void _scrollToSection(GlobalKey key) {
    if (key == _howItWorksKey) {
      setState(() => _activeSection = 'how_it_works');
    } else if (key == _featuresKey) {
      setState(() => _activeSection = 'our_services');
    } else {
      setState(() => _activeSection = 'none');
    }
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(seconds: 1),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          title: Row(
            children: [
              const Icon(Icons.check_circle, color: Colors.green, size: 28),
              const SizedBox(width: 8),
              Text(
                'Success!',
                style: TextStyle(
                  fontFamily: 'Outfit',
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF0A1C2A),
                ),
              ),
            ],
          ),
          content: Text(
            'Thank you, ${_nameController.text}! You have been added to the King Fill early access list in ${_locationController.text}.',
            style: const TextStyle(fontSize: 16),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _nameController.clear();
                _phoneController.clear();
                _locationController.clear();
              },
              child: const Text(
                'Great',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      );
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _nameController.dispose();
    _phoneController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFDF8),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(80.0),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
          child: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth > 800;
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Logo
                    const KingFillLogo(size: 50, fontSize: 22),

                    // Nav items (Desktop)
                    if (isWide)
                      Row(
                        children: [
                          _NavBarLink(
                            text: 'How it works',
                            onTap: () => _scrollToSection(_howItWorksKey),
                            isActive: _activeSection == 'how_it_works',
                          ),
                          const SizedBox(width: 24),
                          _NavBarLink(
                            text: 'Our Services',
                            onTap: () => _scrollToSection(_featuresKey),
                            isActive: _activeSection == 'our_services',
                          ),
                          const SizedBox(width: 32),
                          _HoverButton(
                            text: 'Join Waitlist',
                            onPressed: () => _scrollToSection(_footerKey),
                          ),
                        ],
                      )
                    else
                      // Hamburger Menu (Mobile)
                      IconButton(
                        icon: const Icon(
                          Icons.menu,
                          color: Color(0xFF0A1C2A),
                          size: 28,
                        ),
                        onPressed: () {
                          Scaffold.of(context).openEndDrawer();
                        },
                      ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
      endDrawer: Drawer(
        backgroundColor: Colors.white,
        child: SafeArea(
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.all(24.0),
                child: KingFillLogo(size: 60, fontSize: 26),
              ),
              const Divider(),
              ListTile(
                leading: const Icon(
                  Icons.help_outline,
                  color: Color(0xFFFFB300),
                ),
                title: const Text(
                  'How it works',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _scrollToSection(_howItWorksKey);
                },
              ),
              ListTile(
                leading: const Icon(Icons.grid_view, color: Color(0xFF0A1C2A)),
                title: const Text(
                  'Our Services',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _scrollToSection(_featuresKey);
                },
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.all(24.0),
                child: SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFFB300),
                      foregroundColor: const Color(0xFF0A1C2A),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                      elevation: 2,
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                      _scrollToSection(_footerKey);
                    },
                    child: const Text(
                      'Join Waitlist',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: [
            // 1. Hero Section
            const _HeroSection(),

            // 2. How It Works Section
            _HowItWorksSection(key: _howItWorksKey),

            // 3. Features Section
            _FeaturesSection(key: _featuresKey),

            // 4. Footer CTA & Form Section
            _FooterSection(
              key: _footerKey,
              formKey: _formKey,
              nameController: _nameController,
              phoneController: _phoneController,
              locationController: _locationController,
              onSubmit: _submitForm,
            ),
          ],
        ),
      ),
    );
  }
}

// ----------------------------------------------------
// NAVBAR LINK WIDGET
// ----------------------------------------------------
class _NavBarLink extends StatefulWidget {
  final String text;
  final VoidCallback onTap;
  final bool isActive;

  const _NavBarLink({
    required this.text,
    required this.onTap,
    this.isActive = false,
  });

  @override
  State<_NavBarLink> createState() => _NavBarLinkState();
}

class _NavBarLinkState extends State<_NavBarLink> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final defaultColor = widget.isActive
        ? const Color(0xFFFFB300)
        : const Color(0xFF0A1C2A);
    final hoverColor = const Color(0xFFFFB300).withValues(alpha: 0.8);

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: (_isHovered || widget.isActive)
                    ? const Color(0xFFFFB300)
                    : Colors.transparent,
                width: 2.0,
              ),
            ),
          ),
          child: Text(
            widget.text,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: _isHovered ? hoverColor : defaultColor,
            ),
          ),
        ),
      ),
    );
  }
}

// ----------------------------------------------------
// HOVER BUTTON WIDGET
// ----------------------------------------------------
class _HoverButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;
  final Color backgroundColor;
  final Color textColor;
  final double width;
  final double height;

  const _HoverButton({
    required this.text,
    required this.onPressed,
    this.backgroundColor = const Color(0xFFFFB300),
    this.textColor = const Color(0xFF0A1C2A),
    this.width = 160.0,
    this.height = 46.0,
  });

  @override
  State<_HoverButton> createState() => _HoverButtonState();
}

class _HoverButtonState extends State<_HoverButton>
    with SingleTickerProviderStateMixin {
  bool _isHovered = false;
  late double _scale;
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(
          vsync: this,
          duration: const Duration(milliseconds: 100),
          lowerBound: 0.0,
          upperBound: 0.04,
        )..addListener(() {
          setState(() {});
        });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _scale = 1.0 + _controller.value;

    return MouseRegion(
      onEnter: (_) {
        setState(() => _isHovered = true);
        _controller.forward();
      },
      onExit: (_) {
        setState(() => _isHovered = false);
        _controller.reverse();
      },
      child: Transform.scale(
        scale: _scale,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            color: _isHovered
                ? widget.backgroundColor.withRed(245).withGreen(180)
                : widget.backgroundColor,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: widget.backgroundColor.withValues(
                  alpha: _isHovered ? 0.4 : 0.2,
                ),
                blurRadius: _isHovered ? 12 : 6,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.transparent,
              shadowColor: Colors.transparent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              padding: EdgeInsets.zero,
            ),
            onPressed: widget.onPressed,
            child: Text(
              widget.text,
              style: TextStyle(
                fontFamily: 'Outfit',
                fontSize: 16,
                fontWeight: FontWeight.w900,
                color: widget.textColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ----------------------------------------------------
// 1. HERO SECTION
// ----------------------------------------------------
class _HeroSection extends StatelessWidget {
  const _HeroSection();

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 800;

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFFFFEEB), // light soft yellow
            Color(0xFFFFFDF8),
          ],
        ),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24.0 : 64.0,
        vertical: isMobile ? 32.0 : 64.0,
      ),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Flex(
            direction: isMobile ? Axis.vertical : Axis.horizontal,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Left Column
              _MaybeExpanded(
                expand: !isMobile,
                flex: 5,
                child: Column(
                  crossAxisAlignment: isMobile
                      ? CrossAxisAlignment.center
                      : CrossAxisAlignment.start,
                  children: [
                    Text(
                      'SKIP THE FILLING\nSTATION LINE.',
                      textAlign: isMobile ? TextAlign.center : TextAlign.left,
                      style: GoogleFonts.outfit(
                        fontWeight: FontWeight.w900,
                        fontSize: isMobile ? 36.0 : 56.0,
                        color: const Color(0xFFFFB300),
                        height: 1.1,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'FAST, CASHLESS PETROL AND DIESEL DELIVERY TO YOUR CAR OR GENERATOR IN MINUTES.',
                      textAlign: isMobile ? TextAlign.center : TextAlign.left,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15.0,
                        color: Color(0xFF333D47),
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 24),
                    _HoverButton(
                      text: 'Join Waitlist',
                      width: 180,
                      height: 50,
                      onPressed: () {
                        // Scroll to signup form
                        final scrollState = context
                            .findAncestorStateOfType<
                              _KingFillLandingPageState
                            >();
                        if (scrollState != null) {
                          scrollState._scrollToSection(scrollState._footerKey);
                        }
                      },
                    ),
                  ],
                ),
              ),
              if (isMobile) const SizedBox(height: 40),
              // Right Column
              _MaybeExpanded(
                expand: !isMobile,
                flex: 6,
                child: Align(
                  alignment: isMobile
                      ? Alignment.center
                      : Alignment.centerRight,
                  child: Image.asset(
                    'assets/hero_image.png',
                    height: isMobile ? 240 : 380,
                    width: isMobile ? 320 : 540,
                    fit: BoxFit.contain,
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

// ----------------------------------------------------
// 2. HOW IT WORKS SECTION
// ----------------------------------------------------
class _HowItWorksSection extends StatelessWidget {
  const _HowItWorksSection({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 800;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 64.0, horizontal: 24.0),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            children: [
              Text(
                'HOW IT WORKS',
                style: GoogleFonts.outfit(
                  fontSize: 32,
                  fontWeight: FontWeight.w900,
                  color: const Color(0xFFFFB300),
                ),
              ),
              const SizedBox(height: 48),
              Flex(
                direction: isMobile ? Axis.vertical : Axis.horizontal,
                children: [
                  // Item 1
                  _MaybeExpanded(
                    expand: !isMobile,
                    child: _HowItWorksCard(
                      illustration: Image.asset(
                        'assets/how_it_works_pin.png',
                        fit: BoxFit.contain,
                      ),
                      title: 'Pin your spot',
                      description: 'Drop a map pin to show us your exact spot.',
                    ),
                  ),
                  if (!isMobile) _buildVerticalDivider(),
                  if (isMobile) const SizedBox(height: 32),
                  // Item 2
                  _MaybeExpanded(
                    expand: !isMobile,
                    child: _HowItWorksCard(
                      illustration: Image.asset(
                        'assets/how_it_works_quantity.png',
                        fit: BoxFit.contain,
                      ),
                      title: 'Choose your Quantity',
                      description:
                          'Use the simple slider to choose your fuel amount.',
                    ),
                  ),
                  if (!isMobile) _buildVerticalDivider(),
                  if (isMobile) const SizedBox(height: 32),
                  // Item 3
                  _MaybeExpanded(
                    expand: !isMobile,
                    child: _HowItWorksCard(
                      illustration: Image.asset(
                        'assets/how_it_works_topped_up.png',
                        fit: BoxFit.contain,
                      ),
                      title: 'Get Topped up',
                      description:
                          'Our dispatcher fills your tank right where you are.',
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildVerticalDivider() {
    return Container(
      width: 1.5,
      height: 160,
      color: Colors.black26,
      margin: const EdgeInsets.symmetric(horizontal: 16),
    );
  }
}

class _HowItWorksCard extends StatelessWidget {
  final Widget illustration;
  final String title;
  final String description;

  const _HowItWorksCard({
    required this.illustration,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(height: 120, child: Center(child: illustration)),
        const SizedBox(height: 16),
        Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF0A1C2A),
          ),
        ),
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Text(
            description,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
          ),
        ),
      ],
    );
  }
}

// ----------------------------------------------------
// 3. FEATURES SECTION
// ----------------------------------------------------
class _FeaturesSection extends StatelessWidget {
  const _FeaturesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color(0xFFFFFDF8),
      padding: const EdgeInsets.symmetric(vertical: 64.0, horizontal: 24.0),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            children: [
              Text(
                'FEATURES',
                style: GoogleFonts.outfit(
                  fontSize: 32,
                  fontWeight: FontWeight.w900,
                  color: const Color(0xFFFFB300),
                ),
              ),
              const SizedBox(height: 48),

              // Layout features grid adaptively
              LayoutBuilder(
                builder: (context, constraints) {
                  int crossAxisCount = 3;
                  if (constraints.maxWidth < 600) {
                    crossAxisCount = 1;
                  } else if (constraints.maxWidth < 900) {
                    crossAxisCount = 2;
                  }

                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      crossAxisSpacing: 24,
                      mainAxisSpacing: 24,
                      childAspectRatio: 1.15,
                    ),
                    itemCount: 6,
                    itemBuilder: (context, index) {
                      final titles = [
                        'Gift Family and Friends',
                        'Fast Delivery in Minutes',
                        'Save Fuel',
                        'Fuel Price Tracker',
                        'Find Nearest Fuel Station',
                        'Track delivery status',
                      ];
                      return _FeatureCard(index: index, title: titles[index]);
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FeatureCard extends StatefulWidget {
  final int index;
  final String title;

  const _FeatureCard({required this.index, required this.title});

  @override
  State<_FeatureCard> createState() => _FeatureCardState();
}

class _FeatureCardState extends State<_FeatureCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
        transform: Matrix4.translationValues(0.0, _isHovered ? -8.0 : 0.0, 0.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: _isHovered
                ? const Color(0xFFFFB300).withValues(alpha: 0.5)
                : Colors.transparent,
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(
                0xFFFFB300,
              ).withValues(alpha: _isHovered ? 0.22 : 0.1),
              blurRadius: _isHovered ? 24 : 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            FeatureIcon(index: widget.index),
            const SizedBox(height: 18),
            Text(
              widget.title,
              textAlign: TextAlign.center,
              style: GoogleFonts.outfit(
                fontSize: 16,
                fontWeight: FontWeight.w900,
                color: const Color(0xFFFFB300),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ----------------------------------------------------
// 4. FOOTER & CTA SECTION
// ----------------------------------------------------
class _FooterSection extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController nameController;
  final TextEditingController phoneController;
  final TextEditingController locationController;
  final VoidCallback onSubmit;

  const _FooterSection({
    super.key,
    required this.formKey,
    required this.nameController,
    required this.phoneController,
    required this.locationController,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 800;

    return Container(
      width: double.infinity,
      color: const Color(0xFF130F0C), // Dark Espresso
      padding: EdgeInsets.symmetric(
        vertical: 64.0,
        horizontal: isMobile ? 24.0 : 64.0,
      ),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1000),
          child: Form(
            key: formKey,
            child: Column(
              children: [
                Text(
                  'Be the First to Know When We Launch',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.outfit(
                    fontSize: isMobile ? 24 : 32,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 36),

                // Form Fields Row/Column
                Flex(
                  direction: isMobile ? Axis.vertical : Axis.horizontal,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _MaybeExpanded(
                      expand: !isMobile,
                      child: _buildTextField(
                        controller: nameController,
                        hintText: 'Full name',
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter your name';
                          }
                          return null;
                        },
                      ),
                    ),
                    if (!isMobile) const SizedBox(width: 16),
                    if (isMobile) const SizedBox(height: 16),
                    _MaybeExpanded(
                      expand: !isMobile,
                      child: _buildTextField(
                        controller: nameController,
                        hintText: 'email',
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter your email';
                          }
                          return null;
                        },
                      ),
                    ),
                    if (!isMobile) const SizedBox(width: 16),
                    if (isMobile) const SizedBox(height: 16),
                    _MaybeExpanded(
                      expand: !isMobile,
                      child: _buildTextField(
                        controller: phoneController,
                        hintText: 'Phone Number',
                        keyboardType: TextInputType.phone,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter your phone number';
                          }
                          if (!RegExp(
                            r'^[+0-9\s-]{7,15}$',
                          ).hasMatch(value.trim())) {
                            return 'Enter a valid phone number';
                          }
                          return null;
                        },
                      ),
                    ),
                    if (!isMobile) const SizedBox(width: 16),
                    if (isMobile) const SizedBox(height: 16),
                    _MaybeExpanded(
                      expand: !isMobile,
                      child: _buildTextField(
                        controller: locationController,
                        hintText: 'Location',
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter your location';
                          }
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // Submit Button
                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: _HoverButton(
                    text: 'Get Early Access',
                    backgroundColor: const Color(0xFFFFB300),
                    textColor: const Color(0xFF130F0C),
                    width: double.infinity,
                    height: 54,
                    onPressed: onSubmit,
                  ),
                ),
                const SizedBox(height: 48),

                // Footer copyright / credits
                const Text(
                  '© 2026 King Fill. All rights reserved.',
                  style: TextStyle(color: Colors.white54, fontSize: 12),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    TextInputType keyboardType = TextInputType.text,
    required FormFieldValidator<String> validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      style: const TextStyle(
        color: Color(0xFF0A1C2A),
        fontWeight: FontWeight.bold,
      ),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(color: Colors.grey.shade400),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        errorStyle: const TextStyle(
          color: Colors.redAccent,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

// ----------------------------------------------------
// HELPER WIDGET FOR CONDITIONAL EXPANSION
// ----------------------------------------------------
class _MaybeExpanded extends StatelessWidget {
  final bool expand;
  final int flex;
  final Widget child;

  const _MaybeExpanded({
    required this.expand,
    this.flex = 1,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return expand ? Expanded(flex: flex, child: child) : child;
  }
}
