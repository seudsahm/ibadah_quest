/// Comprehensive Du'ā' Database
/// Authentic du'ās from Quran and Sunnah
class DuaDatabase {
  static final List<Map<String, dynamic>> allDuas = [
    // MORNING ADHKAR
    {
      'id': 'morning_1',
      'category': 'Morning',
      'title': 'Morning Protection',
      'arabic': 'أَصْبَحْنَا وَأَصْبَحَ الْمُلْكُ لِلَّهِ، وَالْحَمْدُ لِلَّهِ',
      'transliteration': 'Aṣbaḥnā wa aṣbaḥa-l-mulku lillāh, wal-ḥamdu lillāh',
      'translation':
          'We have entered the morning and the kingdom belongs to Allah, and all praise is for Allah',
      'reference': 'Muslim',
      'benefits': 'Protection in the morning',
    },
    {
      'id': 'morning_2',
      'category': 'Morning',
      'title': 'Seeking Allah\'s Protection',
      'arabic':
          'اللَّهُمَّ بِكَ أَصْبَحْنَا، وَبِكَ أَمْسَيْنَا، وَبِكَ نَحْيَا، وَبِكَ نَمُوتُ، وَإِلَيْكَ النُّشُورُ',
      'transliteration':
          'Allāhumma bika aṣbaḥnā, wa bika amsaynā, wa bika naḥyā, wa bika namūt, wa ilayka-n-nushūr',
      'translation':
          'O Allah, by You we enter the morning, by You we enter the evening, by You we live, by You we die, and to You is the resurrection',
      'reference': 'Tirmidhi',
      'benefits': 'Complete reliance on Allah',
    },

    // EVENING ADHKAR
    {
      'id': 'evening_1',
      'category': 'Evening',
      'title': 'Evening Protection',
      'arabic': 'أَمْسَيْنَا وَأَمْسَى الْمُلْكُ لِلَّهِ، وَالْحَمْدُ لِلَّهِ',
      'transliteration': 'Amsaynā wa amsa-l-mulku lillāh, wal-ḥamdu lillāh',
      'translation':
          'We have entered the evening and the kingdom belongs to Allah, and all praise is for Allah',
      'reference': 'Muslim',
      'benefits': 'Protection in the evening',
    },

    // TRAVEL DU'ĀS
    {
      'id': 'travel_1',
      'category': 'Travel',
      'title': 'Boarding Vehicle',
      'arabic':
          'سُبْحَانَ الَّذِي سَخَّرَ لَنَا هَذَا وَمَا كُنَّا لَهُ مُقْرِنِينَ، وَإِنَّا إِلَى رَبِّنَا لَمُنْقَلِبُونَ',
      'transliteration':
          'Subḥāna-lladhī sakhkhara lanā hādhā wa mā kunnā lahu muqrinīn, wa innā ilā rabbinā la-munqalibūn',
      'translation':
          'Glory be to Him who has subjected this to us, and we could never have it by our efforts. Surely, to our Lord we are returning',
      'reference': 'Quran 43:13-14',
      'benefits': 'Safety during travel',
    },
    {
      'id': 'travel_2',
      'category': 'Travel',
      'title': 'Traveling Du\'ā',
      'arabic':
          'اللَّهُمَّ إِنَّا نَسْأَلُكَ فِي سَفَرِنَا هَذَا الْبِرَّ وَالتَّقْوَى، وَمِنَ الْعَمَلِ مَا تَرْضَى',
      'transliteration':
          'Allāhumma innā nas\'aluka fī safarinā hādha-l-birra wat-taqwā, wa mina-l-ʿamali mā tarḍā',
      'translation':
          'O Allah, we ask You on this journey for righteousness, piety, and deeds that are pleasing to You',
      'reference': 'Tirmidhi',
      'benefits': 'Blessed journey',
    },

    // IFTAR (BREAKING FAST)
    {
      'id': 'iftar_1',
      'category': 'Iftar',
      'title': 'Breaking Fast',
      'arabic':
          'ذَهَبَ الظَّمَأُ، وَابْتَلَّتِ الْعُرُوقُ، وَثَبَتَ الأَجْرُ إِنْ شَاءَ اللَّهُ',
      'transliteration':
          'Dhahaba-ẓ-ẓama\', wa-btallati-l-ʿurūq, wa thabata-l-ajru in shā\' Allāh',
      'translation':
          'The thirst is gone, the veins are moistened, and the reward is confirmed, if Allah wills',
      'reference': 'Abu Dawud',
      'benefits': 'Accepted du\'ā at iftar',
    },

    // DISTRESS & ANXIETY
    {
      'id': 'distress_1',
      'category': 'Distress',
      'title': 'Relief from Anxiety',
      'arabic':
          'اللَّهُمَّ إِنِّي أَعُوذُ بِكَ مِنَ الْهَمِّ وَالْحَزَنِ، وَالْعَجْزِ وَالْكَسَلِ',
      'transliteration':
          'Allāhumma innī aʿūdhu bika mina-l-hammi wal-ḥazan, wal-ʿajzi wal-kasal',
      'translation':
          'O Allah, I seek refuge in You from worry and grief, from helplessness and laziness',
      'reference': 'Bukhari',
      'benefits': 'Relief from anxiety',
    },
    {
      'id': 'distress_2',
      'category': 'Distress',
      'title': 'Du\'ā of Yunus (AS)',
      'arabic':
          'لَا إِلَهَ إِلَّا أَنْتَ سُبْحَانَكَ إِنِّي كُنْتُ مِنَ الظَّالِمِينَ',
      'transliteration':
          'Lā ilāha illā anta subḥānaka innī kuntu mina-ẓ-ẓālimīn',
      'translation':
          'There is no deity except You; glory be to You. Indeed, I have been of the wrongdoers',
      'reference': 'Quran 21:87',
      'benefits': 'Relief from any difficulty',
    },

    // BEFORE SLEEP
    {
      'id': 'sleep_1',
      'category': 'Sleep',
      'title': 'Before Sleeping',
      'arabic': 'بِاسْمِكَ اللَّهُمَّ أَمُوتُ وَأَحْيَا',
      'transliteration': 'Bismika Allāhumma amūtu wa aḥyā',
      'translation': 'In Your name, O Allah, I die and I live',
      'reference': 'Bukhari',
      'benefits': 'Protection during sleep',
    },

    // GRATITUDE
    {
      'id': 'gratitude_1',
      'category': 'Gratitude',
      'title': 'Thanking Allah',
      'arabic':
          'الْحَمْدُ لِلَّهِ الَّذِي أَطْعَمَنَا وَسَقَانَا، وَكَفَانَا، وَآوَانَا',
      'transliteration':
          'Al-ḥamdu lillāhi-lladhī aṭʿamanā wa saqānā, wa kafānā, wa āwānā',
      'translation':
          'All praise is for Allah who fed us, gave us drink, sufficed us, and gave us shelter',
      'reference': 'Muslim',
      'benefits': 'Expressing gratitude',
    },

    // SEEKING KNOWLEDGE
    {
      'id': 'knowledge_1',
      'category': 'Knowledge',
      'title': 'Seeking Beneficial Knowledge',
      'arabic':
          'اللَّهُمَّ انْفَعْنِي بِمَا عَلَّمْتَنِي، وَعَلِّمْنِي مَا يَنْفَعُنِي',
      'transliteration':
          'Allāhumma-nfaʿnī bimā ʿallamtanī, wa ʿallimnī mā yanfaʿunī',
      'translation':
          'O Allah, benefit me with what You have taught me, and teach me what will benefit me',
      'reference': 'Ibn Majah',
      'benefits': 'Beneficial knowledge',
    },

    // ENTERING MASJID
    {
      'id': 'masjid_1',
      'category': 'Masjid',
      'title': 'Entering Masjid',
      'arabic': 'اللَّهُمَّ افْتَحْ لِي أَبْوَابَ رَحْمَتِكَ',
      'transliteration': 'Allāhumma-ftaḥ lī abwāba raḥmatik',
      'translation': 'O Allah, open for me the doors of Your mercy',
      'reference': 'Muslim',
      'benefits': 'Entering with humility',
    },

    // LEAVING MASJID
    {
      'id': 'masjid_2',
      'category': 'Masjid',
      'title': 'Leaving Masjid',
      'arabic': 'اللَّهُمَّ إِنِّي أَسْأَلُكَ مِنْ فَضْلِكَ',
      'transliteration': 'Allāhumma innī as\'aluka min faḍlik',
      'translation': 'O Allah, I ask You from Your bounty',
      'reference': 'Muslim',
      'benefits': 'Seeking Allah\'s favor',
    },

    // RAIN
    {
      'id': 'rain_1',
      'category': 'Weather',
      'title': 'When It Rains',
      'arabic': 'اللَّهُمَّ صَيِّبًا نَافِعًا',
      'transliteration': 'Allāhumma ṣayyiban nāfiʿā',
      'translation': 'O Allah, make it beneficial rain',
      'reference': 'Bukhari',
      'benefits': 'Blessed rain',
    },
  ];

  static List<String> getCategories() {
    return allDuas.map((dua) => dua['category'] as String).toSet().toList()
      ..sort();
  }

  static List<Map<String, dynamic>> getDuasByCategory(String category) {
    return allDuas.where((dua) => dua['category'] == category).toList();
  }
}
