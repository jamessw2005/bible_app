import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../screens/supporters_page.dart';
import '../screens/highlights_page.dart';

import '../services/auth_service.dart';
import '../services/highlight_service.dart';
import '../services/donation_service.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {

  List highlights = [];
  bool loading = true;

  List supporters = [];
  bool supportersLoading = true;

  @override
  void initState() {
    super.initState();

    loadHighlights();
    loadSupporters();

    DonationService.init(
      _handleSuccess,
      _handleFailure,
      _handleExternalWallet,
    );

    Supabase.instance.client.auth.onAuthStateChange.listen((event) {
      setState(() {});
    });
  }

  @override
  void dispose() {
    DonationService.dispose();
    super.dispose();
  }

  Future loadHighlights() async {
    final data = await HighlightService.getAllHighlights();

    setState(() {
      highlights = data;
      loading = false;
    });
  }

  Future loadSupporters() async {
    final response = await Supabase.instance.client
        .from('supporters')
        .select()
        .order('created_at', ascending: false)
        .limit(10);

    setState(() {
      supporters = response;
      supportersLoading = false;
    });
  }

  // Razorpay Handlers

  void _handleSuccess(PaymentSuccessResponse response) async {

    final user = AuthService.currentUser;

    if (user != null) {
      await Supabase.instance.client.from('supporters').insert({
        'user_id': user.id,
        'name': user.userMetadata?['full_name'],
        'email': user.email,
        'avatar_url': user.userMetadata?['avatar_url'],
        'amount': DonationService.lastAmount,
      });
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Thank you for your support 🙏")),
    );
  }

  void _handleFailure(PaymentFailureResponse response) {
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text("Payment failed")));
  }

  void _handleExternalWallet(ExternalWalletResponse response) {}

  void _showDonationDialog() {

    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Enter Donation Amount"),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(hintText: "Amount in ₹"),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              final amount = int.tryParse(controller.text);

              if (amount != null && amount > 0) {
                Navigator.pop(context);
                DonationService.openPayment(amount);
              }
            },
            child: const Text("Donate"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    final user = AuthService.currentUser;

    return Scaffold(
      appBar: AppBar(title: const Text("You")),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [

          if (user != null) _buildProfileHeader(user),

          if (user == null) _buildLoginButton(),

          const SizedBox(height: 30),

          _buildHighlightsSection(),

          const SizedBox(height: 40),

          _buildDonationSection(),

          const SizedBox(height: 40),

          _buildSupportersSection(),

          if (user != null) _buildLogout(),

        ],
      ),
    );
  }

  Widget _buildProfileHeader(user) {

    return Column(
      children: [

        CircleAvatar(
          radius: 45,
          backgroundImage: user.userMetadata?['avatar_url'] != null
              ? NetworkImage(user.userMetadata['avatar_url'])
              : null,
          child: user.userMetadata?['avatar_url'] == null
              ? const Icon(Icons.person)
              : null,
        ),

        const SizedBox(height: 10),

        Text(
          user.userMetadata?['full_name'] ?? "",
          style: GoogleFonts.interTight(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        Text(
          user.email ?? "",
          style: const TextStyle(color: Colors.grey),
        ),

      ],
    );
  }

  Widget _buildLoginButton() {
    return ElevatedButton(
      onPressed: () async {
        await AuthService.signInWithGoogle();
      },
      child: const Text("Sign in with Google"),
    );
  }

  Widget _buildHighlightsSection() {

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [

            Text(
              "Your Highlights",
              style: GoogleFonts.interTight(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),

            if (highlights.isNotEmpty)
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const HighlightsPage(),
                    ),
                  );
                },
                child: const Text("See All"),
              ),
          ],
        ),

        const SizedBox(height: 15),

        _buildHighlightsPreview(),

      ],
    );
  }

  Widget _buildHighlightsPreview() {

  if (loading) {
    return const Center(child: CircularProgressIndicator());
  }

  if (highlights.isEmpty) {
    return const Text("No highlights yet");
  }

  final latest = highlights.take(3).toList();

  return Column(
    children: latest.map((h) {

      return Container(
        margin: const EdgeInsets.only(bottom: 18),
        padding: const EdgeInsets.symmetric(
          horizontal: 4,
          vertical: 6,
        ),

        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: Theme.of(context)
                  .dividerColor
                  .withOpacity(0.4),
            ),
          ),
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              h['text'],
              style: GoogleFonts.notoSerif(
                fontSize: 17,
                height: 1.6,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              "${h['bookName']} ${h['chapter']}:${h['verse']}",
              style: GoogleFonts.inter(
                fontSize: 13,
                color: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.color
                    ?.withOpacity(0.6),
              ),
            ),

          ],
        ),
      );

    }).toList(),
  );
}

  Widget _buildDonationSection() {

    return Container(
      padding: const EdgeInsets.all(24),

      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(24),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Text(
            "Support the Mission",
            style: GoogleFonts.interTight(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),

          const SizedBox(height: 10),

          const Text(
            "Help us spread God's Word through this app.",
            style: TextStyle(color: Colors.white70),
          ),

          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _showDonationDialog,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
              ),
              child: const Text("Give / Donate"),
            ),
          )

        ],
      ),
    );
  }

  Widget _buildSupportersSection() {

    if (supportersLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (supporters.isEmpty) {
      return const Text("Be the first supporter ❤️");
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [

            Text(
              "Our Supporters",
              style: GoogleFonts.interTight(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),

            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const SupportersPage(),
                  ),
                );
              },
              child: const Text("See All"),
            ),

          ],
        ),

        const SizedBox(height: 15),

        SizedBox(
          height: 90,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: supporters.length,
            itemBuilder: (context, index) {

              final s = supporters[index];

              return Padding(
                padding: const EdgeInsets.only(right: 15),
                child: Column(
                  children: [

                    CircleAvatar(
                      radius: 30,
                      backgroundImage: s['avatar_url'] != null
                          ? NetworkImage(s['avatar_url'])
                          : null,
                      child: s['avatar_url'] == null
                          ? const Icon(Icons.person)
                          : null,
                    ),

                    const SizedBox(height: 5),

                    SizedBox(
                      width: 70,
                      child: Text(
                        s['name'] ?? "",
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 12),
                      ),
                    ),

                  ],
                ),
              );

            },
          ),
        ),
      ],
    );
  }

  Widget _buildLogout() {

    return Center(
      child: TextButton(
        onPressed: () async {
          await AuthService.signOut();
          setState(() {});
        },
        child: const Text(
          "Logout",
          style: TextStyle(color: Colors.red),
        ),
      ),
    );
  }

}