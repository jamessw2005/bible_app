import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:hive/hive.dart';

class BooksOfflineService {

  static late Box box;

  static const String VERSE_BOX = "verses";
  static const String META_BOX = "meta";

  /// Marathi book names
  static const List<String> books = [
  "उत्पत्ती",
  "निर्गम",
  "लेवीय",
  "गणना",
  "अनुवाद",
  "यहोशवा",
  "शास्ते",
  "रूथ",
  "१ शमुवेल",
  "२ शमुवेल",
  "१ राजे",
  "२ राजे",
  "१ इतिहास",
  "२ इतिहास",
  "एज्रा",
  "नहेम्या",
  "एस्तेर",
  "ईयोब",
  "स्तोत्रसंहिता",
  "नीतिसूत्रे",
  "उपदेशक",
  "गीतरत्न",
  "यशया",
  "यिर्मया",
  "विलापगीत",
  "यहेज्केल",
  "दानीएल",
  "होशेय",
  "योएल",
  "आमोस",
  "ओबद्या",
  "योना",
  "मीखा",
  "नहूम",
  "हबक्कूक",
  "सफन्या",
  "हाग्गय",
  "जखऱ्या",
  "मलाखी",

  // New Testament
  "मत्तय",
  "मार्क",
  "लूक",
  "योहान",
  "प्रेषितांची कृत्ये",
  "रोमकर",
  "१ करिंथी",
  "२ करिंथी",
  "गलतीकरांस",
  "इफिसकरांस",
  "फिलिप्पैकरांस",
  "कलस्सैकरांस",
  "१ थिस्सलनीकाकर",
  "२ थिस्सलनीकाकर",
  "१ तीमथ्य",
  "२ तीमथ्य",
  "तीत",
  "फिलेमोन",
  "इब्री",
  "याकोब",
  "१ पेत्र",
  "२ पेत्र",
  "१ योहान",
  "२ योहान",
  "३ योहान",
  "यहूदा",
  "प्रकटीकरण"
];
static Future installBooks() async {

  box = Hive.box('bible');

  if (box.containsKey("1_1")) {
    print("Bible already installed");
    return;
  }

  final raw =
      await rootBundle.loadString(
          'assets/bible/bible_irv.json');

  final Map<String, dynamic> json =
      jsonDecode(raw);

  await box.putAll(json);

  print("Offline Bible Installed Successfully");
}

  /// ⚡ INSTANT LOOKUP
  // static List<Map<String,dynamic>>
  // getVerses(int bookId,int chapter){

  //   final data =
  //       box.get("${bookId}_$chapter");

  //   if(data==null) return [];

  //   return List<Map<String,dynamic>>
  //       .from(data);

  // }
  static List<Map<String, dynamic>>
getVerses(int bookId, int chapter) {

  final data = box.get("${bookId}_$chapter");

  if (data == null) return [];

  return (data as List)
      .map<Map<String, dynamic>>(
          (e) => Map<String, dynamic>.from(e))
      .toList();

}

  /// ⚡ INSTANT MAX CHAPTER
  static int getMaxChapter(int bookId){

    final keys = box.keys
        .where((k)=>k.toString()
        .startsWith("${bookId}_"));

    return keys.length;

  }

  static String getBookName(int bookId){

    return books[bookId-1];

  }

  static List getBooks(){

    return List.generate(

      books.length,

          (i)=>{

        "id":i+1,
        "name":books[i]

      },

    );

  }

}