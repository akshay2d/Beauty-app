import 'package:url_launcher/url_launcher.dart';

Future<void> openProviderApp() async {
  const testLink = "https://beautyapp.link/p/priya_id";
  
  if (await canLaunchUrl(Uri.parse(testLink))) {
    await launchUrl(Uri.parse(testLink), mode: LaunchMode.externalApplication);
  } else {
    print("Cannot open link");
  }
}