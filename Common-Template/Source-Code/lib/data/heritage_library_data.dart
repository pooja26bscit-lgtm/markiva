import 'package:material_ui/material_ui.dart';

import '../models/heritage_book.dart';
import 'heritage_book_manuscripts.dart';

const List<String> heritageCategories = [
  'All',
  'Architecture',
  'Textiles & Crafts',
  'Music & Arts',
  'Folklore',
  'Culinary',
];

const List<HeritageBook> _baseHeritageLibraryBooks = [
  HeritageBook(
    id: 'stones-that-remember',
    title: 'Stones That Remember',
    subtitle: 'Civic sanctuaries, sacred geometry, and living masonry',
    author: 'A. Raghavan & M. Deshmukh',
    category: 'Architecture',
    region: 'India, Cambodia, Spain & Jordan',
    era: '300 BCE – 1600 CE',
    description:
        'A guided walk through historic stoneworks engineered to gather rain, frame starlight, hold earthquakes at bay, and welcome entire communities into shared shade.',
    accentColor: Color(0xFF9C3D28),
    secondaryColor: Color(0xFFC48B3B),
    motif: CoverMotif.arch,
    pages: [
      BookPageContent(
        pageNumber: 1,
        chapterTitle: 'Stepwells of Gujarat',
        sectionSubtitle: 'Subterranean palaces built for water and rest',
        eraLabel: '11th Century CE',
        regionLabel: 'Western India',
        paragraphs: [
          'Long before mechanical pumps existed, desert towns across Gujarat and Rajasthan carved inverted temples into the earth. Known as vavs or baolis, these multi-storey stepwells descended through pillared galleries to reach shifting monsoon aquifers.',
          'Each descending tier cooled the air by several degrees, turning practical water collection into a calm civic gathering place. Travelers, artisans, and families rested beside intricately sculpted niches depicting geometric lotuses, celestial musicians, and everyday village life.',
          'Even when water levels fell during dry summers, the rhythmic geometry of steps allowed everyone easy access while protecting the precious spring from harsh desert evaporation.',
        ],
        keyTopics: ['Stepwells', 'Water Architecture', 'Climate Design'],
        highlightExcerpt:
            'Each descending tier cooled the air by several degrees, turning practical water collection into a calm civic gathering place.',
        isFeaturedTopicPage: true,
      ),
      BookPageContent(
        pageNumber: 2,
        chapterTitle: 'Angkor Sandstone Reliefs',
        sectionSubtitle: 'Carving memory across a kilometer of stone',
        eraLabel: '12th Century CE',
        regionLabel: 'Siem Reap, Cambodia',
        paragraphs: [
          'Around the outer galleries of Angkor Wat, sandstone walls unfold like an immense illustrated scroll. Artisans worked in shallow bas-relief so oblique tropical sunlight would awaken subtle shadows across chariots, ocean waves, and ceremonial processions.',
          'The builders interlocked enormous blocks without mortar, grinding adjacent surfaces against one another until joints became nearly invisible. Behind the monumental towers lies a vast hydraulic network of reservoirs and canals that sustained rice harvests year-round.',
          'Reading these panels slowly reveals not only royal myths, but also fishermen, market cooks, chess players, and boat builders preserving daily Khmer life in stone.',
        ],
        keyTopics: ['Bas-Relief', 'Sandstone Masonry', 'Hydraulic Cities'],
        highlightExcerpt:
            'Artisans worked in shallow bas-relief so oblique tropical sunlight would awaken subtle shadows across ceremonial processions.',
      ),
      BookPageContent(
        pageNumber: 3,
        chapterTitle: 'Alhambra Geometric Tilework',
        sectionSubtitle: 'Infinity expressed through symmetry and glaze',
        eraLabel: '14th Century CE',
        regionLabel: 'Granada, Spain',
        paragraphs: [
          'Within the Nasrid palaces of Granada, glazed zellige ceramics cover dado walls in dazzling stars, polygons, and woven ribbons. Each tiny ceramic piece was hand-chiseled to fit precisely beside its neighbors without leaving awkward gaps.',
          'By combining simple compass-and-straightedge ratios, master craftsmen achieved every major planar symmetry pattern centuries before modern crystallography named them. The eye naturally drifts from single stars outward toward unending constellations.',
          'Paired with courtyards cooled by narrow marble water channels, the patterned tiles transform glare into shimmering stillness throughout hot Andalusian afternoons.',
        ],
        keyTopics: ['Zellige Tilework', 'Sacred Geometry', 'Islamic Art'],
        highlightExcerpt:
            'By combining simple compass-and-straightedge ratios, master craftsmen achieved every major planar symmetry pattern centuries before modern crystallography.',
        isFeaturedTopicPage: true,
      ),
      BookPageContent(
        pageNumber: 4,
        chapterTitle: 'Great Zimbabwe Stone Walls',
        sectionSubtitle: 'Curved granite strength without a drop of mortar',
        eraLabel: '11th–15th Century CE',
        regionLabel: 'Southern Zimbabwe',
        paragraphs: [
          'Rising above grassy plateaus, the Great Enclosure of Great Zimbabwe showcases sweeping curved granite walls reaching nearly eleven meters high. Masons heated granite outcrops and cooled them rapidly to cleave clean rectangular blocks.',
          'The courses taper gently inward as they rise, distributing weight naturally across wide foundations. Decorative chevron bands along the upper wall catch the dawn sun and mark ceremonial boundaries.',
          'Archaeological finds of celadon bowls, glass beads, and iron gongs attest to a vibrant trade hub linking inland goldfields with the Indian Ocean coast.',
        ],
        keyTopics: ['Dry-Stone Masonry', 'African Architecture', 'Trade Hubs'],
        highlightExcerpt:
            'The courses taper gently inward as they rise, distributing weight naturally across wide foundations without a drop of mortar.',
      ),
      BookPageContent(
        pageNumber: 5,
        chapterTitle: 'Kyoto Timber Joinery',
        sectionSubtitle: 'Flexible joints shaped to endure centuries of tremor',
        eraLabel: '8th–17th Century CE',
        regionLabel: 'Kyoto, Japan',
        paragraphs: [
          'Master carpenters in historic Japan practiced kigumi, assembling temple halls and teahouses using interlocking mortises, wedges, and wooden keys rather than iron nails. Cypress beams fit together like three-dimensional puzzles.',
          'Unlike brittle rigid fastenings, timber joints flex slightly during earthquakes and can be disassembled piece by piece whenever weathering calls for careful restoration.',
          'Generational stewardship means a centuries-old pagoda can remain standing with original proportions while exchanging only a single decayed beam at a time.',
        ],
        keyTopics: ['Kigumi Joinery', 'Earthquake Design', 'Timber Craft'],
        highlightExcerpt:
            'Timber joints flex slightly during earthquakes and can be disassembled piece by piece whenever restoration is needed.',
        isFeaturedTopicPage: true,
      ),
      BookPageContent(
        pageNumber: 6,
        chapterTitle: 'Petra Rock-Cut Facades',
        sectionSubtitle: 'Sculpting architecture straight out of rose cliffs',
        eraLabel: '1st Century BCE',
        regionLabel: 'Southern Jordan',
        paragraphs: [
          'Carved top-down from towering sandstone cliffs, the Nabataean facades of Petra never rose block by block. Stonecutters chiseled cornices first, lowering scaffolding gradually as columns and recessed doorways emerged from living rock.',
          'Behind the dramatic canyon entry lay an ingenious desert water system: plastered cisterns, ceramic pipes, and flash-flood dams that turned arid valleys into flourishing gardens.',
          'Even the banded pigments of the sandstone shift from pale gold at morning to deep rose at dusk, giving the carved stone a quiet living rhythm.',
        ],
        keyTopics: ['Rock-Cut Stone', 'Nabataean Water', 'Desert Cities'],
        highlightExcerpt:
            'Stonecutters chiseled cornices first, lowering scaffolding gradually as columns and recessed doorways emerged from living rock.',
      ),
    ],
  ),
  HeritageBook(
    id: 'threads-of-time',
    title: 'Threads of Time',
    subtitle: 'Looms, natural dyes, and stories woven into cloth',
    author: 'L. Subramanian & E. Osei',
    category: 'Textiles & Crafts',
    region: 'India, Ghana, Peru, Japan & Iran',
    era: '500 BCE – Present',
    description:
        'Every warp and weft remembers a climate, a plant dye, and a community vocabulary. Explore five living textile traditions shaped by patient hands.',
    accentColor: Color(0xFF2F5D62),
    secondaryColor: Color(0xFFC59B4A),
    motif: CoverMotif.loom,
    pages: [
      BookPageContent(
        pageNumber: 1,
        chapterTitle: 'Kanchipuram Silk & Zari',
        sectionSubtitle: 'Three-shuttle weaving that binds border to body',
        eraLabel: 'Traditional – Present',
        regionLabel: 'Tamil Nadu, India',
        paragraphs: [
          'In the loom lanes of Kanchipuram, weavers create heirloom silk sarees by interlocking heavy mulberry yarn with silver-core gold-plated zari thread. Rather than stitching a decorative border afterward, two artisans operate three shuttles together to fuse border and body seamlessly.',
          'Motifs echo surrounding temple carvings: peacocks, yali guardians, jasmine buds, and stepped gopuram borders rendered strictly on gridded punch cards or practiced memory.',
          'The result is a textile renowned for both drape and permanence, often carried carefully across three or four generations of family celebrations.',
        ],
        keyTopics: ['Kanchipuram Silk', 'Zari Weaving', 'Heirloom Looms'],
        highlightExcerpt:
            'Two artisans operate three shuttles together to fuse border and body seamlessly so the joint is stronger than the silk itself.',
        isFeaturedTopicPage: true,
      ),
      BookPageContent(
        pageNumber: 2,
        chapterTitle: 'Kente Cloth Symbolism',
        sectionSubtitle: 'Strip-woven proverbs dressed in royal colour',
        eraLabel: '17th Century – Present',
        regionLabel: 'Ashanti Region, Ghana',
        paragraphs: [
          'Originally woven in narrow horizontal strips and sewn edge to edge, Kente cloth speaks a layered language of both pattern and color. Gold recalls royalty and warmth; green evokes harvest and renewal; deep blue signals harmony and love.',
          'Each named geometric motif compresses an Akan proverb about resilience, wisdom, or unity. Choosing a specific Kente design for a gathering lets the wearer honor an occasion without uttering a word.',
          'Modern weavers continue balancing ancestral strip proportions with inventive color pairings that keep the tradition vital across younger generations.',
        ],
        keyTopics: ['Kente Cloth', 'Proverb Patterns', 'Natural Pigments'],
        highlightExcerpt:
            'Each named geometric motif compresses an Akan proverb about resilience, wisdom, or unity.',
        isFeaturedTopicPage: true,
      ),
      BookPageContent(
        pageNumber: 3,
        chapterTitle: 'Andean Backstrap Weaving',
        sectionSubtitle: 'Portable looms tied between tree and weaver',
        eraLabel: 'Ancient – Present',
        regionLabel: 'Peruvian Highlands',
        paragraphs: [
          'Across high Andean valleys, weavers anchor one end of a loom to a wooden post and loop the other behind their waist. Simply leaning forward or back adjusts tension instantly, making the weaver’s own posture part of the instrument.',
          'Alpaca and highland wool are tinted with cochineal reds, wild lichen golds, and indigo blues before emerging into dense geometric bands representing mountains, terraced fields, and winding rivers.',
          'Communities treat these woven calendars as living maps encoding local ecology, clan lineage, and seasonal rituals.',
        ],
        keyTopics: ['Backstrap Loom', 'Cochineal Dye', 'Andean Symbols'],
        highlightExcerpt:
            'Simply leaning forward or back adjusts tension instantly, making the weaver’s own posture part of the instrument.',
      ),
      BookPageContent(
        pageNumber: 4,
        chapterTitle: 'Japanese Indigo & Shibori',
        sectionSubtitle: 'Living fermentation vats and bound resistance',
        eraLabel: 'Edo Period – Present',
        regionLabel: 'Tokushima & Arimatsu, Japan',
        paragraphs: [
          'Traditional Japanese aizome relies on fermented indigo leaves tended daily like a sourdough starter. Dipping cotton repeatedly into the living vat yields luminous shades ranging from dawn sky pale to deep midnight navy.',
          'Before dyeing, artisans fold, stitch, bind, or clamp sections of cloth in shibori techniques that block pigment selectively. When the bindings are finally snipped open, unexpected halos of white ripple across indigo fields.',
          'Repeated washing only softens the fabric while deepening the contrast of each hand-tied crest and raindrop.',
        ],
        keyTopics: ['Shibori', 'Indigo Dye', 'Fermented Vats'],
        highlightExcerpt:
            'When the bindings are finally snipped open, unexpected halos of white ripple across living indigo fields.',
      ),
      BookPageContent(
        pageNumber: 5,
        chapterTitle: 'Persian Carpet Medallions',
        sectionSubtitle: 'Woven walled gardens underfoot',
        eraLabel: '15th–19th Century CE',
        regionLabel: 'Isfahan & Tabriz, Iran',
        paragraphs: [
          'Classic Persian carpets often mirror the chahar bagh courtyard garden: a central pool medallion surrounded by four symmetrical beds bursting with vines, pomegranates, and nightingales.',
          'Knotters tie hundreds of thousands of asymmetrical knots per square meter, following sung or written pattern notations so complex florals emerge cleanly without jagged corners.',
          'Placed inside quiet rooms, a woven garden carries the calm order of shade trees and flowing water straight through winter months.',
        ],
        keyTopics: ['Chahar Bagh', 'Carpet Knots', 'Garden Motifs'],
        highlightExcerpt:
            'Classic Persian carpets mirror the courtyard garden: a central pool medallion framed by symmetrical vines and blooms.',
        isFeaturedTopicPage: true,
      ),
    ],
  ),
  HeritageBook(
    id: 'echoes-of-the-courtyard',
    title: 'Echoes of the Courtyard',
    subtitle: 'Ragas, oral drums, bronze orchestras, and masked stages',
    author: 'K. Menon & S. Pratama',
    category: 'Music & Arts',
    region: 'India, West Africa, Indonesia, Spain & Japan',
    era: '5th Century – Present',
    description:
        'Step into open-air courtyards and village squares where musical time bends to dusk, harvest cycles, and living memory.',
    accentColor: Color(0xFF5D3A6A),
    secondaryColor: Color(0xFFD19A45),
    motif: CoverMotif.wave,
    pages: [
      BookPageContent(
        pageNumber: 1,
        chapterTitle: 'Carnatic Ragas & Mood',
        sectionSubtitle: 'Melodic frameworks tuned to seasons and feeling',
        eraLabel: 'Classical – Present',
        regionLabel: 'South India',
        paragraphs: [
          'A raga is far more than a fixed scale. It is a living melodic grammar with preferred ascents, subtle oscillations called gamakas, and signature phrases that awaken a specific mood—devotion at dawn, longing at dusk, or quiet celebration at night.',
          'Vocalists and violinists improvise freely within these guardrails while the mridangam weaves intricate mathematical rhythms called talas that snap back cleanly onto the opening beat.',
          'Seasoned listeners often mark the exact breath where improvisation resolves back to the rhythmic home, answering with a subtle nod across the courtyard.',
        ],
        keyTopics: ['Carnatic Ragas', 'Gamakas', 'Tala Rhythm'],
        highlightExcerpt:
            'A raga is far more than a fixed scale: it is a melodic grammar with subtle oscillations that awaken a specific time and mood.',
        isFeaturedTopicPage: true,
      ),
      BookPageContent(
        pageNumber: 2,
        chapterTitle: 'West African Griots',
        sectionSubtitle: 'Living libraries carried on the strings of the kora',
        eraLabel: '13th Century – Present',
        regionLabel: 'Mali, Senegal & Gambia',
        paragraphs: [
          'Across West Africa, hereditary historians known as griots or jeli preserve genealogies, peace treaties, and founding epics through song. Accompanied by the twenty-one-string kora harp-lute, a single performance can span centuries of village memory.',
          'Far from reciting dusty chronologies, griots weave advice for present leaders into ancestral stories, reminding communities of generosity, reconciliation, and shared obligation.',
          'Their rippled arpeggios turn evening gatherings under baobab trees into vibrant classrooms where history breathes.',
        ],
        keyTopics: ['Griot Tradition', 'Kora Music', 'Oral History'],
        highlightExcerpt:
            'Griots preserve genealogies, treaties, and epics through song, turning evening gatherings into living classrooms.',
        isFeaturedTopicPage: true,
      ),
      BookPageContent(
        pageNumber: 3,
        chapterTitle: 'Javanese Gamelan Bronze',
        sectionSubtitle: 'Shimmering ensembles tuned to one another',
        eraLabel: '9th Century – Present',
        regionLabel: 'Central Java, Indonesia',
        paragraphs: [
          'A traditional gamelan ensemble of bronze gongs, metallophones, and drums is forged together as one unified voice rather than standardized to a universal concert pitch. Subtle tuning differences create gentle acoustic waves known as ombak.',
          'No single player takes a solo spotlight; interlocking patterns cycle continuously inside larger gong punctuations, echoing how village neighbors depend on coordinated effort.',
          'Played late into the night alongside shadow puppets, gamelan wraps audiences in warm metallic resonance.',
        ],
        keyTopics: ['Gamelan', 'Bronze Tuning', 'Shadow Theatre'],
        highlightExcerpt:
            'A gamelan ensemble is forged together as one unified voice, creating shimmering acoustic waves called ombak.',
      ),
      BookPageContent(
        pageNumber: 4,
        chapterTitle: 'Flamenco Compás',
        sectionSubtitle: 'Footwork, handclaps, and poised emotional intensity',
        eraLabel: '18th Century – Present',
        regionLabel: 'Andalusia, Spain',
        paragraphs: [
          'Born from a crossroads of Romani, Andalusian, Sephardic, and North African traditions, flamenco pulses around intricate twelve-beat rhythmic cycles known as compás. Clapping hands (palmas) anchor dancers and guitarists inside tight call-and-response tension.',
          'Audiences listen closely for duende—that rare fleeting spark when technique yields completely to candid emotional truth.',
          'Even a single hushed pause before a sharp heel strike can silence an entire patio.',
        ],
        keyTopics: ['Flamenco', 'Compás Rhythm', 'Crossroads Music'],
        highlightExcerpt:
            'Audiences listen closely for duende—that rare spark when technique yields completely to candid emotional truth.',
      ),
      BookPageContent(
        pageNumber: 5,
        chapterTitle: 'Noh Theatre Masks',
        sectionSubtitle: 'Expression shifting with a millimeter of angle',
        eraLabel: '14th Century – Present',
        regionLabel: 'Japan',
        paragraphs: [
          'Carved from seasoned hinoki cypress, classical Noh masks appear serene when viewed straight on. Yet master actors tilt the head barely a few degrees upward to brighten the face in joy, or downward to cast shadows of deep sorrow.',
          'Paired with deliberate gliding footsteps and sparse flute calls, Noh trusts the spectator’s imagination to fill every silence.',
          'A single cherished mask may pass through a theatre troupe for centuries, absorbing the poise of each performer who wore it.',
        ],
        keyTopics: ['Noh Theatre', 'Wooden Masks', 'Stage Poise'],
        highlightExcerpt:
            'Master actors tilt a Noh mask barely a few degrees upward for joy or downward to cast quiet shadows of sorrow.',
        isFeaturedTopicPage: true,
      ),
    ],
  ),
  HeritageBook(
    id: 'voices-by-the-hearth',
    title: 'Voices by the Hearth',
    subtitle: 'Fables, star-navigation chants, and caravan tales',
    author: 'R. Nair & M. Gallagher',
    category: 'Folklore',
    region: 'India, Ireland, Polynesia, Arctic & Silk Road',
    era: 'Ancient – Present',
    description:
        'Long before printed encyclopedias, memorable stories stored navigation maps, civic ethics, and humor around glowing kitchen fires.',
    accentColor: Color(0xFF3E5C3A),
    secondaryColor: Color(0xFFC29248),
    motif: CoverMotif.scroll,
    pages: [
      BookPageContent(
        pageNumber: 1,
        chapterTitle: 'Panchatantra Fables',
        sectionSubtitle: 'Clever animals teaching practical wisdom',
        eraLabel: '3rd Century BCE',
        regionLabel: 'India',
        paragraphs: [
          'Composed as nested frame stories, the Panchatantra follows talking jackals, turtles, crows, and lions through dilemmas of friendship, caution, and strategy. Instead of dry lectures, humor makes every lesson unforgettable.',
          'Translated into Persian, Arabic, Syriac, and European languages across centuries, these lively fables traveled caravan routes far beyond their homeland while picking up local idioms along the way.',
          'Even today, grandparents slip a single animal riddle into conversation to defuse a stubborn family disagreement.',
        ],
        keyTopics: ['Panchatantra', 'Frame Stories', 'Moral Fables'],
        highlightExcerpt:
            'Composed as nested frame stories, the Panchatantra uses humor and clever animals to make practical wisdom unforgettable.',
        isFeaturedTopicPage: true,
      ),
      BookPageContent(
        pageNumber: 2,
        chapterTitle: 'Celtic Seanchai Tales',
        sectionSubtitle: 'Winter evenings lit by lyrical fireside memory',
        eraLabel: 'Medieval – Present',
        regionLabel: 'Ireland & Scotland',
        paragraphs: [
          'Traditional Gaelic storytellers called seanchaithe traveled between coastal cottages carrying myths, local landmarks, and quick-witted ballads. Listeners gathered closely around peat hearths where cadence mattered as much as plot.',
          'Place names themselves functioned as story bookmarks: passing a windswept hill or arched bridge recalled the legendary oath or comedy tied to that exact spot.',
          'In this way, an entire landscape became an open-air anthology read aloud during dark winter months.',
        ],
        keyTopics: ['Seanchai', 'Place Lore', 'Oral Ballads'],
        highlightExcerpt:
            'Place names themselves functioned as story bookmarks, tying every hill and bridge to a remembered tale.',
        isFeaturedTopicPage: true,
      ),
      BookPageContent(
        pageNumber: 3,
        chapterTitle: 'Polynesian Star Chants',
        sectionSubtitle: 'Memory maps across open Pacific horizons',
        eraLabel: 'Ancient – Present',
        regionLabel: 'Polynesia',
        paragraphs: [
          'Navigating thousands of miles without compasses or charts, Polynesian wayfinders memorized rising and setting star houses through rhythmic chants. Songs also preserved ocean swell patterns, seasonal bird flights, and subtle cloud reflections above distant lagoons.',
          'When apprentices sang a route aloud, they were rehearsing a living celestial atlas calibrated across generations of ocean voyagers.',
          'Modern double-hulled canoe voyages continue honoring these chants to keep traditional non-instrument navigation thriving.',
        ],
        keyTopics: ['Wayfinding', 'Star Chants', 'Ocean Memory'],
        highlightExcerpt:
            'When apprentices sang a voyage chant aloud, they were rehearsing a living celestial atlas across the Pacific.',
        isFeaturedTopicPage: true,
      ),
      BookPageContent(
        pageNumber: 4,
        chapterTitle: 'Inuit Song Duels',
        sectionSubtitle: 'Resolving tension with wit and melody',
        eraLabel: 'Traditional',
        regionLabel: 'Arctic Communities',
        paragraphs: [
          'In several historic Inuit communities, disputes could be aired publicly through poetic song duels accompanied by hand drums. Rather than turning disagreements into violence, rivals competed using clever metaphors and humorous verse.',
          'The watching village judged each round with laughter and applause, restoring social harmony once feelings had been clearly heard.',
          'Music thus doubled as gentle civic diplomacy in unforgiving northern environments.',
        ],
        keyTopics: ['Song Duels', 'Civic Poetry', 'Conflict Resolution'],
        highlightExcerpt:
            'Rather than turning disputes into violence, rivals competed with clever metaphors while the village judged with laughter.',
      ),
      BookPageContent(
        pageNumber: 5,
        chapterTitle: 'Caravanserai Nights',
        sectionSubtitle: 'Stories traded alongside tea, silk, and saffron',
        eraLabel: '10th–17th Century CE',
        regionLabel: 'Central Asia & Middle East',
        paragraphs: [
          'Spaced roughly one day’s camel journey apart along the Silk Road, fortified inns called caravanserais welcomed merchants, scholars, and pilgrims behind arched courtyards. After unloading bales of tea or turquoise, travelers gathered around brass samovars.',
          'Riddles, recipes, and travelers’ tales crossed languages nightly, blending motifs from Samarkand, Damascus, Dunhuang, and Lahore.',
          'Many beloved wonder tales reached global audiences only after lingering inside these warm stone inns.',
        ],
        keyTopics: ['Caravanserai', 'Silk Road', 'Cultural Exchange'],
        highlightExcerpt:
            'At fortified Silk Road inns, riddles and travelers’ tales crossed languages nightly alongside tea, silk, and saffron.',
      ),
    ],
  ),
  HeritageBook(
    id: 'spice-and-grain-ledger',
    title: 'The Spice & Grain Ledger',
    subtitle: 'Fermentation, harvest hospitality, and ancient kitchens',
    author: 'N. Chatterjee & H. Bekele',
    category: 'Culinary',
    region: 'East Asia, India, Mexico, Levant & Ethiopia',
    era: '3000 BCE – Present',
    description:
        'Recipes are edible archives. Read how fermentation, maize science, spice trade winds, and communal platters shaped everyday heritage.',
    accentColor: Color(0xFF8C4A27),
    secondaryColor: Color(0xFFB59E42),
    motif: CoverMotif.compass,
    pages: [
      BookPageContent(
        pageNumber: 1,
        chapterTitle: 'Malabar Pepper Routes',
        sectionSubtitle: 'Monsoon winds that carried black gold to the world',
        eraLabel: '1st Century CE – Present',
        regionLabel: 'Kerala, India',
        paragraphs: [
          'Along the lush western coast of Kerala, trailing pepper vines climbed jackfruit and coconut trees while monsoon rains nourished spice hills. Ancient navigators timed arrivals precisely to trade wind reversals, linking Malabar ports with Alexandria, Venice, and Guangzhou.',
          'Within local kitchens, black pepper delivered aromatic warmth long before chili peppers crossed the ocean. Crushed freshly with shallots, curry leaves, and coconut oil, it still anchors coastal broths and pickles.',
          'Each harvest warehouse holds stories of port languages, wooden dhows, and kitchen ingenuity.',
        ],
        keyTopics: ['Malabar Pepper', 'Spice Trade', 'Monsoon Routes'],
        highlightExcerpt:
            'Ancient navigators timed voyages to monsoon reversals, linking Kerala’s pepper hills with ports from Alexandria to Guangzhou.',
        isFeaturedTopicPage: true,
      ),
      BookPageContent(
        pageNumber: 2,
        chapterTitle: 'East Asian Fermentation',
        sectionSubtitle: 'Patient earthenware jars preserving seasonal abundance',
        eraLabel: 'Ancient – Present',
        regionLabel: 'Korea, Japan & China',
        paragraphs: [
          'In courtyard clusters of breathable clay jars, soybean pastes, kimchi, miso, and pickled plums ripen slowly beneath shifting skies. Microbes unlock savory umami depth while keeping delicate vitamins safe across cold winters.',
          'Families often guard multi-decade starter cultures, carrying a small jar when relocating so the familiar taste of home endures inside new walls.',
          'What began as clever preservation matured into one of the world’s richest culinary vocabularies.',
        ],
        keyTopics: ['Fermentation', 'Earthenware Jars', 'Food Preservation'],
        highlightExcerpt:
            'Families guard multi-decade starter cultures so the familiar savory taste of home endures across moves and generations.',
      ),
      BookPageContent(
        pageNumber: 3,
        chapterTitle: 'Mesoamerican Nixtamalization',
        sectionSubtitle: 'Ancient kitchen chemistry unlocking corn’s nourishment',
        eraLabel: '1500 BCE – Present',
        regionLabel: 'Mexico & Central America',
        paragraphs: [
          'Simmering dried maize kernels with wood ash or slaked lime transforms hard grain into soft, fragrant masa ideal for tortillas and tamales. Beyond improving texture and aroma, this alkaline bath frees essential niacin and boosts calcium naturally.',
          'Stone metate grinding turned morning kitchens into rhythmic social spaces where tortillas rose fresh beside clay comals.',
          'Few heritage food discoveries showcase such seamless harmony between flavor, nutrition, and everyday craft.',
        ],
        keyTopics: ['Nixtamalization', 'Maize Heritage', 'Kitchen Science'],
        highlightExcerpt:
            'Simmering dried maize with wood ash or lime releases essential nutrients while unlocking the signature aroma of fresh masa.',
        isFeaturedTopicPage: true,
      ),
      BookPageContent(
        pageNumber: 4,
        chapterTitle: 'Levantine Mezze Tables',
        sectionSubtitle: 'Generosity served in small luminous bowls',
        eraLabel: 'Traditional – Present',
        regionLabel: 'Lebanon, Syria, Jordan & Palestine',
        paragraphs: [
          'A mezze spread celebrates unhurried conversation: silky tahini hummus, smoky roasted eggplant, crisp herbs tossed in bright lemon, and warm flatbread stacked for tearing together.',
          'Rather than isolating dishes on separate courses, small plates fill the center simultaneously so guests graze at their own pace and share favorites effortlessly.',
          'Olive oil pressed each autumn ties the entire table back to terraced hillside groves tended over centuries.',
        ],
        keyTopics: ['Mezze', 'Hospitality', 'Olive Oil'],
        highlightExcerpt:
            'Small plates fill the center simultaneously so guests graze slowly, converse, and share hospitality effortlessly.',
      ),
      BookPageContent(
        pageNumber: 5,
        chapterTitle: 'Ethiopian Injera & Gursha',
        sectionSubtitle: 'Shared sourdough platters honoring community bonds',
        eraLabel: 'Traditional – Present',
        regionLabel: 'Ethiopian Highlands',
        paragraphs: [
          'Fermented teff batter baked onto wide clay griddles produces spongy, lacy injera that serves simultaneously as plate and utensil. Spiced lentil stews, greens, and berbere sauces pool neatly across the tangy flatbread.',
          'During warm gatherings, hosts occasionally offer gursha—placing a thoughtfully folded bite directly into a loved one’s mouth as a gesture of deep affection and trust.',
          'Every meal closes comfortably around one shared tray rather than isolated plates.',
        ],
        keyTopics: ['Injera', 'Teff Grain', 'Gursha Custom'],
        highlightExcerpt:
            'Hosts offer gursha—a folded bite placed directly for a loved one—as a cherished gesture of affection and trust.',
        isFeaturedTopicPage: true,
      ),
    ],
  ),
  HeritageBook(
    id: 'world-heritage-atlas',
    title: 'The World Heritage Atlas',
    subtitle:
        'A full illustrated journey through the cultures, crafts, and memory of humanity',
    author: 'The Markiva Editorial Collective',
    category: 'Architecture',
    region: 'Every continent · Worldwide',
    era: '3000 BCE – Present',
    description:
        'A complete photographic-style companion to world culture and heritage: thirteen richly illustrated chapters connecting ancient cities, living traditions, sacred arts, culinary wisdom, and the shared future of human memory.',
    accentColor: Color(0xFF3E6B5C),
    secondaryColor: Color(0xFFC48B3B),
    motif: CoverMotif.compass,
    pages: [
      BookPageContent(
        pageNumber: 1,
        chapterTitle: 'The First Cities of Mesopotamia',
        sectionSubtitle: 'Brick, cuneiform, and the invention of recorded memory',
        eraLabel: '3500–1800 BCE',
        regionLabel: 'Tigris & Euphrates, Iraq',
        paragraphs: [
          'Between two great rivers, communities such as Uruk and Ur raised mud-brick temples called ziggurats that stepped toward the sky. These monumental platforms organized grain storage, craft workshops, and civic ceremony in one rising center.',
          'Scribes pressed reed styluses into damp clay to keep ledgers of barley, sheep, and traded goods. Over time those practical marks grew into cuneiform, the earliest writing system, allowing laws, hymns, and epics to outlive their makers.',
          'Cylinder seals rolled across wet clay identified families and offices, turning a small carved stone into a signature of trust across long-distance trade.',
        ],
        keyTopics: ['Ancient Cities', 'Cuneiform', 'Ziggurats', 'Writing'],
        highlightExcerpt:
            'Practical marks pressed into damp clay grew into cuneiform, allowing laws, hymns, and epics to outlive their makers.',
        isFeaturedTopicPage: true,
      ),
      BookPageContent(
        pageNumber: 2,
        chapterTitle: 'Indus Valley Streets & Drainage',
        sectionSubtitle: 'Grid-planned towns and remarkably modern civic waterworks',
        eraLabel: '2600–1900 BCE',
        regionLabel: 'Harappa & Mohenjo-daro, Pakistan & India',
        paragraphs: [
          'Long before Roman aqueducts, Indus builders laid out straight streets on a cardinal grid, with standardized fired-brick houses opening onto quiet interior courtyards rather than noisy thoroughfares.',
          'Covered drains ran beneath the lanes, carrying rainwater and household wastewater into brick-lined soak pits. Almost every home had a bathing platform and access to a public well, revealing an unusually democratic concern for cleanliness.',
          'Carved steatite seals, copper tools, and cotton textiles hint at a confident trading network reaching Mesopotamia and the Persian Gulf.',
        ],
        keyTopics: ['Urban Planning', 'Water Architecture', 'Ancient Cities'],
        highlightExcerpt:
            'Covered drains ran beneath straight brick lanes, revealing an unusually democratic concern for cleanliness and shared water.',
      ),
      BookPageContent(
        pageNumber: 3,
        chapterTitle: 'Ancient Egypt: River & Afterlife',
        sectionSubtitle: 'Monuments shaped by the annual flood of the Nile',
        eraLabel: '3100–30 BCE',
        regionLabel: 'Nile Valley, Egypt',
        paragraphs: [
          'The Nile’s predictable inundation deposited fertile silt each year, allowing farmers, stone masons, scribes, and priests to build a civilization whose architectural echoes still define the landscape.',
          'Pyramids and rock-cut tombs aligned with cardinal directions and solar moments, while painted reliefs recorded harvests, music, and family affection so the deceased might carry abundance into the next world.',
          'Papyrus scrolls preserved medical observations, astronomical lists, and literary tales, showing a culture that prized practical knowledge alongside ritual beauty.',
        ],
        keyTopics: ['Ancient Cities', 'Bas-Relief', 'Funerary Arts', 'Astronomy'],
        highlightExcerpt:
            'Painted reliefs recorded harvests, music, and family affection so memory could travel beyond a single lifetime.',
        isFeaturedTopicPage: true,
      ),
      BookPageContent(
        pageNumber: 4,
        chapterTitle: 'The Silk Road Caravans',
        sectionSubtitle: 'Routes that carried silk, paper, spices, and ideas between worlds',
        eraLabel: '130 BCE – 1400 CE',
        regionLabel: 'China, Central Asia & the Mediterranean',
        paragraphs: [
          'The Silk Road was never one road but a braided network of mountain passes, oasis towns, and maritime harbors. Camel caravans crossed the Taklamakan while merchant ships rode monsoon winds across the Indian Ocean.',
          'Alongside silk and ceramics traveled papermaking, glassblowing, mathematical notation, musical instruments, and religious traditions. Samarkand, Bukhara, and Dunhuang became cosmopolitan crossroads where languages and recipes mingled.',
          'Caravanserai offered walled courtyards, water, and stables, allowing strangers to exchange news and safely rest before the next desert stretch.',
        ],
        keyTopics: ['Trade Hubs', 'Caravanserai', 'Silk Routes', 'Cultural Exchange'],
        highlightExcerpt:
            'Alongside silk traveled papermaking, glassblowing, mathematical notation, and melodies, turning oasis towns into cosmopolitan crossroads.',
        isFeaturedTopicPage: true,
      ),
      BookPageContent(
        pageNumber: 5,
        chapterTitle: 'West African Kingdoms & Griot Memory',
        sectionSubtitle: 'Ghana, Mali, and Songhai preserved through living word and music',
        eraLabel: '300–1600 CE',
        regionLabel: 'Sahel & West Africa',
        paragraphs: [
          'The trans-Saharan gold and salt trade nourished great Sahelian capitals, including Timbuktu, where libraries of Arabic and Ajami manuscripts attracted scholars from across the Islamic world.',
          'Griots—hereditary historians, musicians, and storytellers—carried royal genealogies, epic poetry, and community wisdom in memory and on the twenty-one-string kora, keeping history alive in performance rather than only on parchment.',
          'Mud-brick mosques of Djenné and Gao demonstrate a distinctive earthen architectural language continuously renewed by whole communities each season.',
        ],
        keyTopics: ['Griots', 'Oral History', 'Manuscripts', 'Trade Hubs'],
        highlightExcerpt:
            'Griots carried genealogies and epic poetry in memory and on the kora, keeping history alive in performance.',
      ),
      BookPageContent(
        pageNumber: 6,
        chapterTitle: 'Maya Observatories & Calendars',
        sectionSubtitle: 'Reading the sky from stone plazas and painted codices',
        eraLabel: '250–1500 CE',
        regionLabel: 'Yucatán & Guatemalan Highlands',
        paragraphs: [
          'Maya astronomers tracked Venus, eclipses, and the movements of the moon with remarkable precision, aligning temple doorways and observatory windows to recurring celestial events.',
          'Hieroglyphic inscriptions on stelae recorded dynastic history, while bark-paper codices preserved ritual calendars and astronomical tables. Their vigesimal number system included a symbol for zero.',
          'Ball courts, elevated causeways, and terraced plazas turned ceremonial centers into living maps of cosmology and community identity.',
        ],
        keyTopics: ['Astronomy', 'Calendars', 'Ancient Cities', 'Writing'],
        highlightExcerpt:
            'Maya astronomers tracked Venus and eclipses with remarkable precision, aligning temple doorways to recurring celestial events.',
        isFeaturedTopicPage: true,
      ),
      BookPageContent(
        pageNumber: 7,
        chapterTitle: 'Inca Roads & Andean Terraces',
        sectionSubtitle: 'A mountain empire joined by stone paths and woven memory',
        eraLabel: '1438–1533 CE',
        regionLabel: 'Andes, Peru & Bolivia',
        paragraphs: [
          'The Qhapaq Ñan stretched roughly forty thousand kilometers across some of the world’s most demanding terrain, linking coastal deserts, high passes, and cloud-forest valleys with paved steps, bridges, and way stations.',
          'Terraced hillsides reduced erosion and created microclimates for maize, potatoes, and quinoa, while complex irrigation channels distributed scarce mountain water with care.',
          'Knotted cord records called quipu encoded census and tribute information, and Andean backstrap weavers expressed community identity through symbolic textile patterns.',
        ],
        keyTopics: ['Andean Weaving', 'Terraces', 'Trade Hubs', 'Climate Design'],
        highlightExcerpt:
            'Terraced hillsides created microclimates for maize and potatoes while a forty-thousand-kilometer road network joined the Andes.',
      ),
      BookPageContent(
        pageNumber: 8,
        chapterTitle: 'Medieval Guilds & Great Cathedrals',
        sectionSubtitle: 'Civic craftsmanship and stained light across European towns',
        eraLabel: '1100–1500 CE',
        regionLabel: 'France, Italy, England & Iberia',
        paragraphs: [
          'Cathedral workshops brought master masons, glassmakers, sculptors, and carpenters together for generations. Flying buttresses allowed walls to rise higher while opening space for luminous stained-glass windows.',
          'Craft guilds regulated apprenticeship, quality, and fair practice among weavers, bakers, goldsmiths, and builders, anchoring civic pride in shared standards of workmanship.',
          'Pilgrim routes such as the Camino de Santiago connected towns, hospices, and shrines, spreading architectural ideas alongside songs and culinary customs.',
        ],
        keyTopics: ['Sacred Geometry', 'Masonry', 'Guild Craft', 'Pilgrimage'],
        highlightExcerpt:
            'Flying buttresses allowed stone walls to rise higher while opening space for luminous stained-glass storytelling.',
      ),
      BookPageContent(
        pageNumber: 9,
        chapterTitle: 'Islamic Golden Age Libraries',
        sectionSubtitle: 'Translation, observation, and the preservation of knowledge',
        eraLabel: '750–1258 CE',
        regionLabel: 'Baghdad, Damascus, Cairo & Córdoba',
        paragraphs: [
          'The House of Wisdom in Baghdad gathered scholars who translated Greek, Persian, and Sanskrit works into Arabic, then expanded them with original experiments in optics, algebra, medicine, and astronomy.',
          'Paper mills spread cheap writing surfaces across the region, allowing libraries, observatories, and public teaching hospitals to flourish in cities from Córdoba to Samarkand.',
          'Geometric tilework and illuminated manuscripts reflected a conviction that careful pattern, symmetry, and learning could reveal order in the natural world.',
        ],
        keyTopics: ['Manuscripts', 'Sacred Geometry', 'Zellige Tilework', 'Science'],
        highlightExcerpt:
            'Paper mills and translation movements let libraries and observatories flourish from Córdoba to Samarkand.',
        isFeaturedTopicPage: true,
      ),
      BookPageContent(
        pageNumber: 10,
        chapterTitle: 'Pacific Wayfinding & Star Chants',
        sectionSubtitle: 'Navigation held in the body, the waves, and the night sky',
        eraLabel: 'Traditional – Present',
        regionLabel: 'Polynesia & Oceania',
        paragraphs: [
          'Polynesian navigators crossed thousands of kilometers of open ocean without instruments, reading swell patterns, cloud shapes, bird flights, and the rising points of stars memorized in chant.',
          'Double-hulled voyaging canoes carried families, plants, and stories between islands, sustaining exchange networks long before modern maps existed.',
          'Today, revivals of traditional wayfinding and tatau tattooing renew ancestral knowledge as a living, practiced heritage rather than a museum relic.',
        ],
        keyTopics: ['Star Chants', 'Wayfinding', 'Oral History', 'Ocean Culture'],
        highlightExcerpt:
            'Navigators read swell patterns, cloud shapes, bird flights, and the rising points of stars memorized in chant.',
        isFeaturedTopicPage: true,
      ),
      BookPageContent(
        pageNumber: 11,
        chapterTitle: 'Japan’s Living Craft Traditions',
        sectionSubtitle: 'Timber, tea, indigo, and the beauty of patient repair',
        eraLabel: '700 CE – Present',
        regionLabel: 'Kyoto, Kanazawa & Rural Japan',
        paragraphs: [
          'Interlocking timber joinery lets historic shrines and townhouses flex during earthquakes without nails, while regularly replaced Thatched roofs and tatami mats keep buildings alive through communal labor.',
          'Kintsugi repairs broken pottery with lacquer dusted in gold, honoring the history of an object rather than concealing its fractures.',
          'Tea ceremonies, indigo dye houses, and seasonal paper crafts celebrate restraint, attentive gesture, and materials shaped by local climate.',
        ],
        keyTopics: ['Kyoto Timber Joinery', 'Japanese Indigo & Shibori', 'Craft', 'Tea'],
        highlightExcerpt:
            'Kintsugi repairs broken pottery with lacquer and gold, honoring the history of an object rather than concealing its fractures.',
      ),
      BookPageContent(
        pageNumber: 12,
        chapterTitle: 'Festivals of Light & Harvest',
        sectionSubtitle: 'How communities worldwide mark seasons, gratitude, and renewal',
        eraLabel: 'Traditional – Present',
        regionLabel: 'Worldwide',
        paragraphs: [
          'From Diwali lamps in South Asia and Lantern Festival skies in East Asia to Día de los Muertos altars in Mexico and harvest fairs across Europe, public celebrations turn heritage into shared, embodied experience.',
          'Lanterns, processions, music, and communal meals carry meanings that words alone cannot hold: remembrance of ancestors, thanksgiving for harvests, and hope for the coming year.',
          'Though symbols differ, the underlying gesture is remarkably consistent—lighting a path together so memory and belonging remain visible.',
        ],
        keyTopics: ['Festivals', 'Folklore', 'Community', 'Seasonal Rituals'],
        highlightExcerpt:
            'Across continents, communities light lamps and share meals so memory, gratitude, and belonging remain visible.',
        isFeaturedTopicPage: true,
      ),
      BookPageContent(
        pageNumber: 13,
        chapterTitle: 'Atlas of Shared Human Heritage',
        sectionSubtitle: 'One world, many living traditions, and the duty of care',
        eraLabel: 'Present & Future',
        regionLabel: 'Every Continent',
        paragraphs: [
          'The world’s heritage is not a single monument or finished archive; it is a tapestry of languages, recipes, songs, weaving techniques, water systems, and stories continually re-created by communities.',
          'Protecting it means supporting the people who hold these skills—apprentices, elders, artisans, and young readers who choose to carry a practice forward into new contexts.',
          'Let this atlas be a starting point: turn a page, follow a topic across borders, save the passages that move you, and keep curiosity alive.',
        ],
        keyTopics: ['World Heritage', 'Cultural Exchange', 'Conservation', 'Community'],
        highlightExcerpt:
            'Heritage is a tapestry continually re-created by communities, not a finished archive behind glass.',
        isFeaturedTopicPage: true,
      ),
    ],
  ),
];

const Map<String, HeritageArtworkStyle> chapterArtwork = {
  'Stepwells of Gujarat': HeritageArtworkStyle.stepwell,
  'Angkor Sandstone Reliefs': HeritageArtworkStyle.relief,
  'Alhambra Geometric Tilework': HeritageArtworkStyle.tilework,
  'Great Zimbabwe Stone Walls': HeritageArtworkStyle.stoneWall,
  'Kyoto Timber Joinery': HeritageArtworkStyle.timber,
  'Petra Rock-Cut Facades': HeritageArtworkStyle.cliff,
  'Kanchipuram Silk & Zari': HeritageArtworkStyle.silk,
  'Kente Cloth Symbolism': HeritageArtworkStyle.kente,
  'Andean Backstrap Weaving': HeritageArtworkStyle.andean,
  'Japanese Indigo & Shibori': HeritageArtworkStyle.indigo,
  'Persian Carpet Medallions': HeritageArtworkStyle.carpet,
  'Carnatic Ragas & Mood': HeritageArtworkStyle.raga,
  'West African Griots': HeritageArtworkStyle.kora,
  'Javanese Gamelan Bronze': HeritageArtworkStyle.gamelan,
  'Flamenco Compás': HeritageArtworkStyle.flamenco,
  'Noh Theatre Masks': HeritageArtworkStyle.noh,
  'Panchatantra Fables': HeritageArtworkStyle.fables,
  'Celtic Seanchai Tales': HeritageArtworkStyle.celtic,
  'Polynesian Star Chants': HeritageArtworkStyle.stars,
  'Inuit Song Duels': HeritageArtworkStyle.inuit,
  'Caravanserai Nights': HeritageArtworkStyle.caravan,
  'Malabar Pepper Routes': HeritageArtworkStyle.pepper,
  'East Asian Fermentation': HeritageArtworkStyle.fermentation,
  'Mesoamerican Nixtamalization': HeritageArtworkStyle.nixtamal,
  'Levantine Mezze Tables': HeritageArtworkStyle.mezze,
  'Ethiopian Injera & Gursha': HeritageArtworkStyle.injera,
  'The First Cities of Mesopotamia': HeritageArtworkStyle.manuscript,
  'Indus Valley Streets & Drainage': HeritageArtworkStyle.stoneWall,
  'Ancient Egypt: River & Afterlife': HeritageArtworkStyle.relief,
  'The Silk Road Caravans': HeritageArtworkStyle.caravan,
  'West African Kingdoms & Griot Memory': HeritageArtworkStyle.kora,
  'Maya Observatories & Calendars': HeritageArtworkStyle.stars,
  'Inca Roads & Andean Terraces': HeritageArtworkStyle.andean,
  'Medieval Guilds & Great Cathedrals': HeritageArtworkStyle.relief,
  'Islamic Golden Age Libraries': HeritageArtworkStyle.manuscript,
  'Pacific Wayfinding & Star Chants': HeritageArtworkStyle.stars,
  'Japan’s Living Craft Traditions': HeritageArtworkStyle.timber,
  'Festivals of Light & Harvest': HeritageArtworkStyle.festival,
  'Atlas of Shared Human Heritage': HeritageArtworkStyle.atlas,
};

const Map<String, String> bookPrefaces = {
  'stones-that-remember':
      'Stone is the most patient witness human beings have found. Across deserts, monsoon plains, forested hills, and canyon cliffs, builders shaped local rock into places that gathered water, framed light, and held communities together. This volume visits six landmarks where structural ingenuity and social purpose meet, from the stepped depths of a Gujarati well to the mortarless granite curves of Great Zimbabwe. Each chapter pairs a full narrative with pictures drawn from the architecture, carving, and landscape it describes.',
  'threads-of-time':
      'A woven cloth is a kind of written record. Warp and weft carry the memory of a place, a family, and a set of hands trained over years. In these five chapters we follow silk in Kanchipuram, proverb-filled strips in Ashanti, portable backstrap looms in the Andes, fermenting indigo vats in Japan, and medallion carpets in Iran. Illustrated plates show the looms, dyes, motifs, and ceremonial settings that give each textile its voice.',
  'echoes-of-the-courtyard':
      'Music does not live only in written notation; it lives in bodies, rooms, and shared attention. This volume enters five performing traditions where rhythm, breath, mask, and gesture carry meaning across generations: Carnatic ragas, the songs of West African griots, Javanese bronze gamelan, Andalusian flamenco compás, and the subtle tilt of a Noh mask. Each chapter is illustrated with scenes of instruments, performers, and the spaces where the music takes place.',
  'voices-by-the-hearth':
      'Before printed books were common, whole worlds of wisdom travelled by voice. Around hearths, on verandas, and aboard voyaging canoes, storytellers carried fables, genealogies, star maps, and witty songs of reconciliation. These five chapters follow the Panchatantra’s clever animals, Irish and Scottish seanchai, Polynesian star chants, Inuit song duels, and the tales exchanged in caravanserai courtyards, with pictures tied to each story’s setting and craft.',
  'spice-and-grain-ledger':
      'Every kitchen is an archive of climate, trade, and invention. This volume follows five foodways that changed how people ate and gathered: Malabar pepper carried on monsoon winds, East Asian jars of patient fermentation, the alkaline bath of Mesoamerican nixtamalization, the generous small bowls of a Levantine mezze table, and the shared injera platter of the Ethiopian highlands. Illustrated plates show ingredients, tools, and the tables that give each dish its social meaning.',
  'world-heritage-atlas':
      'This atlas is a journey through thirteen landmarks and living traditions that together map the reach of human ingenuity. From the first clay tablets of Mesopotamia and the planned streets of the Indus Valley to the libraries of Baghdad, the roads of the Inca, the star compasses of Pacific navigators, and the festivals that light our winters, each chapter shows how a particular place answered a universal need. Full narratives and topic-specific pictures invite you to read the world as a single, connected story.',
};

extension HeritagePageVisuals on BookPageContent {
  HeritageArtworkStyle get illustration => allPictures.isNotEmpty
      ? allPictures.first.style
      : chapterArtwork[chapterTitle] ?? HeritageArtworkStyle.atlas;

  List<BookPicture> get contentPictures => allPictures.isNotEmpty
      ? allPictures
      : [
          BookPicture(
            style: illustration,
            subject: chapterTitle,
            caption: '$chapterTitle · $regionLabel',
          ),
        ];

  List<String> get plateCaptions => contentPictures
      .map((picture) => picture.caption)
      .toList(growable: false);
}

List<HeritageBook> _expandedBooks() {
  return _baseHeritageLibraryBooks.map((book) {
    final expandedPages = book.pages.map((page) {
      final manuscript = chapterManuscripts[page.chapterTitle];
      if (manuscript == null) return page;
      final sections = manuscript.buildSections(page.chapterTitle);
      return BookPageContent(
        pageNumber: page.pageNumber,
        chapterTitle: page.chapterTitle,
        sectionSubtitle: page.sectionSubtitle,
        eraLabel: page.eraLabel,
        regionLabel: page.regionLabel,
        paragraphs: sections.expand((section) => section.paragraphs).toList(),
        keyTopics: page.keyTopics,
        highlightExcerpt: page.highlightExcerpt,
        isFeaturedTopicPage: page.isFeaturedTopicPage,
        sections: sections,
        pictures: manuscript.pictures,
        chapterLead: manuscript.opening,
        closingReflection: manuscript.quote,
      );
    }).toList();
    return HeritageBook(
      id: book.id,
      title: book.title,
      subtitle: book.subtitle,
      author: book.author,
      category: book.category,
      region: book.region,
      era: book.era,
      description: book.description,
      accentColor: book.accentColor,
      secondaryColor: book.secondaryColor,
      motif: book.motif,
      pages: expandedPages,
      preface: bookPrefaces[book.id] ?? '',
      editionNote: 'Markiva Illustrated Heritage Edition',
    );
  }).toList(growable: false);
}

final List<HeritageBook> heritageLibraryBooks = _expandedBooks();
