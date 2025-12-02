import 'package:flutter/material.dart';
import 'azeoo_flutter_sdk.dart';
import 'src/presentation/flutter_bridge.dart';

/// Point d'entrée principal pour l'intégration React Native
@pragma('vm:entry-point')
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AzeooSDK.initialize();
  await FlutterBridge.initialize();
  runApp(const RootApp());
}

/// Application racine qui s'adapte selon le contexte
class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Si on est dans un environnement React Native, utiliser AdaptiveProfileWidget
    // Sinon, utiliser TestApp pour les tests standalone
    return const AdaptiveProfileWidget();
  }
}

/// Application de test standalone pour le SDK (garde l'ancien code)
void mainTest() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AzeooSDK.initialize();
  runApp(const TestApp());
}

class TestApp extends StatefulWidget {
  const TestApp({super.key});

  @override
  State<TestApp> createState() => _TestAppState();
}

class _TestAppState extends State<TestApp> {
  int _currentUserId = 1;
  int _selectedTab = 0;
  
  // Clé pour forcer le rebuild du profil quand userId change
  Key _profileKey = UniqueKey();

  void _updateUserId(int userId) {
    setState(() {
      _currentUserId = userId;
      _profileKey = UniqueKey(); // Force le rebuild
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AZEOO SDK Test',
      theme: ThemeData(
        primaryColor: const Color(0xFFFF9500),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFF9500),
        ),
        useMaterial3: true,
      ),
      home: Scaffold(
        body: IndexedStack(
          index: _selectedTab,
          children: [
            // Onglet 1: Configuration
            _UserIdInputTab(
              currentUserId: _currentUserId,
              onUserIdChanged: _updateUserId,
              onNavigateToProfile: () {
                setState(() {
                  _selectedTab = 1;
                });
              },
            ),
            // Onglet 2: Profil (SDK)
            KeyedSubtree(
              key: _profileKey,
              child: AzeooSDK.showProfile(userId: _currentUserId),
            ),
          ],
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _selectedTab,
          onTap: (index) {
            setState(() {
              _selectedTab = index;
            });
          },
          selectedItemColor: const Color(0xFFFF9500),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label: 'Configuration',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: 'Profil',
            ),
          ],
        ),
      ),
    );
  }
}

/// Onglet de saisie de l'userId
class _UserIdInputTab extends StatefulWidget {
  final int currentUserId;
  final ValueChanged<int> onUserIdChanged;
  final VoidCallback onNavigateToProfile;

  const _UserIdInputTab({
    required this.currentUserId,
    required this.onUserIdChanged,
    required this.onNavigateToProfile,
  });

  @override
  State<_UserIdInputTab> createState() => _UserIdInputTabState();
}

class _UserIdInputTabState extends State<_UserIdInputTab> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.currentUserId.toString());
  }

  @override
  void didUpdateWidget(_UserIdInputTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentUserId != widget.currentUserId) {
      _controller.text = widget.currentUserId.toString();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _saveAndNavigate() {
    final userId = int.tryParse(_controller.text);
    if (userId != null && userId > 0) {
      widget.onUserIdChanged(userId);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('User ID $userId sauvegardé !'),
          backgroundColor: const Color(0xFFFF9500),
          behavior: SnackBarBehavior.floating,
        ),
      );
      widget.onNavigateToProfile();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Veuillez entrer un ID valide'),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 40),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFFF9500).withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.person_search,
                size: 60,
                color: Color(0xFFFF9500),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Configuration du profil',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Entrez l\'ID de l\'utilisateur à afficher',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[600],
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
              decoration: InputDecoration(
                labelText: 'User ID',
                hintText: 'Ex: 1 ou 3',
                prefixIcon: const Icon(Icons.tag),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(
                    color: Color(0xFFFF9500),
                    width: 2,
                  ),
                ),
              ),
              onSubmitted: (_) => _saveAndNavigate(),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _saveAndNavigate,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFF9500),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 2,
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.save),
                  SizedBox(width: 8),
                  Text(
                    'Sauvegarder et voir le profil',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Colors.blue.withOpacity(0.3),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.info_outline,
                        color: Colors.blue[700],
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'IDs disponibles pour test',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.blue[700],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _buildTestIdButton(1, 'Samuel Verdier'),
                  const SizedBox(height: 8),
                  _buildTestIdButton(3, 'Autre utilisateur'),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Indicateur de l'userId actuel
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.check_circle, color: Colors.green, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    'User ID actuel : ${widget.currentUserId}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTestIdButton(int id, String name) {
    final isSelected = widget.currentUserId == id;
    return InkWell(
      onTap: () {
        _controller.text = id.toString();
        widget.onUserIdChanged(id);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blue.withOpacity(0.2) : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Icon(
              isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
              color: Colors.blue[700],
              size: 20,
            ),
            const SizedBox(width: 8),
            Text(
              'User ID $id : $name',
              style: TextStyle(
                color: Colors.blue[900],
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}