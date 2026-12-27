// Markiva Heritage World — Bilingual Educational Dataset (Prompts 26–40)

const HW_DAILY = {
  todayInHistory: {
    date: "Dec 27",
    en: "1911 — 'Jana Gana Mana' was first sung publicly at the Calcutta session of the Indian National Congress, later adopted as India’s National Anthem.",
    ta: "1911 — 'ஜன கண மன' பாடல் முதன்முதலில் கல்கத்தாவில் பாடப்பட்டது; பின்னர் இந்தியாவின் தேசிய கீதமாக ஏற்றுக்கொள்ளப்பட்டது.",
  },
  heritageOfDay: {
    title: { en: "Keeladi Excavations (Tamil Nadu)", ta: "கீழடி அகழாய்வு (தமிழ்நாடு)" },
    desc: {
      en: "Brick drainage structures, Tamil-Brahmi inscribed potsherds, and craft beads near the Vaigai River reveal thriving urban life around the 6th century BCE.",
      ta: "வைகை ஆற்றங்கரையில் கண்டறியப்பட்ட செங்கல் வடிகால்கள் மற்றும் தமிழ்-பிராமி மட்கல ஓடுகள் கி.மு. 6-ஆம் நூற்றாண்டு நகர்ப்புற வாழ்க்கையைக் காட்டுகின்றன.",
    },
  },
  unknownFact: {
    en: "Chola bronze sculptures use the lost-wax ('cire perdue') technique—every single sculpture is one-of-a-kind because its clay mould is broken to reveal it.",
    ta: "சோழர் செப்புச் சிலைகள் மெழுகு அச்சு முறையில் உருவாக்கப்பட்டன; களிமண் அச்சை உடைத்து எடுப்பதால் ஒவ்வொரு சிலையும் தனித்துவமானது.",
  },
  wordOfDay: {
    word: "Kalvettu (கல்வெட்டு)",
    meaning: {
      en: "Stone inscription — official royal grants, temple donations, irrigation rules, and poetry carved durably onto temple walls and pillars.",
      ta: "கோயில் சுவர்களிலும் தூண்களிலும் செதுக்கப்பட்ட அரச ஆணைகள், கொடைகள் மற்றும் வரலாற்றுச் செய்திகள்.",
    },
  },
};

const HW_PILLARS = [
  { key: "READ", icon: "📖", en: "Explore books, Sangam epics, and historical literature.", ta: "நூல்கள், சங்க இலக்கியங்கள் மற்றும் வரலாற்றுப் படைப்புகளைப் படிக்கவும்." },
  { key: "DISCOVER", icon: "🧭", en: "Journey through Tamil, Indian, and World civilizations.", ta: "தமிழ், இந்திய மற்றும் உலக நாகரிகங்களை அறிந்துகொள்ளுங்கள்." },
  { key: "UNDERSTAND", icon: "✨", en: "Clarify doubts with bilingual AI tutoring & visual guides.", ta: "தமிழ் மற்றும் ஆங்கில AI வழிகாட்டியுடன் ஐயங்களைத் தீர்த்துக்கொள்ளுங்கள்." },
  { key: "PRESERVE", icon: "🛡️", en: "Document local traditions responsibly and protect heritage.", ta: "உள்ளூர் பாரம்பரியங்களைப் பொறுப்புடன் ஆவணப்படுத்திப் பாதுகாக்கவும்." },
];

const HW_DASHBOARD_TILES = [
  { id: "tamil", icon: "🏛️", en: "Tamil Heritage", ta: "தமிழ் பாரம்பரியம்", subEn: "Sangam, kingdoms, Keeladi & inscriptions", subTa: "சங்க இலக்கியம், மூவேந்தர் & கீழடி" },
  { id: "civilizations", icon: "⏳", en: "Ancient Civilizations", ta: "பண்டைய நாகரிகங்கள்", subEn: "Indus, Vedic, Maurya, Gupta, Chola, Mughal", subTa: "சிந்து, மௌரியர், குப்தர், சோழர் & முகலாயர்" },
  { id: "world", icon: "🌍", en: "World Heritage", ta: "உலகப் பாரம்பரியம்", subEn: "UNESCO sites across continents", subTa: "உலகின் யுனெஸ்கோ பாரம்பரியத் தலங்கள்" },
  { id: "arts", icon: "🎭", en: "Arts & Traditions", ta: "கலை & பண்பாடு", subEn: "Architecture, dance, music & festivals", subTa: "கட்டிடக்கலை, நடனம், இசை & விழாக்கள்" },
  { id: "knowledge", icon: "🔬", en: "Ancient Knowledge", ta: "பண்டைய அறிவியல்", subEn: "Science, archaeology & cultural maps", subTa: "அறிவியல், அகழாய்வு & பண்பாட்டு வரைபடம்" },
  { id: "learning", icon: "🎓", en: "Student Learning Centre", ta: "மாணவர் கற்றல் மையம்", subEn: "Notes, AI Tutor, stories & preservation", subTa: "குறிப்புகள், AI ஆசிரியர் & பாதுகாப்பு" },
];

// Prompt 27 — Tamil Heritage and Civilization
const HW_TAMIL_HERITAGE = [
  {
    tag: "Literature",
    title: { en: "Sangam Literature & Five Great Epics", ta: "சங்க இலக்கியம் & ஐம்பெருங்காப்பியங்கள்" },
    body: {
      en: "Ettuthokai and Pattuppattu capture love (Agam) and valor/ethics (Puram). The Five Great Epics—Silappathikaram, Manimekalai, Civaka Cintamani, Valayapathi, and Kundalakesi—explore justice, compassion, and trade life.",
      ta: "எட்டுத்தொகையும் பத்துப்பாட்டும் அகம் மற்றும் புறம் வாழ்க்கையைப் பதிவு செய்கின்றன. சிலப்பதிகாரம், மணிமேகலை உள்ளிட்ட ஐம்பெருங்காப்பியங்கள் நீதியையும் பண்பாட்டையும் விளக்குகின்றன.",
    },
  },
  {
    tag: "Kingdoms",
    title: { en: "Chera, Chola, Pandya & Pallava", ta: "சேர, சோழ, பாண்டிய & பல்லவ அரசுகள்" },
    body: {
      en: "The Muvendar (Chera, Chola, Pandya) guided maritime spice trade, irrigation tanks, and Sangam patronage, while the Pallavas pioneered rock-cut granite temples at Kanchipuram and Mahabalipuram.",
      ta: "மூவேந்தர்கள் கடல் வணிகம், நீர்ப்பாசனம் மற்றும் தமிழ்ப் புலமையை வளர்த்தனர்; பல்லவர்கள் மாமல்லபுரம் மற்றும் காஞ்சிபுரத்தில் கற்றளிகளையும் குடைவரைகளையும் உருவாக்கினர்.",
    },
  },
  {
    tag: "Archaeology",
    title: { en: "Keeladi Archaeological Discoveries", ta: "கீழடி அகழாய்வுக் கண்டறிதல்கள்" },
    body: {
      en: "Located along the Vaigai River near Madurai, Keeladi yielded brick water channels, spindle whorls (textile weaving), glass beads, and Tamil-Brahmi inscribed pottery confirming widespread literacy and urban trade.",
      ta: "வைகை ஆற்றங்கரையில் அமைந்த கீழடியில் செங்கல் வடிகால்கள், நூற்புக் கருவிகள், பாசி மணிகள் மற்றும் தமிழ்-பிராமி எழுத்துப் பொறித்த மட்கல ஓடுகள் கிடைத்துள்ளன.",
    },
  },
  {
    tag: "Architecture",
    title: { en: "Temple Architecture & Kalvettu Inscriptions", ta: "கோயில் கட்டிடக்கலை & கல்வெட்டுகள்" },
    body: {
      en: "Grand stone complexes like Thanjavur Brihadeeswarar and Madurai Meenakshi display sculpted gopurams and carved Tamil inscriptions recording village assemblies (Kudavolai), land donations, and civic water sharing.",
      ta: "தஞ்சைப் பெரிய கோயில் மற்றும் மதுரை மீனாட்சியம்மன் கோயில் சுவர்களில் உள்ள கல்வெட்டுகள் குடவோலை தேர்தல் முறை, கொடைகள் மற்றும் நீர்ப்பாசன விதிகளைப் பதிவு செய்கின்றன.",
    },
  },
  {
    tag: "Daily Life",
    title: { en: "Traditional Food, Clothing & Agriculture", ta: "பாரம்பரிய உணவு, உடை & வேளாண்மை" },
    body: {
      en: "Five ecological landscapes (Thinai: Kurinji, Mullai, Marutham, Neithal, Palai) shaped crops like millets, rice, and pulses alongside cotton/silk attire (veshti, saree) and balanced banana-leaf hospitality.",
      ta: "குறிஞ்சி, முல்லை, மருதம், நெய்தல், பாலை ஆகிய ஐந்திணைகள் சிறுதானியம், நெல் வேளாண்மை, பருத்தி-பட்டு ஆடைகள் மற்றும் வாழை இலை விருந்தோம்பலை வடிவமைத்தன.",
    },
  },
  {
    tag: "Knowledge",
    title: { en: "Maritime Trade & Siddha Traditions", ta: "கடல் வணிகம் & சித்த மருத்துவ மரபு" },
    body: {
      en: "Ancient ports like Puhar (Kaveripoompattinam), Korkai, and Musiri traded pepper, pearls, and textiles with Rome and Southeast Asia. Siddha traditions emphasize diet, herbs, and seasonal balance (always studied alongside modern evidence-based medicine).",
      ta: "பூம்புகார், கொற்கை, முசிறி துறைமுகங்கள் ரோம் மற்றும் தென்கிழக்கு ஆசியாவுடன் வணிகம் செய்தன. சித்த மரபு உணவு, மூலிகை மற்றும் பருவச் சமநிலையை வலியுறுத்துகிறது (நவீன மருத்துவ அறிவுடன் ஒப்பிட்டு அறிய வேண்டும்).",
    },
  },
];

// Prompt 28 — Indian Civilization Explorer
const HW_CIVILIZATIONS = [
  {
    era: "c. 2600–1900 BCE",
    title: { en: "Indus Valley Civilization", ta: "சிந்து சமவெளி நாகரிகம்" },
    highlights: {
      en: "Grid-planned brick cities (Harappa, Mohenjo-Daro, Dholavira), covered drainage, granaries, Lothal dockyard, and standardized weights.",
      ta: "ஹரப்பா, மொகஞ்சதாரோ, தோலாவிரா திட்டமிட்ட நகரங்கள், மூடிய வடிகால், லோத்தல் கப்பல் துறை மற்றும் சீரான எடைக்கற்கள்.",
    },
  },
  {
    era: "c. 1500–600 BCE",
    title: { en: "Vedic Period", ta: "வேத காலம்" },
    highlights: {
      en: "Oral preservation of philosophical texts, early agricultural settlements, village assemblies (Sabha and Samiti), and development of iron tools.",
      ta: "வாய்மொழி இலக்கிய மரபு, வேளாண் குடியேற்றங்கள், சபா மற்றும் சமிதி எனும் அவைகள், இரும்புக் கருவிகளின் பயன்பாடு.",
    },
  },
  {
    era: "322–185 BCE",
    title: { en: "Mauryan Empire", ta: "மௌரியப் பேரரசு" },
    highlights: {
      en: "Administrative unity under Chandragupta and Ashoka, Arthashastra governance treatises, Dhamma rock edicts, roads, and rest houses.",
      ta: "சந்திரகுப்தர் மற்றும் அசோகர் கால நிர்வாகம், அர்த்தசாஸ்திரம், தர்மக் கல்வெட்டுகள் மற்றும் பொது சாலை அமைப்பு.",
    },
  },
  {
    era: "320–550 CE",
    title: { en: "Gupta Empire", ta: "குப்தப் பேரரசு" },
    highlights: {
      en: "Decimal system advancements, Aryabhata's astronomy, Nalanda learning center, Sanskrit drama (Kalidasa), and Ajanta cave murals.",
      ta: "தசம எண் முறை, ஆர்யபட்டாவின் வானியல், நாளந்தா பல்கலைக்கழகம், காளிதாசர் இலக்கியம் மற்றும் அஜந்தா ஓவியங்கள்.",
    },
  },
  {
    era: "9th–13th Century CE",
    title: { en: "Imperial Chola Empire", ta: "பிற்காலச் சோழப் பேரரசு" },
    highlights: {
      en: "Local self-government (Uttaramerur inscriptions), monumental Dravidian stone temples, Chola bronze casting, and Indian Ocean trade guilds.",
      ta: "உத்திரமேரூர் கல்வெட்டு உள்ளாட்சி முறை, பிரகதீஸ்வரர் கோயில், செப்புச் சிலைகள் மற்றும் கடல்கடந்த வணிகக் குழுக்கள்.",
    },
  },
  {
    era: "1526–1707 CE",
    title: { en: "Mughal Period", ta: "முகலாயப் பேரரசு" },
    highlights: {
      en: "Indo-Persian architecture (Taj Mahal, Red Fort, Fatehpur Sikri), miniature painting workshops, garden engineering, and bustling textile trade.",
      ta: "இந்தோ-பாரசீகக் கட்டிடக்கலை (தாஜ்மஹால், செங்கோட்டை), நுண்ணிய ஓவியங்கள், தோட்டக்கலை மற்றும் துணி வணிகம்.",
    },
  },
];

// Prompt 29 — World Heritage Explorer
const HW_WORLD_HERITAGE = [
  {
    country: "India",
    status: "UNESCO Cultural Site (1983)",
    title: { en: "Taj Mahal", ta: "தாஜ்மஹால்" },
    body: {
      en: "White marble monument in Agra uniting symmetry, calligraphy, and garden water engineering. Protected through strict pollution buffer zones.",
      ta: "ஆக்ராவில் சமச்சீர் கட்டிடக்கலை மற்றும் நீர்த்தோட்ட அமைப்புடன் திகழும் வெண்பளிங்குச் சின்னம்.",
    },
  },
  {
    country: "Peru",
    status: "UNESCO Mixed Site (1983)",
    title: { en: "Machu Picchu", ta: "மாச்சு பிச்சு" },
    body: {
      en: "15th-century Inca citadel terraced high in the Andes Mountains using mortar-free dry-stone walls resistant to earthquakes.",
      ta: "ஆண்டிஸ் மலைத்தொடரில் நிலநடுக்கம் தாங்கும் உலர்கல் சுவர்களுடன் 15-ஆம் நூற்றாண்டில் கட்டப்பட்ட இன்கா நகரம்.",
    },
  },
  {
    country: "Egypt",
    status: "UNESCO Cultural Site (1979)",
    title: { en: "Pyramids of Giza", ta: "கிசா பிரமிடுகள்" },
    body: {
      en: "Ancient Old Kingdom royal monuments demonstrating remarkable surveying precision, limestone quarrying, and astronomy alignment.",
      ta: "பண்டைய எகிப்தியர்களின் அளவியல் துல்லியத்தையும் வானியல் அறிவையும் வெளிப்படுத்தும் பிரம்மாண்ட நினைவுச்சின்னங்கள்.",
    },
  },
  {
    country: "Greece",
    status: "UNESCO Cultural Site (1987)",
    title: { en: "Acropolis of Athens", ta: "ஏதென்ஸ் அக்ரோபோலிஸ்" },
    body: {
      en: "Hilltop sanctuary crowned by the Parthenon, celebrating classical civic architecture, optical curvature engineering, and democracy's origins.",
      ta: "பார்த்தினான் கோயிலுடன் கூடிய இந்தக் குன்றுநகரம் செவ்வியல் கட்டிடக்கலைக்கும் ஜனநாயக மரபிற்கும் அடையாளம்.",
    },
  },
  {
    country: "Cambodia",
    status: "UNESCO Cultural Site (1992)",
    title: { en: "Angkor Archaeological Park", ta: "அங்கோர் வாட்" },
    body: {
      en: "Vast medieval city featuring Angkor Wat's sandstone bas-reliefs and immense hydraulic reservoirs supporting regional rice agriculture.",
      ta: "மணற்கல் புடைப்புச் சிற்பங்களும் பெரிய நீர்த்தேக்கக் கால்வாய்களும் கொண்ட வரலாற்று நகரம்.",
    },
  },
  {
    country: "Japan",
    status: "UNESCO Cultural Site (1994)",
    title: { en: "Historic Monuments of Ancient Kyoto", ta: "கியோட்டோ வரலாற்று நினைவுச்சின்னங்கள்" },
    body: {
      en: "Wooden temples, interlocking kigumi joinery, tranquil moss gardens, and seasonal preservation practices spanning over a millennium.",
      ta: "ஆணிகள் இல்லாத மர இணைப்புக் கலை (கிகுமி) மற்றும் அமைதியான தோட்டங்கள் கொண்ட பாரம்பரிய நகரம்.",
    },
  },
];

// Prompt 30, 31, 32 — Arts, Architecture, Dance, Music, Festivals
const HW_ARTS_TRADITIONS = [
  {
    tag: "Architecture",
    title: { en: "Dravidian, Nagara & Vesara Styles", ta: "திராவிட, நாகர & வேசரக் கட்டிடக்கலை" },
    body: {
      en: "Dravidian (South India) features stepped pyramid vimanas & towering gopurams; Nagara (North India) highlights curving beehive shikharas; Vesara (Deccan) harmoniously blends both styles.",
      ta: "திராவிடக் கலை (தென் இந்தியா) படிநிலை விமானங்களும் கோபுரங்களும் கொண்டது; நாகரக் கலை (வட இந்தியா) வளைந்த சிகரங்களைக் கொண்டது; வேசரக் கலை இரண்டையும் இணைக்கிறது.",
    },
  },
  {
    tag: "Craft & Painting",
    title: { en: "Murals, Bronze Casting & Weaving", ta: "சுவரோவியம், செப்புச் சிலை & நெசவு" },
    body: {
      en: "From Ajanta/Sittanavasal natural-pigment murals to Chola lost-wax bronzes, Kanchipuram zari silk, terracotta pottery, and bamboo basketry—materials come directly from local ecology.",
      ta: "சித்தன்னவாசல்-அஜந்தா சுவரோவியங்கள், சோழர் செப்புச் சிலைகள், காஞ்சிப் பட்டு மற்றும் மண்பாண்டங்கள் அனைத்தும் உள்ளூர் இயற்கைப் பொருட்களால் உருவாக்கப்பட்டவை.",
    },
  },
  {
    tag: "Dance",
    title: { en: "Classical & Folk Dances of India", ta: "இந்தியச் செவ்வியல் & நாட்டுப்புற நடனங்கள்" },
    body: {
      en: "Classical forms include Bharatanatyam, Kathak, Kathakali, Kuchipudi, and Odissi, joined by lively folk traditions like Karagattam, Oyilattam, Bhangra, Garba, and Lavani.",
      ta: "பரதநாட்டியம், கதக், கதகளி, குச்சிப்புடி, ஒடிசி போன்ற செவ்வியல் நடனங்களுடன் கரகாட்டம், ஒயிலாட்டம், பாங்க்ரா, கர்பா போன்ற நாட்டுப்புறக் கலைகளும் செழிக்கின்றன.",
    },
  },
  {
    tag: "Music",
    title: { en: "Carnatic & Hindustani Traditions", ta: "கர்நாடக & இந்துஸ்தானி இசை" },
    body: {
      en: "Both share ragas (melodic grammar) and talas (rhythm cycles). Carnatic centers on compositions and mridangam/veena/nadaswaram; Hindustani emphasizes long meditative alaps with sitar/tabla/bansuri.",
      ta: "இரண்டும் ராகம் மற்றும் தாளத்தை அடிப்படையாகக் கொண்டவை. கர்நாடக இசையில் வீணை, மிருதங்கம், நாதஸ்வரமும்; இந்துஸ்தானியில் சிதார், தபேலா, புல்லாங்குழலும் முக்கியமானவை.",
    },
  },
  {
    tag: "Festivals",
    title: { en: "Pongal, Tamil New Year, Diwali, Holi & Onam", ta: "பொங்கல், தமிழ்ப் புத்தாண்டு, தீபாவளி, ஹோலி & ஓணம்" },
    body: {
      en: "Celebrating gratitude, harvest cycles, light, and community harmony—each festival carries unique regional foods, music, kolam/rangoli art, and family traditions across states.",
      ta: "அறுவடை, நன்றி உணர்வு, ஒளி மற்றும் ஒற்றுமையைக் கொண்டாடும் இந்தப் பண்டிகைகள் ஒவ்வொரு பகுதியின் தனித்துவமான உணவு, கோலம் மற்றும் இசையுடன் இணைந்துள்ளன.",
    },
  },
  {
    tag: "Festivals",
    title: { en: "Baisakhi, Eid & Christmas", ta: "பைசாகி, ஈத் & கிறிஸ்துமஸ்" },
    body: {
      en: "Reflecting India's plural cultural tapestry: Baisakhi honors spring harvest & Khalsa heritage; Eid celebrates charity, prayer, and shared feasts; Christmas marks peace, carols, and giving.",
      ta: "இந்தியாவின் பன்முகத்தன்மையைக் காட்டும் விழாக்கள்: பைசாகி அறுவடையையும், ஈத் தானம்-சமத்துவத்தையும், கிறிஸ்துமஸ் அமைதி-அன்பையும் கொண்டாடுகின்றன.",
    },
  },
];

// Prompt 33 — Ancient Science & Traditional Knowledge
const HW_ANCIENT_SCIENCE = [
  {
    evidence: "fact",
    tag: "Documented Evidence",
    title: { en: "Mathematics & Astronomy (Aryabhata, Brahmagupta)", ta: "கணிதம் & வானியல் (ஆர்யபட்டா, பிரம்மகுப்தர்)" },
    body: {
      en: "Sanskrit texts rigorously formalized zero as a numeral, place-value arithmetic, trigonometry tables, eclipse geometry, and Earth's axial rotation.",
      ta: "பூஜ்யம், இடமதிப்பு எண்முறை, முக்கோணவியல் மற்றும் கிரகணக் கணக்கீடுகள் பழமையான கணித நூல்களில் ஆதாரப்பூர்வமாகப் பதிவு செய்யப்பட்டுள்ளன.",
    },
  },
  {
    evidence: "fact",
    tag: "Documented Evidence",
    title: { en: "Metallurgy: Delhi Iron Pillar & Wootz Steel", ta: "உலோகவியல்: டெல்லி இரும்புத் தூண் & வூட்ஸ் எஃகு" },
    body: {
      en: "The 1,600-year-old iron pillar in Delhi resists heavy rust thanks to high-phosphorus protective oxide layers, while South Indian crucible 'wootz' steel was prized globally for blades.",
      ta: "1,600 ஆண்டு பழமையான டெல்லி இரும்புத் தூண் துருப்பிடிக்காத வேதியியல் அமைப்பையும், தென்னிந்திய வூட்ஸ் எஃகு உலகப் புகழையும் பெற்றிருந்தன.",
    },
  },
  {
    evidence: "fact",
    tag: "Documented Evidence",
    title: { en: "Water Management & Kallanai Dam", ta: "நீர் மேலாண்மை & கல்லணை" },
    body: {
      en: "Built on the Kaveri River around the 2nd century CE by Karikala Chola, Kallanai uses interlocked stone blocks in flowing water to divert irrigation channels—and remains in use today.",
      ta: "கரிகாலச் சோழன் கி.பி. 2-ஆம் நூற்றாண்டில் கட்டிய கல்லணை இன்றும் காவிரிப் பாசனத்திற்குப் பயன்படும் பொறியியல் அதிசயம்.",
    },
  },
  {
    evidence: "folklore",
    tag: "Traditional Knowledge vs Modern Science",
    title: { en: "Medicine History (Siddha & Ayurveda)", ta: "மருத்துவ வரலாறு (சித்தா & ஆயுர்வேதம்)" },
    body: {
      en: "Historical texts systematically recorded herbal formulations, diet, and hygiene practices. Students should distinguish historically valuable observation from claims requiring modern clinical testing.",
      ta: "மூலிகை மற்றும் உணவு முறைகளைப் பதிவு செய்த பண்டைய நூல்களைப் போற்றும் அதேவேளையில், நவீன அறிவியல் சான்றுகளுடன் ஒப்பிட்டுப் புரிந்துகொள்ள வேண்டும்.",
    },
  },
];

// Prompt 34 — Archaeology & Ancient Discoveries
const HW_ARCHAEOLOGY = [
  {
    tag: "Tamil Nadu",
    title: { en: "Keeladi & Adichanallur", ta: "கீழடி & ஆதிச்சநல்லூர்" },
    body: {
      en: "Excavations reveal Tamil-Brahmi script, brick drainage, iron tools, and burial urns—offering physical evidence of Iron Age and Sangam-era communities.",
      ta: "தமிழ்-பிராமி எழுத்து, செங்கல் கட்டுமானம், இரும்புக் கருவிகள் மற்றும் முதுமக்கள் தாழிகள் சங்க காலச் சமூக வாழ்விற்குச் சான்றுகளாக உள்ளன.",
    },
  },
  {
    tag: "India",
    title: { en: "Dholavira Water Reservoirs", ta: "தோலாவிரா நீர்த்தேக்கங்கள்" },
    body: {
      en: "Stepped stone reservoirs carved inside an arid island city show how Indus engineers harvested scarce desert rain reliably.",
      ta: "வறண்ட தீவுப் பகுதியில் மழைநீரைச் சேமிக்க சிந்து சமவெளி மக்கள் கட்டிய கல் நீர்த்தேக்கங்கள்.",
    },
  },
  {
    tag: "World",
    title: { en: "Rosetta Stone & Pompeii", ta: "ரோசெட்டா கல் & பாம்பே நகரம்" },
    body: {
      en: "The Rosetta Stone unlocked Egyptian hieroglyphs via three parallel scripts, while volcanic ash at Pompeii froze daily Roman streets, bakeries, and murals in place.",
      ta: "ரோசெட்டா கல் எகிப்திய எழுத்துக்களைப் படிக்க உதவியது; பாம்பே நகரின் சாம்பல் அடுக்கு அன்றைய ரோமானிய வாழ்க்கையை அப்படியே பாதுகாத்தது.",
    },
  },
  {
    tag: "Method",
    title: { en: "How Archaeologists Date & Preserve", ta: "தொல்லியலாளர்கள் காலத்தைக் கணிக்கும் முறை" },
    body: {
      en: "Stratigraphy (soil layers), radiocarbon (C-14) dating of organic charcoal, script paleography, and careful conservation prevent artefacts from decaying after excavation.",
      ta: "மண் அடுக்குகள் (Stratigraphy), கரிமக் காலக் கணிப்பு (C-14) மற்றும் எழுத்து ஆய்வு மூலம் பொருட்களின் காலம் கண்டறியப்படுகிறது.",
    },
  },
];

// Prompt 35 — Interactive Cultural Map Pins
const HW_MAP_PINS = [
  { id: "pin-keeladi", x: 562, y: 274, region: "Tamil Nadu", era: "6th c. BCE", cat: "Archaeology", name: { en: "Keeladi", ta: "கீழடி" }, desc: { en: "Sangam-era urban settlement along the Vaigai River with brick drains and Tamil-Brahmi pottery.", ta: "வைகை ஆற்றங்கரையில் அமைந்த சங்க கால நகர்ப்புறக் குடியேற்றம்." } },
  { id: "pin-mahab", x: 572, y: 256, region: "Tamil Nadu", era: "7th c. CE", cat: "Temple", name: { en: "Mahabalipuram", ta: "மாமல்லபுரம்" }, desc: { en: "Pallava coastal rock-cut shrines, Shore Temple, and Pancha Rathas.", ta: "பல்லவர் காலக் கடற்கரைக் கோயில் மற்றும் பஞ்ச ரதங்கள்." } },
  { id: "pin-thanjavur", x: 566, y: 266, region: "Tamil Nadu", era: "1010 CE", cat: "Temple", name: { en: "Thanjavur", ta: "தஞ்சாவூர்" }, desc: { en: "Chola capital housing Brihadeeswarar Temple, bronze casting, and Tanjore painting.", ta: "பிரகதீஸ்வரர் கோயில் மற்றும் சோழர் செப்புச் சிலைகள் கொண்ட நகரம்." } },
  { id: "pin-hampi", x: 552, y: 244, region: "India", era: "14th c. CE", cat: "Monument", name: { en: "Hampi", ta: "ஹம்பி" }, desc: { en: "Vijayanagara stone chariot and musical pillars along the Tungabhadra River.", ta: "விஜயநகரக் கல் தேர் மற்றும் இசைத் தூண்கள் கொண்ட நகரம்." } },
  { id: "pin-agra", x: 556, y: 204, region: "India", era: "1648 CE", cat: "Monument", name: { en: "Agra & Delhi", ta: "ஆக்ரா & டெல்லி" }, desc: { en: "Home to the Taj Mahal, Red Fort, and Delhi Iron Pillar.", ta: "தாஜ்மஹால், செங்கோட்டை மற்றும் இரும்புத் தூண் அமைந்துள்ள பகுதி." } },
  { id: "pin-giza", x: 454, y: 200, region: "World", era: "2560 BCE", cat: "World Site", name: { en: "Giza, Egypt", ta: "கிசா, எகிப்து" }, desc: { en: "Ancient limestone pyramids demonstrating precise astronomical alignment.", ta: "வானியல் துல்லியத்துடன் கட்டப்பட்ட பண்டைய பிரமிடுகள்." } },
  { id: "pin-athens", x: 438, y: 170, region: "World", era: "447 BCE", cat: "World Site", name: { en: "Athens, Greece", ta: "ஏதென்ஸ், கிரேக்கம்" }, desc: { en: "Acropolis & Parthenon overlooking classical Mediterranean heritage.", ta: "பார்த்தினான் கோயில் அமைந்துள்ள செவ்வியல் நகரம்." } },
  { id: "pin-angkor", x: 618, y: 244, region: "World", era: "12th c. CE", cat: "World Site", name: { en: "Angkor, Cambodia", ta: "அங்கோர், கம்போடியா" }, desc: { en: "Monumental sandstone bas-reliefs and medieval hydraulic reservoirs.", ta: "மணற்கல் சிற்பங்களும் நீர்த்தேக்கங்களும் கொண்ட நகரம்." } },
  { id: "pin-kyoto", x: 690, y: 180, region: "World", era: "794 CE", cat: "World Site", name: { en: "Kyoto, Japan", ta: "கியோட்டோ, ஜப்பான்" }, desc: { en: "Timber kigumi temples, gardens, and living traditional crafts.", ta: "மர இணைப்புக் கோயில்களும் தோட்டங்களும் கொண்ட நகரம்." } },
  { id: "pin-machu", x: 236, y: 318, region: "World", era: "1450 CE", cat: "World Site", name: { en: "Machu Picchu, Peru", ta: "மாச்சு பிச்சு, பெரு" }, desc: { en: "Andean Inca citadel with dry-stone terraces resistant to earthquakes.", ta: "ஆண்டிஸ் மலையில் கட்டப்பட்ட இன்கா கோட்டை நகரம்." } },
];

// Prompt 36 — Past vs Present
const HW_PAST_VS_PRESENT = [
  {
    topic: { en: "Education", ta: "கல்வி" },
    past: { en: "Gurukulas, palm-leaf manuscripts (Olai Chuvadi), oral memorization, and monastery universities like Nalanda.", ta: "குருகுலம், ஓலைச்சுவடிகள், வாய்மொழிக் கல்வி மற்றும் நாளந்தா போன்ற பல்கலைக்கழகங்கள்." },
    present: { en: "Schools, digital libraries, interactive AI tutors, and global research collaboration.", ta: "பள்ளிகள், டிஜிட்டல் நூலகங்கள், AI வழிகாட்டிகள் மற்றும் உலகளாவிய இணையக் கல்வி." },
    why: { en: "Printing, electricity, and digital networks democratized access while critical thinking and mentorship remain vital.", ta: "அச்சுக்கலையும் இணையமும் கல்வியை அனைவருக்கும் கொண்டு சேர்த்தன." },
  },
  {
    topic: { en: "Architecture", ta: "கட்டிடக்கலை" },
    past: { en: "Thick stone, lime mortar, shaded courtyards, and passive stepwell cooling adapted to local climates.", ta: "கல், சுண்ணாம்பு, நிழல் முற்றங்கள் மற்றும் காலநிலைக்கு ஏற்ற இயற்கை குளிர்விப்பு." },
    present: { en: "Steel-concrete high-rises, glass facades, and rising green/sustainable heritage-inspired designs.", ta: "கான்கிரீட் மாடிகள் மற்றும் இன்று மீண்டும் வளரும் பசுமைக் கட்டிடக்கலை." },
    why: { en: "Rapid urban populations required vertical speed; architects now revisit ancient passive cooling.", ta: "நகர்ப்புற வளர்ச்சிக்கேற்ப வேகமான கட்டுமானம் வந்தாலும் இயற்கை குளிர்விப்பு மீண்டும் ஏற்கப்படுகிறது." },
  },
  {
    topic: { en: "Food & Agriculture", ta: "உணவு & வேளாண்மை" },
    past: { en: "Native millets, earthen-pot cooking, tank irrigation, and organic seasonal harvests.", ta: "சிறுதானியங்கள், மண்பானைச் சமையல், ஏரிப் பாசனம் மற்றும் பருவக்கால வேளாண்மை." },
    present: { en: "Mechanized farming, global supply chains, packaged food, plus renewed interest in millets and organic produce.", ta: "இயந்திர வேளாண்மை, உலகளாவிய உணவுச் சந்தை மற்றும் மீண்டும் வளரும் சிறுதானிய விழிப்புணர்வு." },
    why: { en: "Technology boosted yield, while health and climate concerns revive traditional water-saving crops.", ta: "விளைச்சல் அதிகரித்தாலும் உடல்நலத்திற்காகப் பாரம்பரிய சிறுதானியங்கள் திரும்பி வருகின்றன." },
  },
  {
    topic: { en: "Communication", ta: "தகவல் தொடர்பு" },
    past: { en: "Royal messengers, temple inscriptions, drum announcements, and handwritten letters.", ta: "தூதர்கள், கல்வெட்டுகள், முரசொலி மற்றும் கைப்பட எழுதிய கடிதங்கள்." },
    present: { en: "Smartphones, instant video calls, cloud archives, and multilingual digital translators.", ta: "ஸ்மார்ட்போன், உடனடி வீடியோ அழைப்பு மற்றும் பன்மொழி டிஜிட்டல் தொடர்பு." },
    why: { en: "Speed grew dramatically, yet stone inscriptions still outlast fragile digital formats unless actively archived!", ta: "வேகம் பெரிதும் வளர்ந்தாலும் கல்வெட்டுகளைப் போலப் பாதுகாக்க நீண்டகால ஆவணப்படுத்தல் அவசியம்." },
  },
];

// Prompt 37 — Cultural Stories & Legends (Clearly labeling Fact vs Folklore vs Mythology)
const HW_STORIES = [
  {
    labelType: "fact",
    labelText: { en: "Historically Verified", ta: "வரலாற்று ஆதாரம் உள்ளது" },
    title: { en: "Kudavolai Village Election (Uttaramerur)", ta: "உத்திரமேரூர் குடவோலைத் தேர்தல்" },
    body: {
      en: "Inscribed on temple walls during Parantaka Chola I's reign, citizens wrote candidate names on palm leaves and drew them from a clay pot to choose fair local committees.",
      ta: "பராந்தக சோழன் காலக் கல்வெட்டுப்படி, பனை ஓலையில் பெயர்களை எழுதி குடத்திலிருந்து எடுத்து நேர்மையான உள்ளாட்சித் தலைவர்கள் தேர்ந்தெடுக்கப்பட்டனர்.",
    },
  },
  {
    labelType: "folklore",
    labelText: { en: "Folklore & Literary Classic", ta: "நாட்டுப்புறக் கதை & இலக்கியம்" },
    title: { en: "Kannagi’s Quest for Justice (Silappathikaram)", ta: "கண்ணகியின் நீதிப் போராட்டம் (சிலப்பதிகாரம்)" },
    body: {
      en: "Composed by Ilango Adigal, this great Tamil epic highlights moral courage and the duty of rulers to verify truth before delivering punishment.",
      ta: "இளங்கோவடிகள் இயற்றிய சிலப்பதிகாரம் நேர்மையான தீர்ப்பு மற்றும் அரச அறத்தின் முக்கியத்துவத்தை வலியுறுத்துகிறது.",
    },
  },
  {
    labelType: "myth",
    labelText: { en: "Mythology & Legend", ta: "புராணம் & தொன்மம்" },
    title: { en: "Tenali Raman’s Witty Court Tales", ta: "தெனாலி ராமன் நகைச்சுவைக் கதைகள்" },
    body: {
      en: "Beloved stories celebrate quick humor and problem-solving in Krishnadevaraya's court—though many specific anecdotes evolved as imaginative oral legends over centuries.",
      ta: "கிருஷ்ணதேவராயர் அவையில் அறிவும் நகைச்சுவையும் இணைந்த கதைகள்; இவற்றில் பல தலைமுறை தலைமுறையாக வளர்ந்த தொன்மக் கதைகளாகும்.",
    },
  },
  {
    labelType: "myth",
    labelText: { en: "World Folklore", ta: "உலக நாட்டுப்புறக் கதை" },
    title: { en: "Polynesian Wayfinding Star Songs", ta: "பாலினீசிய விண்மீன் பயணப் பாடல்கள்" },
    body: {
      en: "Traditional chants blended mythic heroes with real ocean swell maps, helping voyagers memorize vast Pacific sea routes across generations.",
      ta: "புராண நாயகர்களோடு உண்மையான நட்சத்திர மற்றும் அலை வழிகளையும் பாடல்களில் இணைத்துப் பயண வழிகளை நினைவில் வைத்தனர்.",
    },
  },
];

// Prompt 38 — Student Heritage Learning Centre
const HW_STUDY_MATERIALS = [
  { level: "School", diff: "Beginner", title: { en: "Quick Revision: Sangam Age & Muvendar", ta: "விரைவுத் திருப்புதல்: சங்க காலமும் மூவேந்தரும்" }, body: { en: "Summary notes covering Chera (bow), Chola (tiger), Pandya (fish) emblems, capitals, ports, and the Five Great Epics.", ta: "சேரர் (வில்), சோழர் (புலி), பாண்டியர் (மீன்) சின்னங்கள், தலைநகர்கள், துறைமுகங்கள் மற்றும் காப்பியங்கள்." } },
  { level: "School", diff: "Beginner", title: { en: "Project Idea: Interview Your Grandparents", ta: "செயல்திட்டம்: தாத்தா-பாட்டியுடன் நேர்காணல்" }, body: { en: "With family permission, record 3 traditional recipes, proverbs, or festival customs from your hometown and preserve them in My Heritage Journal.", ta: "குடும்ப அனுமதியுடன் 3 பாரம்பரிய சமையல் குறிப்புகள், பழமொழிகள் அல்லது விழா வழக்கங்களைப் பதிவு செய்யுங்கள்." } },
  { level: "College", diff: "Intermediate", title: { en: "Comparative Essay: Dravidian vs Nagara Temples", ta: "ஒப்பீட்டுக் கட்டுரை: திராவிட vs நாகரக் கோயில்கள்" }, body: { en: "Analyze vimana geometry, structural load distribution without mortar, and civic patronage recorded in temple inscriptions.", ta: "விமான வடிவமைப்பு, சுண்ணாம்பில்லாத கல் பூட்டு முறை மற்றும் கல்வெட்டுகளில் காணப்படும் சமூக ஆதரவை ஆராயுங்கள்." } },
  { level: "College", diff: "Advanced", title: { en: "Field Study: Epigraphy & Archaeological Dating", ta: "கள ஆய்வு: கல்வெட்டியல் & காலக் கணிப்பு" }, body: { en: "Compare Tamil-Brahmi paleography at Keeladi with radiocarbon dating layers to understand how historians verify dates.", ta: "கீழடி தமிழ்-பிராமி எழுத்துகளையும் கரிமக் காலக் கணிப்பையும் ஒப்பிட்டு வரலாற்று ஆதாரங்களை அறிந்துகொள்ளுங்கள்." } },
];

// Prompt 40 — Heritage Preservation Checklist
const HW_PRESERVATION_ITEMS = [
  { id: "p-consent", en: "Always ask clear consent before interviewing elders, recording voices, or photographing people.", ta: "பெரியவர்களை நேர்காணல் செய்யவோ புகைப்படம் எடுக்கவோ முன் அனுமதி பெறுங்கள்." },
  { id: "p-credit", en: "Credit original artisans, communities, museums, and books accurately—respect copyright.", ta: "கலைஞர்கள், சமூகங்கள் மற்றும் நூல்களின் உரிமைகளையும் ஆதாரங்களையும் மரியாதையுடன் குறிப்பிடுங்கள்." },
  { id: "p-language", en: "Learn and share 5 regional proverbs or heritage vocabulary words to help keep mother tongues alive.", ta: "தாய்மொழியைப் பாதுகாக்க 5 பழமொழிகள் அல்லது பாரம்பரியச் சொற்களைக் கற்றுப் பகிருங்கள்." },
  { id: "p-monument", en: "Never carve names, litter, or touch delicate murals when visiting historical monuments.", ta: "நினைவுச்சின்னங்களில் பெயர் எழுதுவது, குப்பை போடுவது அல்லது ஓவியங்களைத் தொடுவதைத் தவிர்க்கவும்." },
  { id: "p-archive", en: "Digitally scan family manuscripts or old photos safely and store backups with short captions.", ta: "பழைய குடும்பப் புகைப்படங்கள் மற்றும் ஓலை ஆவணங்களைக் குறிப்புகளுடன் பாதுகாப்பாக டிஜிட்டல் பதிவு செய்யுங்கள்." },
];

// Section 4 — Trustworthy Educational References
const HW_REFERENCES = [
  { name: "UNESCO World Heritage Centre", url: "https://whc.unesco.org/", desc: { en: "World heritage sites & global conservation", ta: "உலகப் பாரம்பரியத் தலங்கள் & பாதுகாப்பு" } },
  { name: "Archaeological Survey of India (ASI)", url: "https://asi.nic.in/", desc: { en: "Indian monuments & archaeological discoveries", ta: "இந்திய நினைவுச்சின்னங்கள் & அகழாய்வுகள்" } },
  { name: "The British Museum", url: "https://www.britishmuseum.org/", desc: { en: "Collections & artefacts across civilizations", ta: "பல்வேறு நாகரிகங்களின் தொல்பொருட்கள்" } },
  { name: "IGNCA", url: "https://ignca.gov.in/", desc: { en: "Indian arts, culture & manuscript archives", ta: "இந்தியக் கலை, பண்பாடு & சுவடி ஆவணங்கள்" } },
  { name: "Tamil Virtual Academy", url: "https://www.tamilvu.org/", desc: { en: "Tamil language, literature & digital resources", ta: "தமிழ் மொழி, இலக்கியம் & டிஜிட்டல் வளங்கள்" } },
];
