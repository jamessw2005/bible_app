import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupportersPage extends StatefulWidget {
  const SupportersPage({super.key});

  @override
  State<SupportersPage> createState() =>
      _SupportersPageState();
}

class _SupportersPageState
    extends State<SupportersPage> {

  List supporters = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadSupporters();
  }

  Future loadSupporters() async {

    final response =
        await Supabase.instance.client
            .from('supporters')
            .select()
            .order('created_at', ascending: false);

    setState(() {
      supporters = response;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Our Supporters"),
      ),
      body: loading
          ? const Center(
              child: CircularProgressIndicator())
          : ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: supporters.length,
              itemBuilder: (context, index) {

                final s = supporters[index];

                return Container(
                  margin:
                      const EdgeInsets.only(bottom: 16),
                  padding:
                      const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                        BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 15,
                        color: Colors.black
                            .withOpacity(0.05),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [

                      CircleAvatar(
                        backgroundImage:
                            s['avatar_url'] != null
                                ? NetworkImage(
                                    s['avatar_url'])
                                : null,
                        child:
                            s['avatar_url'] == null
                                ? const Icon(
                                    Icons.person)
                                : null,
                      ),

                      const SizedBox(width: 15),

                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment
                                  .start,
                          children: [

                            Text(
                              s['name'] ?? "",
                              style:
                                  GoogleFonts
                                      .notoSerif(
                                fontWeight:
                                    FontWeight
                                        .bold,
                              ),
                            ),

                            Text(
                              "₹${s['amount']}",
                              style:
                                  const TextStyle(
                                color:
                                    Colors.grey,
                              ),
                            ),

                          ],
                        ),
                      ),

                      const Icon(
                        Icons.favorite,
                        color: Colors.redAccent,
                      ),

                    ],
                  ),
                );
              },
            ),
    );
  }
}