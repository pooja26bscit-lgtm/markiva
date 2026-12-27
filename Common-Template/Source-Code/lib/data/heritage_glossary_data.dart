import 'package:material_ui/material_ui.dart';

import '../models/heritage_book.dart';

class GlossaryEntry {
  const GlossaryEntry({
    required this.term,
    required this.pronunciation,
    required this.partOfSpeech,
    required this.simpleMeaning,
    required this.detailedExplanation,
    required this.exampleUsage,
    required this.bookId,
    required this.bookTitle,
    required this.pageNumber,
    required this.category,
    required this.artStyle,
    required this.accentColor,
    required this.secondaryColor,
    required this.visualCaption,
    this.aliases = const [],
  });

  final String term;
  final String pronunciation;
  final String partOfSpeech;
  final String simpleMeaning;
  final String detailedExplanation;
  final String exampleUsage;
  final String bookId;
  final String bookTitle;
  final int pageNumber;
  final String category;
  final HeritageArtworkStyle artStyle;
  final Color accentColor;
  final Color secondaryColor;
  final String visualCaption;
  final List<String> aliases;

  bool matches(String rawQuery) {
    final q = rawQuery.trim().toLowerCase();
    if (q.isEmpty) return false;
    if (term.toLowerCase() == q) return true;
    return aliases.any((a) => a.toLowerCase() == q);
  }
}

const List<GlossaryEntry> heritageGlossary = [
  // Architecture — Stones That Remember
  GlossaryEntry(
    term: 'Stepwell (Vav / Baoli)',
    pronunciation: 'STEP-wel / VAHV / BOW-lee',
    partOfSpeech: 'noun',
    simpleMeaning:
        'A deep stone well reached by walking down many flights of steps through cool shaded landings.',
    detailedExplanation:
        'Built across Gujarat and Rajasthan, stepwells descend multiple storeys underground to meet changing monsoon water levels while acting as quiet community gathering halls.',
    exampleUsage:
        'The villagers walked down into the cool vav to draw water and escape the midday heat.',
    bookId: 'stones-that-remember',
    bookTitle: 'Stones That Remember',
    pageNumber: 1,
    category: 'Architecture',
    artStyle: HeritageArtworkStyle.stepwell,
    accentColor: Color(0xFF9C3D28),
    secondaryColor: Color(0xFFC48B3B),
    visualCaption: 'Tiered stone steps descend into cool subterranean water.',
    aliases: ['stepwell', 'stepwells', 'vav', 'vavs', 'baoli', 'baolis'],
  ),
  GlossaryEntry(
    term: 'Aquifer',
    pronunciation: 'AK-wi-fer',
    partOfSpeech: 'noun',
    simpleMeaning:
        'An underground layer of rock, sand, or soil that naturally holds rainwater.',
    detailedExplanation:
        'Stepwells and desert cisterns were carefully engineered to tap into seasonal aquifers so communities had drinking water even in dry summer months.',
    exampleUsage:
        'Monsoon rain refilled the underground aquifer beneath the town.',
    bookId: 'stones-that-remember',
    bookTitle: 'Stones That Remember',
    pageNumber: 1,
    category: 'Architecture',
    artStyle: HeritageArtworkStyle.stepwell,
    accentColor: Color(0xFF9C3D28),
    secondaryColor: Color(0xFFC48B3B),
    visualCaption: 'Groundwater collected inside deep stone chambers.',
    aliases: ['aquifer', 'aquifers'],
  ),
  GlossaryEntry(
    term: 'Bas-Relief',
    pronunciation: 'BAH-ri-leef',
    partOfSpeech: 'noun',
    simpleMeaning:
        'A shallow sculpture carved into a flat wall so figures stand out slightly from the stone.',
    detailedExplanation:
        'Angkor Wat artisans used low-relief carving so slanted tropical sunlight casts gentle shadows that make processions, waves, and chariots appear alive.',
    exampleUsage:
        'The outer gallery holds a kilometer of sandstone bas-relief carvings.',
    bookId: 'stones-that-remember',
    bookTitle: 'Stones That Remember',
    pageNumber: 2,
    category: 'Architecture',
    artStyle: HeritageArtworkStyle.relief,
    accentColor: Color(0xFF9C3D28),
    secondaryColor: Color(0xFFC48B3B),
    visualCaption: 'Shallow stone carving awakened by diagonal sunlight.',
    aliases: ['bas-relief', 'bas relief', 'relief', 'reliefs'],
  ),
  GlossaryEntry(
    term: 'Mortar',
    pronunciation: 'MOR-ter',
    partOfSpeech: 'noun',
    simpleMeaning:
        'A cement or lime paste used to glue bricks or stone blocks together.',
    detailedExplanation:
        'Remarkably, both Angkor Wat and Great Zimbabwe achieved lasting strength without mortar—by grinding or tapering stone blocks so tightly that gravity locks them in place.',
    exampleUsage:
        'The curved granite wall still stands tall without a single drop of mortar.',
    bookId: 'stones-that-remember',
    bookTitle: 'Stones That Remember',
    pageNumber: 4,
    category: 'Architecture',
    artStyle: HeritageArtworkStyle.stoneWall,
    accentColor: Color(0xFF9C3D28),
    secondaryColor: Color(0xFFC48B3B),
    visualCaption: 'Interlocking dry-stone courses balanced by weight alone.',
    aliases: ['mortar', 'dry-stone', 'dry stone'],
  ),
  GlossaryEntry(
    term: 'Zellige',
    pronunciation: 'zeh-LEEJ',
    partOfSpeech: 'noun',
    simpleMeaning:
        'Hand-chiseled glazed ceramic tiles fitted together into sparkling geometric star patterns.',
    detailedExplanation:
        'Master artisans in Granada and North Africa cut each tiny tile by hand and lay them face-down on precise compass-and-straightedge grids to create seamless repeating symmetry.',
    exampleUsage:
        'Sunlight shimmered across the blue and amber zellige dado walls of the Alhambra.',
    bookId: 'stones-that-remember',
    bookTitle: 'Stones That Remember',
    pageNumber: 3,
    category: 'Architecture',
    artStyle: HeritageArtworkStyle.tilework,
    accentColor: Color(0xFF9C3D28),
    secondaryColor: Color(0xFFC48B3B),
    visualCaption: 'Hand-fitted glazed stars built from compass ratios.',
    aliases: ['zellige', 'tilework', 'symmetrical tile'],
  ),
  GlossaryEntry(
    term: 'Kigumi',
    pronunciation: 'KEE-goo-mee',
    partOfSpeech: 'noun',
    simpleMeaning:
        'Traditional Japanese wooden joinery that locks beams together like a puzzle with no metal nails.',
    detailedExplanation:
        'Using mortises, wedges, and interlocking cypress pegs, kigumi lets temples flex gently during earthquakes and lets carpenters replace single worn beams without tearing down the whole hall.',
    exampleUsage:
        'The pagoda stayed standing after centuries of tremors thanks to kigumi joints.',
    bookId: 'stones-that-remember',
    bookTitle: 'Stones That Remember',
    pageNumber: 5,
    category: 'Architecture',
    artStyle: HeritageArtworkStyle.timber,
    accentColor: Color(0xFF9C3D28),
    secondaryColor: Color(0xFFC48B3B),
    visualCaption: 'Interlocking nail-free timber joinery made to flex.',
    aliases: ['kigumi', 'joinery', 'mortise', 'timber joinery'],
  ),
  GlossaryEntry(
    term: 'Facade',
    pronunciation: 'fuh-SAHD',
    partOfSpeech: 'noun',
    simpleMeaning: 'The decorated front face of a building or monument.',
    detailedExplanation:
        'In Petra, Nabataean stonecutters carved entire facades top-down straight out of solid rose sandstone cliffs instead of stacking loose blocks.',
    exampleUsage:
        'Petra’s famous cliff facade glows warm pink in the late afternoon light.',
    bookId: 'stones-that-remember',
    bookTitle: 'Stones That Remember',
    pageNumber: 6,
    category: 'Architecture',
    artStyle: HeritageArtworkStyle.cliff,
    accentColor: Color(0xFF9C3D28),
    secondaryColor: Color(0xFFC48B3B),
    visualCaption: 'Carved from the top down out of living sandstone.',
    aliases: ['facade', 'facades', 'rock-cut', 'nabataean'],
  ),

  // Textiles & Crafts — Threads of Time
  GlossaryEntry(
    term: 'Zari',
    pronunciation: 'ZAH-ree',
    partOfSpeech: 'noun',
    simpleMeaning:
        'Fine decorative thread made of silver-core wire dipped or twisted with gold.',
    detailedExplanation:
        'In Kanchipuram weaving, zari is locked into heavy mulberry silk using a three-shuttle korvai technique so the ornate border becomes stronger than the cloth body itself.',
    exampleUsage:
        'Gold zari woven along the temple border gives the saree a timeless shimmer.',
    bookId: 'threads-of-time',
    bookTitle: 'Threads of Time',
    pageNumber: 1,
    category: 'Textiles & Crafts',
    artStyle: HeritageArtworkStyle.silk,
    accentColor: Color(0xFF2F5D62),
    secondaryColor: Color(0xFFC59B4A),
    visualCaption: 'Mulberry silk interlocked with gold-plated zari.',
    aliases: ['zari', 'kanchipuram', 'korvai', 'shuttle'],
  ),
  GlossaryEntry(
    term: 'Gopuram',
    pronunciation: 'GO-poo-rum',
    partOfSpeech: 'noun',
    simpleMeaning:
        'A towering, stepped entrance gateway commonly found in South Indian temples.',
    detailedExplanation:
        'Weavers in Kanchipuram borrow its dramatic stepped triangle outline as a repeating motif along the edges of heirloom silk sarees.',
    exampleUsage:
        'The saree carried a bold crimson gopuram motif along its border.',
    bookId: 'threads-of-time',
    bookTitle: 'Threads of Time',
    pageNumber: 1,
    category: 'Textiles & Crafts',
    artStyle: HeritageArtworkStyle.silk,
    accentColor: Color(0xFF2F5D62),
    secondaryColor: Color(0xFFC59B4A),
    visualCaption: 'Stepped temple-tower geometry adapted into silk borders.',
    aliases: ['gopuram', 'yali'],
  ),
  GlossaryEntry(
    term: 'Kente',
    pronunciation: 'KEN-tay',
    partOfSpeech: 'noun',
    simpleMeaning:
        'Vibrant Ghanaian cloth made by sewing together narrow hand-woven geometric strips.',
    detailedExplanation:
        'Every color and pattern in Kente carries a proverb or emotion—gold for royalty, green for renewal, blue for harmony—so wearing a motif communicates meaning without speech.',
    exampleUsage:
        'He selected a gold-and-green Kente cloth to celebrate a fresh beginning.',
    bookId: 'threads-of-time',
    bookTitle: 'Threads of Time',
    pageNumber: 2,
    category: 'Textiles & Crafts',
    artStyle: HeritageArtworkStyle.kente,
    accentColor: Color(0xFF2F5D62),
    secondaryColor: Color(0xFFC59B4A),
    visualCaption: 'Narrow proverb-encoded strips stitched side by side.',
    aliases: ['kente', 'ashanti', 'akan'],
  ),
  GlossaryEntry(
    term: 'Cochineal',
    pronunciation: 'KOH-chih-neel',
    partOfSpeech: 'noun',
    simpleMeaning:
        'A rich natural crimson dye derived from tiny insects living on prickly-pear cactus.',
    detailedExplanation:
        'Andean weavers pair cochineal reds with lichen golds and indigo blues to tint alpaca wool for backstrap-woven patterns.',
    exampleUsage:
        'The mountain sash owes its deep scarlet stripe to cochineal dye.',
    bookId: 'threads-of-time',
    bookTitle: 'Threads of Time',
    pageNumber: 3,
    category: 'Textiles & Crafts',
    artStyle: HeritageArtworkStyle.andean,
    accentColor: Color(0xFF2F5D62),
    secondaryColor: Color(0xFFC59B4A),
    visualCaption: 'Backstrap loom dyed in cochineal red and highland wool.',
    aliases: ['cochineal', 'backstrap', 'backstrap loom', 'alpaca'],
  ),
  GlossaryEntry(
    term: 'Shibori',
    pronunciation: 'shih-BO-ree',
    partOfSpeech: 'noun',
    simpleMeaning:
        'A Japanese resist-dyeing method where cloth is folded, tied, or clamped before dipping in indigo.',
    detailedExplanation:
        'Parts squeezed tightly block the fermented aizome indigo dye, revealing glowing white starbursts, ripples, and rings once the bindings are snipped open.',
    exampleUsage:
        'Unfolding the shibori scarf revealed delicate white raindrops across deep navy.',
    bookId: 'threads-of-time',
    bookTitle: 'Threads of Time',
    pageNumber: 4,
    category: 'Textiles & Crafts',
    artStyle: HeritageArtworkStyle.indigo,
    accentColor: Color(0xFF2F5D62),
    secondaryColor: Color(0xFFC59B4A),
    visualCaption: 'Tied and folded cotton lifted from a living indigo vat.',
    aliases: ['shibori', 'aizome', 'indigo'],
  ),
  GlossaryEntry(
    term: 'Chahar Bagh',
    pronunciation: 'chah-HAR bahg',
    partOfSpeech: 'noun',
    simpleMeaning:
        'A classic Persian four-part courtyard garden divided by intersecting water channels.',
    detailedExplanation:
        'Persian carpet weavers translate this peaceful garden layout onto wool and silk—placing a central pool medallion framed by four symmetrical floral beds.',
    exampleUsage:
        'The woven carpet mirrored a chahar bagh complete with vines and blossom pools.',
    bookId: 'threads-of-time',
    bookTitle: 'Threads of Time',
    pageNumber: 5,
    category: 'Textiles & Crafts',
    artStyle: HeritageArtworkStyle.carpet,
    accentColor: Color(0xFF2F5D62),
    secondaryColor: Color(0xFFC59B4A),
    visualCaption: 'Four-part garden symmetry knotted as a woven medallion.',
    aliases: ['chahar bagh', 'persian carpet', 'medallion'],
  ),

  // Music & Arts — Echoes of the Courtyard
  GlossaryEntry(
    term: 'Raga',
    pronunciation: 'RAH-gah',
    partOfSpeech: 'noun',
    simpleMeaning:
        'A traditional Indian melodic framework designed to evoke a specific mood, season, or time of day.',
    detailedExplanation:
        'Unlike a plain musical scale, a raga guides how notes rise, fall, and shimmer through expressive curves so musicians can improvise freely while keeping a unified feeling.',
    exampleUsage:
        'The evening concert opened with a calm raga suited for twilight.',
    bookId: 'echoes-of-the-courtyard',
    bookTitle: 'Echoes of the Courtyard',
    pageNumber: 1,
    category: 'Music & Arts',
    artStyle: HeritageArtworkStyle.raga,
    accentColor: Color(0xFF5D3A6A),
    secondaryColor: Color(0xFFD19A45),
    visualCaption: 'Melodic phrases curving gracefully around a tonic drone.',
    aliases: ['raga', 'ragas', 'carnatic'],
  ),
  GlossaryEntry(
    term: 'Gamaka',
    pronunciation: 'GAH-mah-kah',
    partOfSpeech: 'noun',
    simpleMeaning:
        'A subtle bend, slide, or gentle oscillation applied to a note in Indian classical music.',
    detailedExplanation:
        'Gamakas give a raga its emotional warmth and breathing life—turning individual pitches into fluid connected gestures.',
    exampleUsage:
        'Her vocal gamaka made the simple note sound almost like a sigh.',
    bookId: 'echoes-of-the-courtyard',
    bookTitle: 'Echoes of the Courtyard',
    pageNumber: 1,
    category: 'Music & Arts',
    artStyle: HeritageArtworkStyle.raga,
    accentColor: Color(0xFF5D3A6A),
    secondaryColor: Color(0xFFD19A45),
    visualCaption: 'Expressive pitch curves shaping a raga’s emotional mood.',
    aliases: ['gamaka', 'gamakas'],
  ),
  GlossaryEntry(
    term: 'Tala',
    pronunciation: 'TAH-lah',
    partOfSpeech: 'noun',
    simpleMeaning:
        'A repeating rhythmic beat cycle kept with hand claps, waves, and percussion.',
    detailedExplanation:
        'While the soloist improvises melodies inside a raga, the mridangam drummer weaves intricate patterns that land squarely back on the first beat of the tala.',
    exampleUsage:
        'Listeners nodded together as the melody returned right to beat one of the tala.',
    bookId: 'echoes-of-the-courtyard',
    bookTitle: 'Echoes of the Courtyard',
    pageNumber: 1,
    category: 'Music & Arts',
    artStyle: HeritageArtworkStyle.raga,
    accentColor: Color(0xFF5D3A6A),
    secondaryColor: Color(0xFFD19A45),
    visualCaption: 'Circular beat cycles resolving onto the opening clap.',
    aliases: ['tala', 'talas', 'mridangam'],
  ),
  GlossaryEntry(
    term: 'Griot (Jeli)',
    pronunciation: 'GREE-oh / JEH-lee',
    partOfSpeech: 'noun',
    simpleMeaning:
        'A West African historian, poet, and musician who preserves community memory through song.',
    detailedExplanation:
        'Often accompanying stories on the 21-string kora harp-lute, griots recite genealogies, treaties, and ancestral wisdom to guide present-day leaders and families.',
    exampleUsage:
        'Under the baobab tree, the griot sang centuries of family history.',
    bookId: 'echoes-of-the-courtyard',
    bookTitle: 'Echoes of the Courtyard',
    pageNumber: 2,
    category: 'Music & Arts',
    artStyle: HeritageArtworkStyle.kora,
    accentColor: Color(0xFF5D3A6A),
    secondaryColor: Color(0xFFD19A45),
    visualCaption: 'Oral history sung with 21-string kora harp-lute ripples.',
    aliases: ['griot', 'griots', 'jeli', 'kora'],
  ),
  GlossaryEntry(
    term: 'Gamelan & Ombak',
    pronunciation: 'GAH-muh-lahn / OHM-bahk',
    partOfSpeech: 'noun',
    simpleMeaning:
        'A Javanese bronze percussion orchestra whose slightly paired tuning creates a gentle shimmering wave called ombak.',
    detailedExplanation:
        'Every instrument in a gamelan is forged as one unified voice rather than matched to a global pitch. Interlocking parts cycle together inside deep gong resonances.',
    exampleUsage:
        'The warm ombak shimmer of the gamelan drifted through the night shadow play.',
    bookId: 'echoes-of-the-courtyard',
    bookTitle: 'Echoes of the Courtyard',
    pageNumber: 3,
    category: 'Music & Arts',
    artStyle: HeritageArtworkStyle.gamelan,
    accentColor: Color(0xFF5D3A6A),
    secondaryColor: Color(0xFFD19A45),
    visualCaption: 'Paired bronze gongs producing soft acoustic waves.',
    aliases: ['gamelan', 'ombak', 'bronze tuning'],
  ),
  GlossaryEntry(
    term: 'Compás & Duende',
    pronunciation: 'kohm-PAHS / DWEN-day',
    partOfSpeech: 'noun',
    simpleMeaning:
        'Compás is flamenco’s repeating 12-beat rhythmic cycle; duende is its spark of raw emotional honesty.',
    detailedExplanation:
        'Handclaps (palmas) lock dancers and guitarists tightly into the compás while moments of hushed stillness unleash duende across the courtyard.',
    exampleUsage:
        'A single quiet pause before the heel strike filled the patio with duende.',
    bookId: 'echoes-of-the-courtyard',
    bookTitle: 'Echoes of the Courtyard',
    pageNumber: 4,
    category: 'Music & Arts',
    artStyle: HeritageArtworkStyle.flamenco,
    accentColor: Color(0xFF5D3A6A),
    secondaryColor: Color(0xFFD19A45),
    visualCaption: 'Interlocking 12-beat palmas rhythm driving flamenco poise.',
    aliases: ['compas', 'compás', 'duende', 'palmas', 'flamenco'],
  ),
  GlossaryEntry(
    term: 'Noh Mask (Hinoki)',
    pronunciation: 'NOH / hih-NOH-kee',
    partOfSpeech: 'noun',
    simpleMeaning:
        'A carved Japanese cypress stage mask whose mood changes subtly with a slight tilt of the head.',
    detailedExplanation:
        'Tilting a Noh mask upward catches light for quiet joy; lowering it slightly casts shadows across the eyes for deep sorrow—inviting the audience’s imagination to complete the scene.',
    exampleUsage:
        'With a tiny downward tilt of her hinoki mask, the actor turned smiles into grief.',
    bookId: 'echoes-of-the-courtyard',
    bookTitle: 'Echoes of the Courtyard',
    pageNumber: 5,
    category: 'Music & Arts',
    artStyle: HeritageArtworkStyle.noh,
    accentColor: Color(0xFF5D3A6A),
    secondaryColor: Color(0xFFD19A45),
    visualCaption: 'Light and shadow shifting emotion across carved cypress.',
    aliases: ['noh', 'noh mask', 'hinoki'],
  ),

  // Folklore — Voices by the Hearth
  GlossaryEntry(
    term: 'Frame Story (Panchatantra)',
    pronunciation: 'pahn-chah-TAHN-trah',
    partOfSpeech: 'noun',
    simpleMeaning:
        'A story placed inside another story—used in the Panchatantra so witty animal fables share practical wisdom.',
    detailedExplanation:
        'Composed in ancient India, these nested fables traveled along Silk Road caravans into Persian, Arabic, and European collections.',
    exampleUsage:
        'One Panchatantra frame story opens inside another until three lessons connect.',
    bookId: 'voices-by-the-hearth',
    bookTitle: 'Voices by the Hearth',
    pageNumber: 1,
    category: 'Folklore',
    artStyle: HeritageArtworkStyle.fables,
    accentColor: Color(0xFF3E5C3A),
    secondaryColor: Color(0xFFC29248),
    visualCaption: 'Nested animal fables linking humor with practical ethics.',
    aliases: ['panchatantra', 'frame story', 'frame stories', 'fable'],
  ),
  GlossaryEntry(
    term: 'Seanchai',
    pronunciation: 'SHAN-uh-khee',
    partOfSpeech: 'noun',
    simpleMeaning:
        'A traditional Irish or Scottish Gaelic storyteller who kept myths, songs, and local history alive.',
    detailedExplanation:
        'Around peat hearths in winter, seanchaithe used rhythmic speech and local landmarks as memory anchors—turning every hill and bridge into a chapter of shared lore.',
    exampleUsage:
        'The village seanchai linked the stone bridge to a tale from three hundred years ago.',
    bookId: 'voices-by-the-hearth',
    bookTitle: 'Voices by the Hearth',
    pageNumber: 2,
    category: 'Folklore',
    artStyle: HeritageArtworkStyle.celtic,
    accentColor: Color(0xFF3E5C3A),
    secondaryColor: Color(0xFFC29248),
    visualCaption: 'Fireside storytelling woven into landscape place names.',
    aliases: ['seanchai', 'seanchaithe', 'gaelic', 'place lore'],
  ),
  GlossaryEntry(
    term: 'Wayfinding',
    pronunciation: 'WAY-fine-ding',
    partOfSpeech: 'noun',
    simpleMeaning:
        'Navigating open oceans without compasses or charts by reading stars, waves, winds, and birds.',
    detailedExplanation:
        'Polynesian navigators memorized star houses and swell directions inside rhythmic chants—preserving an entire living map of the Pacific in song.',
    exampleUsage:
        'Apprentices sang wayfinding star chants to rehearse the voyage before sailing.',
    bookId: 'voices-by-the-hearth',
    bookTitle: 'Voices by the Hearth',
    pageNumber: 3,
    category: 'Folklore',
    artStyle: HeritageArtworkStyle.stars,
    accentColor: Color(0xFF3E5C3A),
    secondaryColor: Color(0xFFC29248),
    visualCaption: 'Celestial compass of rising and setting star houses.',
    aliases: ['wayfinding', 'star chant', 'star chants', 'polynesian'],
  ),
  GlossaryEntry(
    term: 'Caravanserai',
    pronunciation: 'kar-uh-VAN-suh-ry',
    partOfSpeech: 'noun',
    simpleMeaning:
        'A fortified roadside courtyard inn where Silk Road traders rested safely overnight.',
    detailedExplanation:
        'Spaced one day’s camel journey apart, caravanserais became lively hubs where riddles, recipes, science, and stories crossed languages beside warm tea.',
    exampleUsage:
        'Merchants from three cities traded silk and stories inside the stone caravanserai.',
    bookId: 'voices-by-the-hearth',
    bookTitle: 'Voices by the Hearth',
    pageNumber: 5,
    category: 'Folklore',
    artStyle: HeritageArtworkStyle.caravan,
    accentColor: Color(0xFF3E5C3A),
    secondaryColor: Color(0xFFC29248),
    visualCaption: 'Arched courtyard inn welcoming Silk Road travelers.',
    aliases: ['caravanserai', 'caravanserais', 'silk road', 'samovar'],
  ),

  // Culinary — The Spice & Grain Ledger
  GlossaryEntry(
    term: 'Monsoon Trade Winds',
    pronunciation: 'mahn-SOON',
    partOfSpeech: 'noun',
    simpleMeaning:
        'Seasonal winds across the Indian Ocean that reverse direction twice a year, powering ancient sailing routes.',
    detailedExplanation:
        'Navigators sailed to Kerala’s Malabar coast on one wind to load black pepper and sailed home months later when the monsoon reversed.',
    exampleUsage:
        'Ancient dhows waited patiently for the monsoon shift to carry pepper westward.',
    bookId: 'spice-and-grain-ledger',
    bookTitle: 'The Spice & Grain Ledger',
    pageNumber: 1,
    category: 'Culinary',
    artStyle: HeritageArtworkStyle.pepper,
    accentColor: Color(0xFF8C4A27),
    secondaryColor: Color(0xFFB59E42),
    visualCaption: 'Seasonal wind loops linking Malabar pepper ports globally.',
    aliases: ['monsoon', 'malabar', 'pepper', 'dhow', 'dhows'],
  ),
  GlossaryEntry(
    term: 'Umami & Fermentation',
    pronunciation: 'oo-MAH-mee',
    partOfSpeech: 'noun',
    simpleMeaning:
        'Fermentation uses helpful microbes to preserve food and unlock umami—a deep, savory, comforting taste.',
    detailedExplanation:
        'Stored in breathable earthenware jars, kimchi, miso, and soy pastes stay nutritious across cold winters and often descend from family starter cultures.',
    exampleUsage:
        'Months in a cool clay jar turned simple soybeans into rich umami paste.',
    bookId: 'spice-and-grain-ledger',
    bookTitle: 'The Spice & Grain Ledger',
    pageNumber: 2,
    category: 'Culinary',
    artStyle: HeritageArtworkStyle.fermentation,
    accentColor: Color(0xFF8C4A27),
    secondaryColor: Color(0xFFB59E42),
    visualCaption: 'Breathable clay jars slowly deepening savory flavor.',
    aliases: ['umami', 'fermentation', 'fermented', 'kimchi', 'miso'],
  ),
  GlossaryEntry(
    term: 'Nixtamalization',
    pronunciation: 'niks-tah-mah-li-ZAY-shun',
    partOfSpeech: 'noun',
    simpleMeaning:
        'Soaking and simmering dried corn in wood ash or lime water so it softens, tastes richer, and unlocks key nutrients.',
    detailedExplanation:
        'This ancient Mesoamerican kitchen science frees vitamin B3 (niacin) and boosts calcium naturally, creating fragrant masa dough for tortillas and tamales.',
    exampleUsage:
        'Nixtamalization turns hard dried maize kernels into soft, nourishing masa.',
    bookId: 'spice-and-grain-ledger',
    bookTitle: 'The Spice & Grain Ledger',
    pageNumber: 3,
    category: 'Culinary',
    artStyle: HeritageArtworkStyle.nixtamal,
    accentColor: Color(0xFF8C4A27),
    secondaryColor: Color(0xFFB59E42),
    visualCaption: 'Alkaline simmering frees niacin and transforms maize into masa.',
    aliases: ['nixtamalization', 'masa', 'metate', 'comal', 'maize'],
  ),
  GlossaryEntry(
    term: 'Mezze',
    pronunciation: 'MEH-zay',
    partOfSpeech: 'noun',
    simpleMeaning:
        'A generous spread of small shared plates placed in the center of the table for unhurried eating.',
    detailedExplanation:
        'Across the Levant, silky hummus, herbs, roasted eggplant, and warm flatbread invite conversation and hospitality instead of rushing separate courses.',
    exampleUsage:
        'Friends tore warm flatbread to dip into bowls of mezze together.',
    bookId: 'spice-and-grain-ledger',
    bookTitle: 'The Spice & Grain Ledger',
    pageNumber: 4,
    category: 'Culinary',
    artStyle: HeritageArtworkStyle.mezze,
    accentColor: Color(0xFF8C4A27),
    secondaryColor: Color(0xFFB59E42),
    visualCaption: 'Shared small bowls gathered around warm hospitality.',
    aliases: ['mezze', 'tahini', 'levant', 'hummus'],
  ),
  GlossaryEntry(
    term: 'Injera, Teff & Gursha',
    pronunciation: 'in-JEH-rah / TEF / GOOR-shah',
    partOfSpeech: 'noun',
    simpleMeaning:
        'Injera is tangy Ethiopian flatbread made from tiny teff grain; gursha is feeding a folded bite to someone you love.',
    detailedExplanation:
        'Serving stews atop a shared spongy injera platter turns every meal into a warm circle of community, capped by the affectionate custom of gursha.',
    exampleUsage:
        'She folded lentil stew inside injera and offered him a warm gursha.',
    bookId: 'spice-and-grain-ledger',
    bookTitle: 'The Spice & Grain Ledger',
    pageNumber: 5,
    category: 'Culinary',
    artStyle: HeritageArtworkStyle.injera,
    accentColor: Color(0xFF8C4A27),
    secondaryColor: Color(0xFFB59E42),
    visualCaption: 'Shared sourdough teff platter honoring community bonds.',
    aliases: ['injera', 'teff', 'gursha', 'berbere'],
  ),
];
