import 'package:just_audio/just_audio.dart';

class AudioService {

  static final player = AudioPlayer();

  static Future play(int bookId, int chapter) async {

    final url = getBibleIsUrl(bookId, chapter);

    await player.setUrl(url);

    player.play();

  }

  static pause() {

    player.pause();

  }

  static stop() {

    player.stop();

  }

  static bool get isPlaying => player.playing;

}



String getBibleIsUrl(int bookId, int chapter) {

  final bookCode = bibleBookCodes[bookId]!;

  final ch =
      chapter.toString().padLeft(2, '0');

  return

"https://audio.bible.is/MRVIRV/${bookCode}/${ch}.mp3";

}



const bibleBookCodes = {

1:"01_GEN",
2:"02_EXO",
3:"03_LEV",
4:"04_NUM",
5:"05_DEU",
6:"06_JOS",
7:"07_JDG",
8:"08_RUT",
9:"09_1SA",
10:"10_2SA",
11:"11_1KI",
12:"12_2KI",
13:"13_1CH",
14:"14_2CH",
15:"15_EZR",
16:"16_NEH",
17:"17_EST",
18:"18_JOB",
19:"19_PSA",
20:"20_PRO",
21:"21_ECC",
22:"22_SNG",
23:"23_ISA",
24:"24_JER",
25:"25_LAM",
26:"26_EZK",
27:"27_DAN",
28:"28_HOS",
29:"29_JOL",
30:"30_AMO",
31:"31_OBA",
32:"32_JON",
33:"33_MIC",
34:"34_NAM",
35:"35_HAB",
36:"36_ZEP",
37:"37_HAG",
38:"38_ZEC",
39:"39_MAL",
40:"40_MAT",
41:"41_MRK",
42:"42_LUK",
43:"43_JHN",
44:"44_ACT",
45:"45_ROM",
46:"46_1CO",
47:"47_2CO",
48:"48_GAL",
49:"49_EPH",
50:"50_PHP",
51:"51_COL",
52:"52_1TH",
53:"53_2TH",
54:"54_1TI",
55:"55_2TI",
56:"56_TIT",
57:"57_PHM",
58:"58_HEB",
59:"59_JAS",
60:"60_1PE",
61:"61_2PE",
62:"62_1JN",
63:"63_2JN",
64:"64_3JN",
65:"65_JUD",
66:"66_REV",

};