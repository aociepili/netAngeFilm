import 'package:flutter/material.dart';
import 'package:netflix/widgets/onboarding.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});
  @override
  State<OnboardingPage> createState() {
    return OnboardingPageState();
  }
}

class OnboardingPageState extends State<OnboardingPage> {
  final PageController _pageController = PageController();
  int currentPage = 0;

  @override
  Widget build(BuildContext context) {
    // String msg = "Netflix - Home";
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.black,
      appBar: AppBar(
        toolbarHeight: 80,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Image(image: AssetImage('assets/images/symbole.png')),
        actions: [
          TextButton(
            onPressed: () {},
            child: Text(
              "Privacy",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Colors.white,
              ),
            ),
          ),
          TextButton(
            onPressed: () {},
            child: Text(
              "Sign In",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
      body: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          PageView(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                currentPage = index;
              });
            },
            children: [
              Onboarding(
                title: "Unlimited Movies, TV Shows, and More",
                subtitle: "whatver you want. whenever you want.",
                imagePath: 'assets/images/ob1.jpg',
              ),
              Onboarding(
                title: "There is a plan for every fan",
                subtitle: "plans starting at \$9.99/month.",
                imagePath: 'assets/images/ob2.jpg',
              ),
              Onboarding(
                title: "Cancel online anytime",
                subtitle: "join today, cancel anytime.",
                imagePath: 'assets/images/ob3.jpg',
              ),
              Onboarding(
                title: "Ready to watch?",
                subtitle:
                    "Enter your email to create or restart your membership.",
                imagePath: 'assets/images/ob4.jpg',
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    4,
                    (index) => AnimatedContainer(
                      duration: Duration(milliseconds: 300),
                      height: 10,
                      width: currentPage == index ? 20 : 10,
                      margin: EdgeInsets.only(right: 4),
                      decoration: BoxDecoration(
                        color: currentPage == index ? Colors.red : Colors.grey,
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Container(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).pushNamed("/signin");
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(0),
                      ),
                    ),
                    child: Text("Get Started"),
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
