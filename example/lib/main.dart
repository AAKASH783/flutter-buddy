import 'package:flutter/material.dart';
import 'package:flutter_buddy/flutter_buddy.dart';

void main() {
  Buddy.initialize(
    config: BuddyConfig(enableLogs: true),
  );
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isDark = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Buddy Module Explorer',
      theme: _isDark ? BuddyTheme.dark() : BuddyTheme.light(),
      home: ModuleExplorerPage(
        onThemeToggle: () {
          setState(() {
            _isDark = !_isDark;
          });
        },
      ),
    );
  }
}

class ModuleExplorerPage extends StatelessWidget {
  final VoidCallback onThemeToggle;

  const ModuleExplorerPage({super.key, required this.onThemeToggle});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Buddy Explorer (24/24)'),
        actions: [
          IconButton(
            icon: Icon(context.isDarkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: onThemeToggle,
          ),
        ],
      ),
      body: GridView.count(
        padding: const EdgeInsets.all(16),
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        children: [
          _moduleCard(context, '1. Core', Icons.settings, () {
            BuddyToast.info(context, message: 'Buddy Core is Active');
          }),
          _moduleCard(context, '2. Network', Icons.network_check, () async {
            BuddyNetwork.baseUrl = 'https://jsonplaceholder.typicode.com';
            final res = await BuddyNetwork.get('/posts/1');
            BuddyDialog.info(context, title: 'Network', message: res.data['title']);
          }),
          _moduleCard(context, '3. Validation', Icons.verified_user, () {
            final err = BuddyValidator().indianPAN().validate('ABCDE1234F');
            BuddyToast.success(context, message: 'PAN Valid: ${err == null}');
          }),
          _moduleCard(context, '4. Responsive', Icons.stay_current_portrait, () {
            BuddyToast.info(context, message: 'Width: ${context.screenWidth.toStringAsFixed(0)}');
          }),
          _moduleCard(context, '5. UI System', Icons.widgets, () {
            BuddyToast.success(context, message: 'Premium Toast Active');
          }),
          _moduleCard(context, '6. Shimmer', Icons.blur_on, () {
            BuddyRouter.to(context, _demoPage('Shimmer', const BuddyShimmer(width: 200, height: 200)));
          }),
          _moduleCard(context, '7. Form System', Icons.format_align_left, () {
            BuddyRouter.to(context, _demoPage('Form', BuddyForm(
              fields: [BuddyFormFieldConfig(name: 'u', label: 'User')],
              onSubmit: (d) => BuddyRouter.back(context),
            )));
          }),
          _moduleCard(context, '8. OTP + Auth', Icons.lock_outline, () {
            BuddyRouter.to(context, _demoPage('OTP', BuddyOTPField(length: 4, onCompleted: (s) {})));
          }),
          _moduleCard(context, '9. Storage', Icons.storage, () async {
            await BuddyStorage.write('test', 'Hello');
            BuddyToast.success(context, message: 'Storage Write Success');
          }),
          _moduleCard(context, '10. Notifications', Icons.notifications_active, () {
            BuddyToast.info(context, message: 'Notification Interface Ready');
          }),
          _moduleCard(context, '11. Media', Icons.image, () {
            BuddyToast.info(context, message: 'Media Interface Ready');
          }),
          _moduleCard(context, '12. Theme Engine', Icons.palette, onThemeToggle),
          _moduleCard(context, '13. Animation', Icons.movie_creation, () {
            BuddyRouter.to(context, _demoPage('Animation', const BuddyFadeIn(child: Icon(Icons.favorite, size: 100, color: Colors.red))));
          }),
          _moduleCard(context, '14. Permission', Icons.security, () async {
            final res = await BuddyPermission.request('camera');
            BuddyToast.info(context, message: 'Camera: $res');
          }),
          _moduleCard(context, '15. Logging', Icons.list_alt, () {
            print('Buddy Log Test');
            BuddyToast.info(context, message: 'Check Console');
          }),
          _moduleCard(context, '16. Analytics', Icons.analytics, () {
            BuddyAnalytics.logEvent('explorer_click');
            BuddyToast.info(context, message: 'Event Logged');
          }),
          _moduleCard(context, '17. Security', Icons.phonelink_lock, () async {
            final safe = await BuddySecurity.isDeviceCompromised();
            BuddyToast.info(context, message: 'Device Safe: ${!safe}');
          }),
          _moduleCard(context, '18. App Update', Icons.system_update, () {
            final up = BuddyUpdate.isUpdateAvailable('1.0.0', '1.1.0');
            BuddyToast.info(context, message: 'Update: $up');
          }),
          _moduleCard(context, '19. Lifecycle', Icons.loop, () {
            BuddyToast.info(context, message: 'State: ${BuddyLifecycle.instance.currentState}');
          }),
          _moduleCard(context, '20. Utility', Icons.build, () {
            final cur = BuddyUtils.formatIndianCurrency(5000);
            BuddyToast.info(context, message: 'INR: $cur');
          }),
          _moduleCard(context, '21. AI', Icons.psychology, () {
            BuddyToast.info(context, message: 'AI Interface Ready');
          }),
          _moduleCard(context, '22. Testing', Icons.bug_report, () {
            final name = BuddyTesting.fake.name();
            BuddyToast.info(context, message: 'Fake: $name');
          }),
          _moduleCard(context, '23. Firebase', Icons.cloud_done, () {
            BuddyToast.info(context, message: 'Firebase Interface Ready');
          }),
          _moduleCard(context, '24. Routing', Icons.directions, () {
            BuddyRouter.to(context, const DetailPage());
          }),
        ],
      ),
    );
  }

  Widget _moduleCard(BuildContext context, String name, IconData icon, VoidCallback onTap) {
    return Card(
      elevation: 4,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: Colors.blue),
            const SizedBox(height: 10),
            Text(name, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
          ],
        ),
      ),
    );
  }

  Widget _demoPage(String title, Widget body) {
    return Scaffold(
      appBar: AppBar(title: Text('$title Demo')),
      body: Center(child: Padding(padding: const EdgeInsets.all(20), child: body)),
    );
  }
}

class DetailPage extends StatelessWidget {
  const DetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Page')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => BuddyRouter.back(context),
          child: const Text('Go Back'),
        ),
      ),
    );
  }
}
