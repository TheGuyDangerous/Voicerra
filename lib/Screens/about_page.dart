import 'package:material_ui/material_ui.dart';
import 'package:iconsax/iconsax.dart';
import 'package:line_icons/line_icons.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher_string.dart';
import 'package:voicerra/Screens/cloud_credentials_page.dart';
import 'package:voicerra/services/cloud_credentials.dart';
import 'package:voicerra/widget/customappbar.dart';

class AboutPage extends StatefulWidget {
  const AboutPage({
    super.key,
    this.credentials = const CloudCredentialsRepository(),
  });

  final CloudCredentialsRepository credentials;

  @override
  State<AboutPage> createState() => _AboutPageState();
}

class _AboutPageState extends State<AboutPage> {
  String appName = '';
  String packageName = '';
  String version = '';
  String buildNumber = '';

  bool _cloudKeyConfigured = false;

  @override
  void initState() {
    super.initState();
    getAppInfo();
    _initPackageInfo();
    _loadCloudKeyStatus();
  }

  Future<void> _loadCloudKeyStatus() async {
    final key = await widget.credentials.load();
    if (!mounted) return;
    setState(() => _cloudKeyConfigured = key != null);
  }

  Future<void> _openCloudCredentials() async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CloudCredentialsPage(repository: widget.credentials),
      ),
    );
    await _loadCloudKeyStatus();
  }

  Future<void> _open(String url) async {
    final opened = await launchUrlString(
      url,
      mode: LaunchMode.externalApplication,
    );
    if (!opened && mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Could not open $url')));
    }
  }

  Future<void> _initPackageInfo() async {
    final info = await PackageInfo.fromPlatform();
    setState(() {
      _packageInfo = info;
    });
  }

  Future<void> getAppInfo() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    appName = packageInfo.appName;
    packageName = packageInfo.packageName;
    version = packageInfo.version;
    buildNumber = packageInfo.buildNumber;
  }

  PackageInfo _packageInfo = PackageInfo(
    appName: 'Unknown',
    packageName: 'Unknown',
    version: 'Unknown',
    buildNumber: 'Unknown',
    buildSignature: 'Unknown',
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Stack(
        children: [
          SingleChildScrollView(
            physics: const BouncingScrollPhysics(
              parent: AlwaysScrollableScrollPhysics(),
            ),
            child: Container(
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: const BorderRadius.only(),
              ),
              padding: const EdgeInsets.all(10),
              child: ListView(
                physics: const BouncingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics(),
                ),
                children: [
                  MyAppBar(
                    title: 'Settings',
                    onIconTap: _version,
                    iconName: Iconsax.cpu,
                  ),
                  InkWell(
                    borderRadius: BorderRadius.circular(15.0),
                    onTap: () {},
                    child: ListTile(
                      leading: const CircleAvatar(
                        backgroundColor: Color(0xffd1ffeb),
                        foregroundColor: Color(0xff006a53),
                        child: Icon(Iconsax.cpu),
                      ),
                      title: Text(
                        'App Version',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                      subtitle: Text(_packageInfo.version),
                    ),
                  ),
                  InkWell(
                    borderRadius: BorderRadius.circular(15.0),
                    onTap: _openCloudCredentials,
                    child: ListTile(
                      key: const Key('settings-online-transcription'),
                      leading: const CircleAvatar(
                        backgroundColor: Color(0xffd1ffeb),
                        foregroundColor: Color(0xff006a53),
                        child: Icon(Icons.cloud_outlined),
                      ),
                      title: Text(
                        'Online transcription',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                      subtitle: Text(
                        _cloudKeyConfigured
                            ? 'Google Cloud key configured'
                            : 'Add a Google Cloud key to turn it on',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Padding(
                      padding: const EdgeInsets.all(6.0),
                      child: Text(
                        'Contributors',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                    ),
                  ),
                  InkWell(
                    borderRadius: BorderRadius.circular(15.0),
                    onTap: () =>
                        _open('https://www.linkedin.com/in/sannidhyadubey'),
                    child: ListTile(
                      leading: const CircleAvatar(
                        backgroundColor: Color(0xffd1ffeb),
                        foregroundColor: Color(0xff006a53),
                        child: Icon(Iconsax.user),
                      ),
                      title: Text(
                        'Sannidhya Dubey',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                      subtitle: Text(
                        'Lead Dev & App Design',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                    ),
                  ),
                  InkWell(
                    borderRadius: BorderRadius.circular(15.0),
                    onTap: () => _open('https://www.linkedin.com/in/roy15'),
                    child: ListTile(
                      leading: const CircleAvatar(
                        backgroundColor: Color(0xffd1ffeb),
                        foregroundColor: Color(0xff006a53),
                        child: Icon(Iconsax.user),
                      ),
                      title: Text(
                        'Bishal Roy',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                      subtitle: Text(
                        'Lead Designer',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                    ),
                  ),
                  InkWell(
                    borderRadius: BorderRadius.circular(15.0),
                    onTap: () => _open(
                      'https://www.linkedin.com/in/sneha-soni-918224236',
                    ),
                    child: ListTile(
                      leading: const CircleAvatar(
                        backgroundColor: Color(0xffd1ffeb),
                        foregroundColor: Color(0xff006a53),
                        child: Icon(Iconsax.user),
                      ),
                      title: Text(
                        'Sneha Soni',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                      subtitle: Text(
                        'Lead Design and Doccumentation',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                    ),
                  ),
                  InkWell(
                    borderRadius: BorderRadius.circular(15.0),
                    onTap: null,
                    child: ListTile(
                      leading: const CircleAvatar(
                        backgroundColor: Color(0xffd1ffeb),
                        foregroundColor: Color(0xff006a53),
                        child: Icon(Iconsax.user),
                      ),
                      title: Text(
                        'Abhidha Dixit',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                      subtitle: Text(
                        'Lead Design and Doccumentation',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Padding(
                      padding: const EdgeInsets.all(6.0),
                      child: Text(
                        'Links',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                    ),
                  ),
                  InkWell(
                    borderRadius: BorderRadius.circular(15.0),
                    onTap: () =>
                        _open('https://www.linkedin.com/in/sannidhyadubey'),
                    child: ListTile(
                      leading: const CircleAvatar(
                        backgroundColor: Color(0xffd1ffeb),
                        foregroundColor: Color(0xff006a53),
                        child: Icon(LineIcons.linkedin),
                      ),
                      title: Text(
                        'LinkedIn Profile',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                      subtitle: Text(
                        'Latest news about the dev',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                    ),
                  ),
                  InkWell(
                    borderRadius: BorderRadius.circular(15.0),
                    onTap: () =>
                        _open('https://github.com/TheGuyDangerous/Voicerra'),
                    child: ListTile(
                      leading: const CircleAvatar(
                        backgroundColor: Color(0xffd1ffeb),
                        foregroundColor: Color(0xff006a53),
                        child: Icon(LineIcons.github),
                      ),
                      title: Text(
                        'Github',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                      subtitle: Text(
                        'Check out our source code',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                    ),
                  ),
                  InkWell(
                    borderRadius: BorderRadius.circular(15.0),
                    onTap: () => _open(
                      'https://github.com/TheGuyDangerous/Voicerra/issues/new',
                    ),
                    child: ListTile(
                      leading: const CircleAvatar(
                        backgroundColor: Color(0xffd1ffeb),
                        foregroundColor: Color(0xff006a53),
                        child: Icon(LineIcons.bug),
                      ),
                      title: Text(
                        'Report Bug',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                      subtitle: Text(
                        'Found a bug? Report here.',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                    ),
                  ),
                  InkWell(
                    borderRadius: BorderRadius.circular(15.0),
                    onTap: () => _open('https://paypal.me/GuyDangerous'),
                    child: ListTile(
                      leading: const CircleAvatar(
                        backgroundColor: Color(0xffd1ffeb),
                        foregroundColor: Color(0xff006a53),
                        child: Icon(LineIcons.donate),
                      ),
                      title: Text(
                        'Donate us!',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                      subtitle: Text(
                        'using PayPal',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _version() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Voicerra ${_packageInfo.version}')));
  }
}
