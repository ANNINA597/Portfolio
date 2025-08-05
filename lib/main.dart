import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter/material.dart';


void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Developer Portfolio',
      theme: ThemeData(
        primarySwatch: Colors.red,
        fontFamily: 'Roboto',
      ),
      home: PortfolioHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class PortfolioHomePage extends StatefulWidget {
  @override
  _PortfolioHomePageState createState() => _PortfolioHomePageState();
}

class _PortfolioHomePageState extends State<PortfolioHomePage>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late AnimationController _scaleController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _scaleAnimation;
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _projectSectionKey = GlobalKey();
  final GlobalKey _heroSectionKey = GlobalKey();
  final GlobalKey _connectKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();
  final GlobalKey _servicesKey = GlobalKey();
  final GlobalKey _aboutkey = GlobalKey();
  final GlobalKey _contactInfoKey = GlobalKey();


  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _messageController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: Duration(milliseconds: 1500),
      vsync: this,
    );
    _slideController = AnimationController(
      duration: Duration(milliseconds: 1200),
      vsync: this,
    );
    _scaleController = AnimationController(
      duration: Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );
    _slideAnimation = Tween<Offset>(
      begin: Offset(0, 0.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _slideController, curve: Curves.easeOut));
    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.elasticOut),
    );

    _fadeController.forward();
    _slideController.forward();
    _scaleController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    _scaleController.dispose();
    _nameController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  // Helper method to determine screen size
  bool isMobile(BuildContext context) =>
      MediaQuery
          .of(context)
          .size
          .width < 600;

  bool isTablet(BuildContext context) =>
      MediaQuery
          .of(context)
          .size
          .width >= 600 && MediaQuery
          .of(context)
          .size
          .width < 1200;

  bool isDesktop(BuildContext context) =>
      MediaQuery
          .of(context)
          .size
          .width >= 1200;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF1a1a2e),
      appBar: _buildAppBar(),
      drawer: isMobile(context) ? _buildDrawer() : null,
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: [
            _buildHeroSection(key: _heroSectionKey),
            _buildAboutSection(key: _aboutkey),         // ✅ FIXED
            _buildSkillsSection(),
            _buildServicesSection(key: _servicesKey),
            _buildProjectsSection(key: _projectSectionKey),
            _buildConnectSection(key: _connectKey),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.blueGrey,
      elevation: 0,
      title: Text(
        'Annina George',
        style: TextStyle(
          color: Colors.white,
          fontSize: isMobile(context) ? 20 : 24,
          fontWeight: FontWeight.bold,
        ),
      ),
      actions: isMobile(context) ? null : [
        _buildNavItem('Home'),
        _buildNavItem('About Me'),
        _buildNavItem('Services'),
        _buildNavItem('Projects'),
        _buildNavItem('Contact'),
        SizedBox(width: 20),
      ],
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      backgroundColor: Colors.grey,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          Container(
            color: Colors.blueGrey,
            padding: EdgeInsets.all(16), // Custom padding
            alignment: Alignment.centerLeft,
            child: Text(
              'Annina George',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          _buildDrawerItem('Home', Icons.home),
          _buildDrawerItem('About Me', Icons.person),
          _buildDrawerItem('Services', Icons.design_services),
          _buildDrawerItem('Projects', Icons.work),
          _buildDrawerItem('Contact', Icons.contact_mail),
        ],
      ),
    );
  }


  Widget _buildDrawerItem(String title, IconData icon) {
    return ListTile(
      leading: Icon(icon, color: Colors.blueGrey),
      title: Text(
        title,
        style: TextStyle(color: Colors.white),
      ),
      onTap: () {
        Navigator.pop(context);
        _handleNavigation(title);
      },
    );
  }

  void _handleNavigation(String title) {
    if (title == 'About Me') {
      Scrollable.ensureVisible(
        _aboutkey.currentContext!,
        duration: Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    } else if (title == 'Services') {
      Scrollable.ensureVisible(
        _servicesKey.currentContext!,
        duration: Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    }
    else if (title == 'Contact') {
      Scrollable.ensureVisible(
        _connectKey.currentContext!,
        duration: Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    } else if (title == 'Projects') {
      Scrollable.ensureVisible(
        _projectSectionKey.currentContext!,
        duration: Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    } else if (title == 'Home') {
      _scrollController.animateTo(
        0,
        duration: Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    }

  }

  Widget _buildNavItem(String title) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: TextButton(
        onPressed: () => _handleNavigation(title),
        child: Text(
          title,
          style: TextStyle(color: Colors.white, fontSize: 16),
        ),
      ),
    );
  }

  void _launchResumeURL() async {
    final url = 'https://drive.google.com/file/d/1eyw3BL2D-lvFbGAMYNG2uRm1nzb1d5WR/view?usp=sharing';
    try {
      final uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        throw 'Could not launch $url';
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Could not open resume. Please check the URL.'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Widget _buildAnimatedButton(String text,
      Color color, {
        bool isOutlined = false,
        required VoidCallback onPressed,
      }) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 300),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: isOutlined ? Colors.transparent : color,
          side: BorderSide(color: color, width: 2),
          padding: EdgeInsets.symmetric(
            horizontal: isMobile(context) ? 20 : 30,
            vertical: isMobile(context) ? 12 : 15,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: Colors.white,
            fontSize: isMobile(context) ? 14 : 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildHeroSection({Key? key}) {
    return Container(
      key: key,
      height: isMobile(context) ? null : 600,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Colors.white70, Colors.white70, Colors.white70],
        ),
      ),
      child: isMobile(context) ? _buildMobileHero() : _buildDesktopHero(),
    );
  }

  Widget _buildMobileHero() {
    return Padding(
      padding: EdgeInsets.all(20),
      child: Column(
        children: [
          SizedBox(height: 40),
          ScaleTransition(
            scale: _scaleAnimation,
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [Color(0xFF6c63ff), Color(0xFF3f51b5)],
                ),
                boxShadow: [
                  BoxShadow(
                    color: Color(0xFF6c63ff).withOpacity(0.3),
                    blurRadius: 20,
                    spreadRadius: 3,
                  ),
                ],
              ),
              child: CircleAvatar(
                radius: 80,
                backgroundImage: AssetImage("assets/images/pic1.jpg"),
              ),
            ),
          ),
          SizedBox(height: 30),
          SlideTransition(
            position: _slideAnimation,
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: Column(
                children: [
                  Text(
                    'Hello, I\'m',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Annina George',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 15),
                  Text(
                    'Flutter Developer',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 20),
                  Text(
                    'I’m a dedicated Flutter developer with a passion for building fast, elegant, and cross-platform mobile apps. I thrive on transforming concepts into smooth, engaging user experiences through clean and efficient code.',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 30),
                  Column(
                    children: [
                      _buildAnimatedButton(
                        'Hire Me',
                        Colors.black,
                        onPressed: () {
                          Scrollable.ensureVisible(
                            _connectKey.currentContext!,
                            duration: Duration(milliseconds: 600),
                            curve: Curves.easeInOut,
                          );
                        },
                      ),
                      SizedBox(height: 15),
                      _buildAnimatedButton(
                        'Download CV',
                        Colors.white,
                        isOutlined: true,
                        onPressed: _launchResumeURL,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildDesktopHero() {
    return Row(
      children: [
        Expanded(
          child: Padding(
            padding: EdgeInsets.all(isTablet(context) ? 40 : 60),
            child: SlideTransition(
              position: _slideAnimation,
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Hello, I\'m',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: isTablet(context) ? 20 : 24,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Annina George',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: isTablet(context) ? 36 : 48,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 20),
                    Text(
                      'Flutter Developer',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: isTablet(context) ? 18 : 20,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 30),
                    Text(
                      'I\'m a passionate Flutter developer who loves creating beautiful, performant mobile applications. My expertise in cross-platform development helps me bring ideas to life through clean code and user experiences people actually enjoy.',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: isTablet(context) ? 14 : 16,
                        height: 1.6,
                        fontWeight: FontWeight.w400,
                        letterSpacing: 0.5,
                      ),
                    ),
                    SizedBox(height: 40),
                    Row(
                      children: [
                        _buildAnimatedButton(
                          'Hire Me',
                          Colors.black,
                          onPressed: () {
                            Scrollable.ensureVisible(
                              _connectKey.currentContext!,
                              duration: Duration(milliseconds: 600),
                              curve: Curves.easeInOut,
                            );
                          },
                        ),
                        SizedBox(width: 20),
                        _buildAnimatedButton(
                          'Download CV',
                          Colors.white,
                          isOutlined: true,
                          onPressed: _launchResumeURL,
                        ),

                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: EdgeInsets.all(isTablet(context) ? 40 : 60),
            child: ScaleTransition(
              scale: _scaleAnimation,
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [Color(0xFF6c63ff), Color(0xFF3f51b5)],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0xFF6c63ff).withOpacity(0.3),
                      blurRadius: 30,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: CircleAvatar(
                  radius: isTablet(context) ? 120 : 200,
                  backgroundImage: AssetImage("assets/images/pic1.jpg"),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAboutSection({Key? key}) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 600;

        return Container(
          key: key,
          padding: EdgeInsets.all(isMobile ? 20 : 60),
          color: Colors.grey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 👉 Centered Heading
              Center(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'About Me',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: isMobile ? 28 : isTablet(context) ? 32 : 36,
                        fontWeight: FontWeight.bold,
                        height: 1.1,
                        decoration: TextDecoration.none, // Remove default underline
                      ),
                    ),
                    SizedBox(height: 6), // Space between text and underline
                    Container(
                      height: 2, // Thickness of underline
                      width: 170, // Set your preferred width
                      color: Colors.black,
                    ),
                  ],
                ),

              ),

              SizedBox(height: 30),

              // 👉 Responsive layout for text + personal info
              isMobile
                  ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildAboutText(),
                  SizedBox(height: 20),
                  _buildPersonalDetails(),
                ],
              )
                  : Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: _buildAboutText()),
                  SizedBox(width: 40),
                  Expanded(child: _buildPersonalDetails()),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildAboutText() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 20),
        Text(
          'As a Flutter developer, I love creating apps that work seamlessly across multiple platforms. '
              'With a strong foundation in Dart programming and Flutter framework, I bring innovative ideas to life '
              'through mobile applications that users love.',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            height: 1.6,
          ),
        ),
      ],
    );
  }

  Widget _buildPersonalDetails() {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white70,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Name: Annina George',
            style: TextStyle(fontSize: 18, color: Colors.black),
          ),
          SizedBox(height: 10),
          Text(
            'Phone: 8592028974',
            style: TextStyle(fontSize: 18, color: Colors.black),
          ),
          SizedBox(height: 10),
          Text(
            'Qualification: MSc Computer Science',
            style: TextStyle(fontSize: 18, color: Colors.black),
          ),
          SizedBox(height: 10),
          Text(
            'Email: anninageorge009@gmail.com',
            style: TextStyle(fontSize: 18, color: Colors.black),
          ),
          SizedBox(height: 10),
          Text(
            'Location: Thodupuzha, Kerala, India',
            style: TextStyle(fontSize: 18, color: Colors.black),
          ),
        ],
      ),
    );
  }


  Widget _buildServicesSection({Key? key}) {
    final isSmall = isMobile(context);

    return Container(
      key: key,
      padding: EdgeInsets.all(
        isSmall ? 20 : isTablet(context) ? 40 : 60,
      ),
      color: Colors.grey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child:Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Services',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: isMobile(context) ? 28 : isTablet(context) ? 32 : 36,
                    fontWeight: FontWeight.bold,
                    height: 1.1,
                    decoration: TextDecoration.none, // Remove default underline
                  ),
                ),
                SizedBox(height: 6), // Space between text and underline
                Container(
                  height: 2, // Thickness of underline
                  width: 150, // Set your preferred width
                  color: Colors.black,
                ),
              ],
            ),
          ),
          SizedBox(height: 40),
          isSmall
              ? Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              _buildServiceCard(Icons.mobile_friendly, 'Mobile App Development',
                  'Creating cross-platform mobile applications.', isSmall),
              _buildServiceCard(Icons.web, 'Web Development',
                  'Building responsive web applications using Flutter', isSmall),
              _buildServiceCard(Icons.design_services, 'UI/UX Design',
                  'Designing intuitive and beautiful user interfaces.', isSmall),
              _buildServiceCard(Icons.api, 'API Integration',
                  'Integrating RESTful APIs into mobile applications', isSmall),
            ],
          )


              : SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildServiceCard(Icons.mobile_friendly, 'Mobile App Development',
                    'Creating cross-platform mobile applications with Flutter for iOS and Android', isSmall),
                SizedBox(width: 20),
                _buildServiceCard(Icons.web, 'Web Development',
                    'Building responsive web applications using Flutter Web and modern frameworks', isSmall),
                SizedBox(width: 20),
                _buildServiceCard(Icons.design_services, 'UI/UX Design',
                    'Designing intuitive and beautiful user interfaces with great user experience', isSmall),
                SizedBox(width: 20),
                _buildServiceCard(Icons.api, 'API Integration',
                    'Integrating RESTful APIs and third-party services into mobile applications', isSmall),
              ],
            ),
          )

        ],
      ),
    );
  }

  Widget _buildServiceCard(IconData icon, String title, String description, bool isSmall) {
    final screenWidth = MediaQuery.of(context).size.width;
    final cardWidth = isSmall ? screenWidth * 0.9 : 290.0;


    return SizedBox(
      width: cardWidth,
      height: isSmall ? 230 : 260,
      child: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 40, color: Colors.black),
            SizedBox(height: 16),
            Text(
              title,
              style: TextStyle(
                color: Colors.black,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 12),
            Expanded(
              child: Text(
                description,
                style: TextStyle(
                  color: Colors.black87,
                  fontSize: 14,
                  height: 1.4,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSkillsSection() {
    return Container(
      color: Colors.white70,
      padding: EdgeInsets.all(
        isMobile(context) ? 20 : isTablet(context) ? 40 : 60,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'My Skills',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: isMobile(context) ? 28 : isTablet(context) ? 32 : 36,
                    fontWeight: FontWeight.bold,
                    height: 1.1,
                    decoration: TextDecoration.none,
                  ),
                ),
                SizedBox(height: 6),
                Container(
                  height: 2,
                  width: 150,
                  color: Colors.black,
                ),
              ],
            ),
          ),
          SizedBox(height: 30),
          GridView.count(
            crossAxisCount: isMobile(context) ? 2 : isTablet(context) ? 3 : 4,
            childAspectRatio: isMobile(context) ? 1.2 : isTablet(context) ? 1.3 : 1.6,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
            children: [
              _buildSkillCard('Flutter', 0.85, 'Used for building cross-platform apps.'),
              _buildSkillCard('Dart', 0.85, 'Core programming language for Flutter.'),
              _buildSkillCard('Firebase', 0.8, 'Authentication, Firestore, Storage etc.'),
              _buildSkillCard('REST APIs', 0.8, 'Efficient integration of external web APIs.'),
              _buildSkillCard('SQLite', 0.7, 'Used for lightweight offline local storage..'),
              _buildSkillCard('HTML', 0.9, 'Markup language for building web UI.'),
              _buildSkillCard('MySQL', 0.8, 'RDBMS for structured data handling.'),
              _buildSkillCard('State Management', 0.75, 'Experienced with Provider, Bloc, and GetX ..'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSkillCard(String skill, double proficiency, String description) {
    final isMobileDevice = isMobile(context);

    return AnimatedContainer(
      duration: Duration(milliseconds: 800),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Color(0xFF6c63ff).withOpacity(0.3)),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: 20,
        vertical: isMobileDevice ? 10 : 20,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            skill,
            style: TextStyle(
              color: Colors.black,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 10),
          Text(
            description,
            style: TextStyle(
              color: Colors.black87,
              fontSize: 12,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: isMobileDevice ? 4 : 10),
          Row(
            children: [
              Expanded(
                child: LinearProgressIndicator(
                  value: proficiency,
                  backgroundColor: Colors.grey,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.blueGrey),
                  minHeight: 8,
                ),
              ),
              SizedBox(width: 8),
              Text(
                '${(proficiency * 100).toInt()}%',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }


  Widget _buildProjectsSection({Key? key}) {
    return Container(
      key: key,
      padding: EdgeInsets.all(
        isMobile(context) ? 20 : isTablet(context) ? 40 : 60,
      ),
      color: Colors.white70,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Projects',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: isMobile(context) ? 28 : isTablet(context) ? 32 : 36,
                    fontWeight: FontWeight.bold,
                    height: 1.1,
                    decoration: TextDecoration.none, // Remove default underline
                  ),
                ),
                SizedBox(height: 6), // Space between text and underline
                Container(
                  height: 2, // Thickness of underline
                  width: 150, // Set your preferred width
                  color: Colors.black,
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
          Center(
            child: Text(
              'Check out some of my recent projects showcasing my Flutter development skills.',
              style: TextStyle(
                color: Colors.black,
                fontSize: isMobile(context) ? 16 : 18,
              ),
            ),
          ),
          SizedBox(height: 30),
          GridView.count(
            crossAxisCount: isMobile(context) ? 1 : isTablet(context) ? 2 : 3,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
            childAspectRatio:
            isMobile(context) ? 1.2 : isTablet(context) ? 1.3 : 1.5,
            children: [
              _buildProjectCard(
                'HR Management App',
                'A complete HR solution with employee tracking, attendance, and leave management using Flutter.',
                'assets/images/hs.png',
              ),
              _buildProjectCard(
                'Google Drive Clone App',
                'Cloud storage UI and navigation logic with folder and file management built in Flutter.',
                'assets/images/drive.jpg',
              ),
              _buildProjectCard(
                'Blood Donation App',
                'SQLite-based offline app for blood donor registration and search with filtering options.',
                'assets/images/blood.png',
              ),
            ],
          ),
        ],
      ),
    );
  }
  Widget _buildProjectCard(String title, String description, String imagePath) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image with padding
          Padding(
            padding: EdgeInsets.all(12.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                imagePath,
                height: 140,
                width: double.infinity,
                fit: BoxFit.contain,
              ),
            ),
          ),

          // Title and description
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
            child: Column(
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 6),
                Text(
                  description,
                  style: TextStyle(
                    color: Colors.black87,
                    fontSize: 14,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildMobileConnect({Key ? key}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          key: key,
          color: Colors.white,
          padding: EdgeInsets.all(8),
          child: Container(
            padding: EdgeInsets.all(20),
            color: Colors.white,
            child: Builder(
              builder: (buttonContext) {
                return Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 👇 Connect with Me Heading
                      Container(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Connect with Me',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            decorationThickness: 2,
                            decorationColor: Colors.black,
                            decorationStyle: TextDecorationStyle.solid,
                          ),
                        ),
                      ),

                      SizedBox(height: 16),

                      // 👇 Subheading
                      Text(
                        'Feel free to reach out for collaborations or just a friendly hello!',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                        ),
                      ),
                      SizedBox(height: 20),

                      // 👇 Name Field
                      TextFormField(
                        controller: _nameController,
                        validator: (value) =>
                        value == null || value.isEmpty ? 'Enter your name' : null,
                        decoration: InputDecoration(
                          hintText: 'Your Name',
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                      SizedBox(height: 12),

                      // 👇 Email Field
                      TextFormField(
                        controller: _emailController,
                        validator: (value) =>
                        value == null || !value.contains('@')
                            ? 'Enter a valid email'
                            : null,
                        decoration: InputDecoration(
                          hintText: 'Your Email',
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                      SizedBox(height: 12),

                      // 👇 Message Field
                      TextFormField(
                        controller: _messageController,
                        maxLines: 4,
                        validator: (value) =>
                        value == null || value.isEmpty ? 'Enter your message' : null,
                        decoration: InputDecoration(
                          hintText: 'Your Message',
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                      SizedBox(height: 20),

                      // 👇 Submit Button
                      Center(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF6C63FF),
                            padding: EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            elevation: 0,
                          ),
                          onPressed: () {
                            final isValid = _formKey.currentState?.validate() ?? false;
                            if (isValid) {
                              showDialog(
                                context: buttonContext,
                                builder: (BuildContext dialogContext) {
                                  return AlertDialog(
                                    title: Text("Message Sent"),
                                    content: Text("Thank you for reaching out!\nI'll get back to you soon."),
                                    actions: [
                                      TextButton(
                                        onPressed: () {
                                          Navigator.of(dialogContext).pop();
                                          _formKey.currentState?.reset();
                                          _nameController.clear();
                                          _emailController.clear();
                                          _messageController.clear();
                                        },
                                        child: Text("OK"),
                                      ),
                                    ],
                                  );
                                },
                              );
                            }
                          },
                          child: Text(
                            'Send Message',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
        SizedBox(height: 30),
      ],
    );
  }

  Widget _buildConnectSection({Key? key}) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 600;

        final headingStyle = TextStyle(
          color: Colors.black,
          fontSize: 32,
          fontWeight: FontWeight.bold,
        );

        return Container(
          key: key ?? _connectKey,
          color: Colors.grey, // 👈 Background color of the whole section
          width: double.infinity,
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 16 : 80,
            vertical: isMobile ? 30 : 60,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ✅ Section Heading
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    'Connect with Me',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: isMobile ? 28 : isTablet(context) ? 32 : 36,
                      fontWeight: FontWeight.bold,
                      height: 1.1,
                      decoration: TextDecoration.none, // remove default underline
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 6), // Space between text and underline
                  Container(
                    height: 2, // Thickness of underline
                    width: 150, // Set your preferred width
                    color: Colors.black,
                  ),
                ],
              ),


              SizedBox(height: 20),

              // ✅ Responsive Layout
              isMobile
                  ? Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  _buildMobileConnect(),
                  SizedBox(height: 10),
                  _buildContactInfo(),
                  SizedBox(height: 20),
                  _buildSocialLinks(),
                ],
              )
                  : Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Left: Contact Form
                  Expanded(
                    flex: 2,
                    child: _buildMobileConnect(),
                  ),
                  SizedBox(width: 40),
                  // Right: Contact Info + Social
                  Expanded(
                    flex: 1,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildContactInfo(),
                        SizedBox(height: 20),
                        _buildSocialLinks(),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }


  Widget _buildContactInfo() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 600;
        return Container(
          padding: EdgeInsets.all(isMobile ? 20 : 30),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: const Color(0xFF6c63ff).withOpacity(0.3)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Contact Information',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: isMobile ? 18 : 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: isMobile ? 20 : 25),
              _buildContactItem(
                  Icons.email, 'Email', 'anninageorge009@gmail.com'),
              SizedBox(height: isMobile ? 15 : 20),
              _buildContactItem(Icons.phone, 'Phone', '+91-8592028974'),
              SizedBox(height: isMobile ? 15 : 20),
              _buildContactItem(Icons.location_on, 'Location', 'Thodupuzha'),
            ],
          ),
        );
      },
    );
  }



  Widget _buildSocialLinks() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 600;
        return Container(
          width: isMobile ? double.infinity : 900,
          constraints: BoxConstraints(minHeight: isMobile ? 159 : 209),
          padding: EdgeInsets.all(isMobile ? 16 : 24),
          decoration: BoxDecoration(
            color: Colors.white, // Removed solid color so it blends with background
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: const Color(0xFF6c63ff).withOpacity(0.3)),
          ),
          child: Column(
            crossAxisAlignment:
            isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
            children: [
              Text(
                'Follow Me',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: isMobile ? 18 : 20,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: isMobile ? TextAlign.center : TextAlign.left,
              ),
              SizedBox(height: isMobile ? 19 : 23),
              Row(
                mainAxisAlignment:
                isMobile ? MainAxisAlignment.center : MainAxisAlignment.start,
                children: [
                  _buildSocialIcon(
                    context,
                    FontAwesomeIcons.linkedin,
                    'https://www.linkedin.com/in/annina-george/',
                    isMobile,
                  ),
                  SizedBox(width: isMobile ? 12 : 20),
                  _buildSocialIcon(
                    context,
                    FontAwesomeIcons.whatsapp,
                    'https://api.whatsapp.com/',
                    isMobile,
                  ),
                  SizedBox(width: isMobile ? 12 : 20),
                  _buildSocialIcon(
                    context,
                    FontAwesomeIcons.github,
                    'https://github.com/ANNINA597',
                    isMobile,
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSocialIcon(BuildContext context, IconData icon, String url,
      bool isMobile) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 600;
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: isMobile ? 0 : 8.0),
          child: MouseRegion(
            cursor: SystemMouseCursors.click,
            child: AnimatedContainer(
              duration: Duration(milliseconds: 200),
              child: GestureDetector(
                onTap: () async {
                  try {
                    if (url.contains('linkedin.com')) {
                      bool? proceed = await showDialog(
                        context: context,
                        builder: (_) =>
                            AlertDialog(
                              title: Text('Open LinkedIn?'),
                              content: Text(
                                  'LinkedIn may require login to view the profile. Continue?'),
                              actions: [
                                TextButton(
                                  onPressed: () =>
                                      Navigator.pop(context, false),
                                  child: Text('Cancel'),
                                ),
                                TextButton(
                                  onPressed: () => Navigator.pop(context, true),
                                  child: Text('Open'),
                                ),
                              ],
                            ),
                      );
                      if (proceed != true) return;
                    }

                    final uri = Uri.parse(url);
                    if (await canLaunchUrl(uri)) {
                      await launchUrl(
                          uri, mode: LaunchMode.externalApplication);
                    } else {
                      throw 'Could not launch $url';
                    }
                  } catch (e) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Could not open social media link.'),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                },
                child: FaIcon(
                  icon,
                  color: Colors.black,
                  size: isMobile ? 26 : 30,
                ),
              ),
            ),
          ),
        );
      },
    );
  }


  Widget _buildContactItem(IconData icon, String title, String value) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 600;
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: Colors.black, size: isMobile ? 20 : 24),
            SizedBox(width: isMobile ? 10 : 15),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: isMobile ? 14 : 16,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  value,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: isMobile ? 16 : 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
