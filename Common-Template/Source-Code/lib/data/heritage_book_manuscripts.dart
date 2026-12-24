import '../models/heritage_book.dart';

enum ManuscriptGenre {
  monument,
  craft,
  performance,
  story,
  kitchen,
  atlas,
}

class ChapterManuscript {
  const ChapterManuscript({
    required this.genre,
    required this.place,
    required this.period,
    required this.opening,
    required this.origins,
    required this.signature,
    required this.detail,
    required this.materials,
    required this.technique,
    required this.community,
    required this.meaning,
    required this.shift,
    required this.today,
    required this.quote,
    required this.pictures,
  });

  final ManuscriptGenre genre;
  final String place;
  final String period;
  final String opening;
  final String origins;
  final String signature;
  final String detail;
  final String materials;
  final String technique;
  final String community;
  final String meaning;
  final String shift;
  final String today;
  final String quote;
  final List<BookPicture> pictures;
}

class _Pic extends BookPicture {
  const _Pic(
    HeritageArtworkStyle style,
    String subject,
    String caption, [
    int variant = 0,
  ]) : super(
          style: style,
          variant: variant,
          subject: subject,
          caption: caption,
        );
}

const Map<String, ChapterManuscript> chapterManuscripts = {
  'Stepwells of Gujarat': ChapterManuscript(
    genre: ManuscriptGenre.monument,
    place: 'Gujarat and Rajasthan, western India',
    period: 'c. 600 CE onward, with major works between the 11th and 15th centuries',
    opening:
        'Descending into a Gujarati stepwell is to walk down into cool air that has been shaped by human hands for centuries. Staircases zigzag between carved sandstone tiers until they reach water that stays far below the scorching plains.',
    origins:
        'In a dry, monsoon-dependent landscape, communities needed reservoirs that could hold rain through long hot seasons. Royalty, merchants, and temple patrons turned that practical need into public architecture, pairing water storage with shaded galleries where travellers could rest.',
    signature:
        'Chand Baori at Abhaneri descends roughly thirty metres in thirteen storeys of crisscrossing steps, a geometric cascade framed by pillared pavilions.',
    detail:
        'Carved niches along the walls hold small lamps and sculpted figures, so the light changes from tier to tier as the sun moves overhead.',
    materials:
        'Builders worked with locally quarried sandstone and, in later wells, marble and lime plaster, selecting stone that could be dressed into fine repeating steps.',
    technique:
        'Masons laid each flight against a stepped rock cut, locking the stair stringers into side walls without modern steel reinforcement. Piers and corbelled brackets carried the galleries above the water line.',
    community:
        'A stepwell was never only a utility. It was a shaded meeting place where women gathered to wash and talk, pilgrims refilled water skins, and musicians performed during festival evenings.',
    meaning:
        'The downward journey echoed ideas of renewal and the descent into sacred water; carvings of lotuses, dancers, and guardian figures blessed the act of drawing water.',
    shift:
        'Colonial administration and piped supply reduced the daily dependence on stepwells during the nineteenth and twentieth centuries, leaving many neglected or filled in.',
    today:
        'Conservation teams now document and restore sites such as Chand Baori and Rani ki Vav, while local guides and community festivals return them to public life as living landmarks.',
    quote:
        'A stepwell turns the simple act of fetching water into an architecture of shade, company, and wonder.',
    pictures: [
      _Pic(HeritageArtworkStyle.stepwell, 'Chand Baori stepwell',
          'Chand Baori: crisscrossing sandstone staircases descending to the water'),
      _Pic(HeritageArtworkStyle.stepwell, 'Carved sandstone tiers',
          'Carved niches, lamps, and pillared galleries along the stepped walls', 1),
      _Pic(HeritageArtworkStyle.tilework, 'Lotus and water motifs',
          'Water-and-lotus ornament blessing the descent', 2),
      _Pic(HeritageArtworkStyle.landscape, 'Gujarat dry landscape',
          'The arid plains that made stored monsoon water precious', 1),
    ],
  ),
  'Angkor Sandstone Reliefs': ChapterManuscript(
    genre: ManuscriptGenre.monument,
    place: 'Angkor, Siem Reap, Cambodia',
    period: '9th to 15th centuries, Khmer Empire',
    opening:
        'Along the outer galleries of Angkor Wat, a visitor can walk past nearly a kilometre of sandstone carved into crowded processions, celestial dancers, and epic battles. The wall becomes a long, patient story told in stone.',
    origins:
        'Khmer kings commissioned temple complexes that joined royal power to Hindu and Buddhist cosmology. Sculptors were attached to royal workshops and trained in lineages that passed composition and iconography from master to apprentice.',
    signature:
        'The bas-reliefs of Angkor Wat include the Churning of the Ocean of Milk, a sweeping scene of gods and demons pulling a serpent rope around a cosmic mountain.',
    detail:
        'More than a thousand figures appear in a single panel, each face given a distinct expression, headdress, and gesture despite the hardness of the stone.',
    materials:
        'Fine-grained sandstone was floated from quarries near the Kulen Hills, then dressed on site with harder stone tools and abrasive sand.',
    technique:
        'Artists cut the background back only a few centimetres to leave figures standing in shallow relief, finishing contours with chisels and polishing surfaces before pigment could be applied.',
    community:
        'Pilgrims, priests, and courtiers read the panels during circumambulation, turning a walk around the temple into instruction in myth, kingship, and moral order.',
    meaning:
        'The reliefs mapped the universe: mountains, oceans, heavens, and the king’s duty to maintain balance between them. Apsaras and guardians marked the threshold between earthly and sacred space.',
    shift:
        'After the fifteenth century the court moved south, and forest slowly claimed many temples. Rediscovery by nineteenth-century travellers and later archaeological surveys brought the carvings back to worldwide attention.',
    today:
        'Cambodian conservators battle monsoon water, salt, and erosion while local artisans continue to study the same motifs in stone and wood carving.',
    quote:
        'At Angkor, a wall is not a boundary; it is an open book carved for anyone willing to walk its length.',
    pictures: [
      _Pic(HeritageArtworkStyle.relief, 'Angkor Wat gallery relief',
          'Procession of gods and guardians carved in sandstone at Angkor Wat'),
      _Pic(HeritageArtworkStyle.relief, 'Apsara detail',
          'Close detail of a celestial dancer’s headdress and poised hands', 1),
      _Pic(HeritageArtworkStyle.stoneWall, 'Sandstone masonry',
          'Dressed sandstone blocks and carved lintel framing the gallery', 2),
      _Pic(HeritageArtworkStyle.landscape, 'Angkor temple setting',
          'Temple galleries set among the trees of the Siem Reap plains', 1),
    ],
  ),
  'Alhambra Geometric Tilework': ChapterManuscript(
    genre: ManuscriptGenre.monument,
    place: 'Granada, Al-Andalus, southern Spain',
    period: '13th and 14th centuries, Nasrid dynasty',
    opening:
        'In the palaces of the Alhambra, geometry seems to dissolve solid walls. Stars, interlacing bands, and muqarnas niches cover surfaces so completely that the eye keeps finding new patterns inside old ones.',
    origins:
        'Nasrid rulers built the Alhambra as both fortress and palace, summoning architects and craftsmen from across Al-Andalus and North Africa to express refinement through surface, light, and proportion.',
    signature:
        'The Court of the Lions and the Hall of the Two Sisters display star polygons whose repeating tessellation can be extended endlessly in the imagination.',
    detail:
        'Thin glazed tiles called zellij are cut by hand into dozens of shapes and fitted so tightly that the grout lines almost vanish into the design.',
    materials:
        'Artisans used glazed earthenware in cobalt, turquoise, honey, and white, alongside carved stucco and cedar ceilings inlaid with small pieces of wood.',
    technique:
        'A master first laid out the underlying star grid, then cut individual tile pieces with a hammer and chisel. Calligraphic bands were built from the same geometric discipline, turning script into ornament.',
    community:
        'Royal audiences, poets, and musicians gathered in these courts, where fountains divided the rooms and reflected the tilework across thin films of moving water.',
    meaning:
        'Repeating pattern suggested the infinite order of creation, while light shifting through pierced screens made fixed stone feel alive and changeable through the day.',
    shift:
        'After 1492 the complex passed into Castilian hands; parts were altered or neglected, yet its palaces were never fully erased, and Romantic-era visitors began recording the craft in detail.',
    today:
        'Restoration workshops in Granada and Fez still train tile-cutters in the old methods, and the Alhambra receives millions of visitors who study its patterns as a global reference.',
    quote:
        'Where the wall refuses to end, the mind is invited to keep travelling.',
    pictures: [
      _Pic(HeritageArtworkStyle.tilework, 'Zellij star tessellation',
          'Interlacing zellij stars and glazed bands from the Nasrid palaces'),
      _Pic(HeritageArtworkStyle.tilework, 'Hand-cut tile detail',
          'Close view of individually cut glazed pieces and fine grout lines', 1),
      _Pic(HeritageArtworkStyle.relief, 'Carved stucco muqarnas',
          'Honeycomb muqarnas and carved stucco framing the tiled walls', 2),
      _Pic(HeritageArtworkStyle.festival, 'Court of the Lions',
          'Fountain courts where water reflects the geometric surface', 1),
    ],
  ),
  'Great Zimbabwe Stone Walls': ChapterManuscript(
    genre: ManuscriptGenre.monument,
    place: 'Masvingo, southern Zimbabwe',
    period: 'c. 11th to 15th centuries',
    opening:
        'Rising from a granite hillside, the curved dry-stone walls of Great Zimbabwe are built without a single drop of mortar. Their smooth granite courses curve around a hill complex and a vast enclosed court that once anchored a wealthy trading city.',
    origins:
        'Growing out of earlier farming and cattle-keeping communities, the city became a centre of gold, ivory, and Indian Ocean commerce, linking the interior of southern Africa to Swahili coast merchants.',
    signature:
        'The Great Enclosure’s elliptical wall stands about eleven metres high and runs roughly two hundred and fifty metres around, with a narrow conical tower inside it.',
    detail:
        'A herringbone chevron band runs along the top of the outer wall, and a carefully fitted entrance passage guides visitors through a deliberate change of light and sound.',
    materials:
        'Builders split local granite into blocks along natural seams, then trimmed and selected stones by size so that each course sat steadily on the one below.',
    technique:
        'Dry-stone masons relied on gravity, friction, and subtle tapering rather than cement. Interior walls were sometimes bonded with timber or clay, but the great outer faces stand entirely by balance.',
    community:
        'The complex held royal residences, meeting spaces, and ritual areas. Archaeological finds of glass beads, Chinese porcelain, and goldworking tools attest to a cosmopolitan, industrious population.',
    meaning:
        'Cattle, ancestry, and control of trade were woven into the architecture; the stone enclosures expressed both the authority of the ruling lineage and the skill of free masons.',
    shift:
        'Colonial officials once dismissed the ruins as the work of outsiders, an assumption overturned by excavation and by the living memory and traditions of Shona communities.',
    today:
        'Zimbabwean archaeologists, stonemasons, and heritage guides care for the site, and its imagery has become a national emblem of African architectural achievement.',
    quote:
        'Stone laid without mortar still holds a city’s memory together across six centuries.',
    pictures: [
      _Pic(HeritageArtworkStyle.stoneWall, 'Great Enclosure wall',
          'Curved dry-stone granite wall of the Great Enclosure'),
      _Pic(HeritageArtworkStyle.stoneWall, 'Chevron stone course',
          'Herringbone chevron pattern crowning the outer wall', 1),
      _Pic(HeritageArtworkStyle.cliff, 'Hill complex',
          'Granite boulders incorporated into the hill settlement', 2),
      _Pic(HeritageArtworkStyle.landscape, 'Zimbabwe highveld',
          'The granite landscape surrounding the ancient trading city', 1),
    ],
  ),
  'Kyoto Timber Joinery': ChapterManuscript(
    genre: ManuscriptGenre.monument,
    place: 'Kyoto, Japan',
    period: 'Heian period onward, with surviving masterworks from the 16th century',
    opening:
        'Kyoto’s temples, tea houses, and machiya townhouses are joined rather than nailed. Timber members interlock through cuts shaped so precisely that a wooden structure can flex in an earthquake and settle back into place.',
    origins:
        'Japanese carpenters developed joinery suited to a damp, seismic archipelago, combining imported continental techniques with local cypress and cedar. Guild-like lineages passed geometry through pattern books and hands-on apprenticeship.',
    signature:
        'The kigumi system uses interlocking mortises, tenons, and wedge keys; at its most intricate, a three-way joint locks three beams together with no metal fastener at all.',
    detail:
        'A carpenter reads the grain and moisture of each timber before cutting, because a joint that is too tight will split in summer humidity and one too loose will rack in a tremor.',
    materials:
        'Hinoki cypress, sugi cedar, and keyaki elm are chosen for straight grain, resilience, and the way they age to a silver patina under rain and sun.',
    technique:
        'After marking with a sumitsubo ink line, the miyadaiku temple carpenter cuts shoulders and cheeks with chisels and saws, tests the fit dry, and only then drives wooden wedges to lock the assembly.',
    community:
        'Master carpenters work with roofers, plasterers, and gardeners; a temple or tea room is a collective composition in which the frame, the eaves, and the view through a window are planned together.',
    meaning:
        'Repair is built into the philosophy: components can be disassembled and replaced, so a building is never finished but maintained across generations.',
    shift:
        'Modern steel and concrete changed urban construction after the Meiji era, yet the earthquake performance of traditional frames drew renewed respect in the twentieth century.',
    today:
        'Apprentices still train in Kyoto workshops, and timber joinery is applied in contemporary architecture, museum restoration, and even exploratory wooden satellite designs.',
    quote:
        'A well-cut joint lets wood bend with the earth instead of arguing against it.',
    pictures: [
      _Pic(HeritageArtworkStyle.timber, 'Interlocking kigumi joint',
          'Wooden mortise-and-tenon joinery locking beams without nails'),
      _Pic(HeritageArtworkStyle.timber, 'Carpenter’s chisel work',
          'Hand-cut timber shoulders and wooden wedge keys', 1),
      _Pic(HeritageArtworkStyle.tilework, 'Temple eaves pattern',
          'Repeating rafter ends and eave geometry above a Kyoto hall', 2),
      _Pic(HeritageArtworkStyle.landscape, 'Kyoto temple pavilion',
          'Timber pavilion and garden framed by seasonal foliage', 1),
    ],
  ),
  'Petra Rock-Cut Facades': ChapterManuscript(
    genre: ManuscriptGenre.monument,
    place: 'Wadi Musa, southern Jordan',
    period: '1st century BCE to 2nd century CE, Nabataean kingdom',
    opening:
        'After a narrow walk through the Siq, a cleft in rose-red sandstone, the Treasury of Petra appears suddenly in the rock face. It is not a building stacked up from the ground but a facade carved inward from the cliff itself.',
    origins:
        'The Nabataeans controlled incense and spice routes between Arabia, Egypt, and the Mediterranean. Their capital at Petra combined a secure canyon setting with ingenious water channels that made a desert city flourish.',
    signature:
        'Al-Khazneh, the Treasury, rises nearly forty metres with Hellenistic columns, pediments, and a central tholos cut directly into the sandstone cliff.',
    detail:
        'The rock shifts from pink to ochre and crimson with iron and manganese deposits, so the carved facade changes colour with the hour and the weather.',
    materials:
        'Everything was cut from local sandstone using iron chisels, picks, and abrasive polishing; cisterns, dams, and terracotta pipes captured flash floods for year-round use.',
    technique:
        'Sculptors worked downward from a traced design bared on the cliff face, carving reliefs into the living rock and smoothing broad surfaces with sandstone rubbing stones.',
    community:
        'Caravan merchants, officials, and pilgrims passed through a city of rock-cut tombs, broad colonnaded streets, a theatre, and temples that served a diverse trading population.',
    meaning:
        'Facades blended Nabataean, Greek, Egyptian, and Mesopotamian motifs, announcing a culture at ease with many neighbours while tombs honoured family lineages.',
    shift:
        'Earthquakes, shifting trade routes, and gradual abandonment left Petra to the desert until nineteenth-century travellers and later excavations documented it anew.',
    today:
        'Jordanian guides and conservationists manage visitor traffic, protect the fragile sandstone from salt and erosion, and train local craftspeople in traditional stonework.',
    quote:
        'Petra reminds us that a city can be subtracted from a mountain rather than built upon it.',
    pictures: [
      _Pic(HeritageArtworkStyle.cliff, 'Al-Khazneh facade',
          'Rose sandstone facade of the Treasury carved into the cliff'),
      _Pic(HeritageArtworkStyle.relief, 'Carved pediment detail',
          'Classical columns, urn, and relief carved directly from living rock', 1),
      _Pic(HeritageArtworkStyle.stoneWall, 'Sandstone strata',
          'Layered iron-rich sandstone bands colouring the canyon walls', 2),
      _Pic(HeritageArtworkStyle.caravan, 'Incense caravan',
          'Nabataean caravans that once carried frankincense through Wadi Musa', 1),
    ],
  ),
  'Kanchipuram Silk & Zari': ChapterManuscript(
    genre: ManuscriptGenre.craft,
    place: 'Kanchipuram, Tamil Nadu, southern India',
    period: 'Tradition documented from at least the 12th century',
    opening:
        'A Kanchipuram silk sari announces itself before a word is spoken: the body is luminous mulberry silk, and the border and pallu are woven in gold zari that catches the light with every fold.',
    origins:
        'Temple towns of the Chola and later Vijayanagara periods supported specialist weaver communities whose cloth was offered to deities, given at weddings, and traded across South Asia.',
    signature:
        'The korvai technique joins the border and body with a separate three-shuttle interlock so the two sections are physically locked together rather than merely sewn or overlapped.',
    detail:
        'Traditional designs quote temple architecture, lotus reservoirs, peacocks, and the woven borders of consecrated cloth, with a contrasting border colour chosen to frame the body.',
    materials:
        'Weavers twist two or three strong mulberry silk filaments together for the warp, and weave real silver thread plated with gold for zari, alongside brightly dyed silk in the weft.',
    technique:
        'A master weaver and an assistant work at a pit loom, throwing the body shuttle while a third shuttle interlocks the border yarn at the exact pick where colour changes.',
    community:
        'Saris are central to temple ritual, weddings, and family ceremony; particular motifs and colour combinations carry the identity of a lineage or a festival.',
    meaning:
        'Gold symbolises prosperity and auspiciousness, and the auspicious border is read as a protective frame around the wearer, much like the enclosure of a sanctuary.',
    shift:
        'Power looms and imitation metallic yarns entered the market in the twentieth century, challenging handloom prices while prompting geographical-indication protection for authentic Kanchipuram weaving.',
    today:
        'Cooperative societies and master families in Kanchipuram continue to train apprentices, document natural-dye recipes, and weave both ceremonial classics and contemporary designs.',
    quote:
        'Three shuttles meet at the border, and a whole ritual of colour is locked into cloth.',
    pictures: [
      _Pic(HeritageArtworkStyle.silk, 'Kanchipuram silk sari',
          'Luminous mulberry silk body framed by a gold zari border'),
      _Pic(HeritageArtworkStyle.silk, 'Three-shuttle korvai',
          'Interlocked border joins and zari weft seen in close detail', 1),
      _Pic(HeritageArtworkStyle.relief, 'Temple motif pallu',
          'Temple-gopuram and lotus motifs drawn from Kanchipuram architecture', 2),
      _Pic(HeritageArtworkStyle.festival, 'Wedding silk',
          'Ceremonial silk worn during temple and family celebrations', 1),
    ],
  ),
  'Kente Cloth Symbolism': ChapterManuscript(
    genre: ManuscriptGenre.craft,
    place: 'Bonwire and surrounding Ashanti towns, Ghana',
    period: 'Developed from at least the 17th century',
    opening:
        'Kente is woven in long, narrow strips that are stitched edge to edge into a glowing field of blocks, checks, and zigzags. Every woven pattern carries a name and a proverb, so a cloth can speak before its wearer does.',
    origins:
        'Ashanti weavers refined strip weaving after adopting narrow looms and silk yarns obtained through trade, transforming an established West African textile craft into a royal art of statement and ceremony.',
    signature:
        'The colourful Adwinasa pattern packs many named motifs into one cloth, while gold and black strips evoke royal wealth, maturity, and spiritual gravity.',
    detail:
        'Weavers create geometric blocks by passing the weft over carefully counted warp threads, then folding or cutting the strips so small triangles and chevrons appear across the finished cloth.',
    materials:
        'Originally rayon and imported silk were unravelled and rewoven alongside hand-spun cotton; today bright rayon and cotton threads produce the characteristic sheen.',
    technique:
        'The weaver works on a double-heddle narrow loom tied between two posts, using a shuttle and a sword-like beater to pack each pick tight while counting thread groups from memory.',
    community:
        'Kente is draped for chiefly ceremonies, graduations, weddings, and church celebrations; specific patterns are chosen to honour the occasion and the dignity of the wearer.',
    meaning:
        'Colours carry layered meanings: gold for wealth and royalty, green for growth, blue for peace, red for sacrifice, and black for maturity and the ancestors.',
    shift:
        'As Ghanaian communities spread across the world, kente became both a ceremonial textile and a widely recognised emblem of African heritage and pride.',
    today:
        'Bonwire weaving guilds pass patterns to apprentices, while contemporary designers reinterpret the strip geometry in fashion, upholstery, and public art.',
    quote:
        'A kente pattern is a proverb you can wrap around your shoulders.',
    pictures: [
      _Pic(HeritageArtworkStyle.kente, 'Woven kente strips',
          'Stitched narrow strips of gold, green, red, and black kente'),
      _Pic(HeritageArtworkStyle.kente, 'Adwinasa motif detail',
          'Counted warp blocks and chevron geometry in a named kente pattern', 1),
      _Pic(HeritageArtworkStyle.relief, 'Ashanti symbolic emblem',
          'Symbolic motifs echoed in Ashanti carved and woven design', 2),
      _Pic(HeritageArtworkStyle.festival, 'Ceremonial cloth',
          'Kente draped for a ceremonial gathering and celebration', 1),
    ],
  ),
  'Andean Backstrap Weaving': ChapterManuscript(
    genre: ManuscriptGenre.craft,
    place: 'Peruvian and Bolivian highlands, Andes',
    period: 'Rooted in pre-Columbian textile traditions, continuing today',
    opening:
        'An Andean backstrap loom needs no heavy frame: one end is tied to a post or tree, and the other to a belt around the weaver’s hips. By leaning forward and back, the weaver controls the tension of the warp with her own body.',
    origins:
        'Textiles in the Andes long preceded European contact, serving as tribute, offerings, clothing, and a visual language of identity for communities from the high valleys to the coast.',
    signature:
        'A polychrome woven belt or chumpi carries tiny figural bands of condors, mountains, step frets, and paired dancers, readable as emblems of family and place.',
    detail:
        'The weaver can change the width and tension of a design simply by shifting posture, making the loom a portable instrument tuned to the rhythm of the body.',
    materials:
        'Hand-spun alpaca, llama, vicuña, and cotton are dyed with cochineal, indigo, q’illimsa moss, walnut hulls, and other local plants and minerals.',
    technique:
        'Using a continuous weft, pick-up sticks, and a weaving sword, the artisan lifts selected warp threads to build motifs directly in the cloth without drawing a pattern on paper.',
    community:
        'Weaving accompanies travel, market days, and communal work; belts, shawls, and ponchos mark a person’s community, marital status, and ceremonial role.',
    meaning:
        'Geometric step motifs echo terraced mountains and water channels, while paired figures express reciprocity and balance between families and between people and the land.',
    shift:
        'Colonial tribute, commercial yarns, and school schedules disrupted transmission, yet community weavers’ associations and museum collaborations have sustained teaching.',
    today:
        'Quechua and Aymara weaving cooperatives sell directly to collectors and teach young weavers, keeping natural dye knowledge and portable loom techniques alive.',
    quote:
        'The loom is tied to the weaver’s waist, and the pattern is carried in memory and muscle.',
    pictures: [
      _Pic(HeritageArtworkStyle.andean, 'Backstrap loom in use',
          'Backstrap warp stretched between a post and the weaver’s belt'),
      _Pic(HeritageArtworkStyle.andean, 'Chumpi geometric motif',
          'Step frets, condors, and paired figures woven in bright bands', 1),
      _Pic(HeritageArtworkStyle.cliff, 'Andean terraces',
          'Terraced mountain slopes echoed in woven step patterns', 2),
      _Pic(HeritageArtworkStyle.festival, 'Ceremonial poncho',
          'Community colours worn during a highland festival', 1),
    ],
  ),
  'Japanese Indigo & Shibori': ChapterManuscript(
    genre: ManuscriptGenre.craft,
    place: 'Tokushima and Arimatsu, Japan',
    period: 'Centuries-old craft, flourishing in the Edo period',
    opening:
        'A vat of fermenting indigo is a living thing. Leaf paste, lye, and warmth coax a deep blue liquor that turns cloth from pale green to midnight blue each time it is dipped and exposed to air.',
    origins:
        'Indigo cultivation spread through Japan as a practical dye for work clothes, later developing into refined resist-dyeing traditions associated with Tokushima’s aizome and Arimatsu’s shibori.',
    signature:
        'Arimatsu shibori produces crisp white honeycomb, spiderweb, and wave patterns by stitching, binding, or folding cloth before dyeing so selected areas resist the blue.',
    detail:
        'A single dipped cloth may pass through the vat twenty or thirty times, each brief immersion deepening the colour while the tied folds preserve fine white lines.',
    materials:
        'Fermented indigo leaves from the Polygonum plant, wooden vats, rice bran or wheat bran, and slaked lime create the reduction bath; cotton, hemp, and silk serve as the cloth.',
    technique:
        'Artisans bind or stitch the fabric with tight threads, immerse it gently to avoid introducing oxygen into the vat, then lift it out so the dye oxidises slowly in the air.',
    community:
        'Because indigo resists insects and hides wear, dyed cotton became the fabric of farmers, fishers, and merchants; patterned shibori later dressed townswomen and festival garments.',
    meaning:
        'The blue was associated with purity, calm, and protection; disciplined repeated dipping came to symbolise patience and the beauty of disciplined craft.',
    shift:
        'Synthetic aniline blue and industrial printing displaced natural vats in the twentieth century, reducing the number of working dyehouses to a dedicated few.',
    today:
        'Dyers in Tokushima and Arimatsu maintain living fermentation vats, run workshops, and collaborate with fashion houses and museums to pass on binding techniques.',
    quote:
        'Indigo darkens in the air, and patience is the only brush the dyer owns.',
    pictures: [
      _Pic(HeritageArtworkStyle.indigo, 'Indigo fermentation vat',
          'Deep blue indigo liquor and freshly dipped cotton cloth'),
      _Pic(HeritageArtworkStyle.indigo, 'Bound shibori resist',
          'Stitched and bound folds creating crisp white shibori patterns', 1),
      _Pic(HeritageArtworkStyle.tilework, 'Asanoha hemp-leaf motif',
          'Geometric hemp-leaf pattern recurring in indigo textiles', 2),
      _Pic(HeritageArtworkStyle.festival, 'Indigo festival fabric',
          'Indigo-dyed cloth worn in local matsuri celebrations', 1),
    ],
  ),
  'Persian Carpet Medallions': ChapterManuscript(
    genre: ManuscriptGenre.craft,
    place: 'Isfahan, Tabriz, and Shiraz, Iran',
    period: 'Flourishing from the 15th to 17th centuries, with continuing workshop traditions',
    opening:
        'A Persian carpet is a garden you can roll up. Symmetrical borders frame a central medallion, while vines, cypresses, and blossoms fill the field with an order that feels both mathematical and alive.',
    origins:
        'Safavid royal workshops in Isfahan drew together master designers, dyers, and weavers to produce carpets for palaces, mosques, and diplomatic gifts, building on centuries of Iranian weaving.',
    signature:
        'The central medallion of an Isfahan carpet often takes the form of a lobed sunburst or floral star, balanced by quarter-medallions in the corners so the design extends beyond the frame.',
    detail:
        'A fine wool carpet may hold more than five hundred knots per square inch, each tied by hand so the pattern can follow diagonal curves rather than only straight grid lines.',
    materials:
        'Knotted wool piles are paired with cotton or silk warps; natural dyes from madder root, indigo, walnut hull, pomegranate rind, and saffron yield luminous, long-lasting colour.',
    technique:
        'A designer marks a scaled cartoon on graph paper; two weavers sit at the upright loom, one tying knots from the cartoon and the other trimming the pile and packing the row with a heavy comb.',
    community:
        'Carpets serve as prayer surfaces, floor coverings in homes and assemblies, and treasured family heirlooms whose motifs are read by anyone who knows the vocabulary of garden and paradise.',
    meaning:
        'The enclosed garden evokes paradise on earth; cypress trees signify endurance, lotuses renewal, and the symmetric medallion draws the eye toward a single centre of harmony.',
    shift:
        'European manufactories copied Persian designs from the nineteenth century, while chemical dyes and reduced knot counts altered parts of the commercial market.',
    today:
        'Master workshops in Tabriz and Isfahan still weave silk and fine wool pieces, and restoration ateliers teach the careful re-knotting of damaged antique carpets.',
    quote:
        'Every knot holds a small piece of a garden designed to outlast its makers.',
    pictures: [
      _Pic(HeritageArtworkStyle.carpet, 'Central medallion',
          'Lobed floral medallion and quarter-medallions of an Isfahan carpet'),
      _Pic(HeritageArtworkStyle.carpet, 'Knotted floral border',
          'Fine knotted vine scroll and blossom border in madder and indigo', 1),
      _Pic(HeritageArtworkStyle.tilework, 'Garden geometry',
          'Symmetry and garden geometry shared with tiled courtyard pavements', 2),
      _Pic(HeritageArtworkStyle.manuscript, 'Design cartoon',
          'Graph-paper cartoon guiding the weaver’s hand-knotted pattern', 1),
    ],
  ),
  'Carnatic Ragas & Mood': ChapterManuscript(
    genre: ManuscriptGenre.performance,
    place: 'Chennai, Tamil Nadu, and the courts of South India',
    period: 'Rooted in ancient melodic theory, codified in the 18th and 19th centuries',
    opening:
        'A Carnatic raga is more than a scale: it is a melodic personality with chosen arcs, characteristic phrases, and an emotional climate that a musician reveals gradually through improvisation.',
    origins:
        'Temple music, court patronage, and the Trinity of composers — Tyagaraja, Muthuswamy Dikshitar, and Syama Sastri — shaped the concert repertoire that is still performed today.',
    signature:
        'Raga Yaman or Kalyani ascends with a bright, expansive lift, while Bhairavi or Todi turns inward with oscillation and a weighted, devotional gravity.',
    detail:
        'A single note may be approached from below with a gentle gamaka oscillation, so the same pitch carries different colour depending on the phrase around it.',
    materials:
        'The ensemble centres on voice or violin, supported by the mridangam double-headed drum, ghatam clay pot, kanjira frame drum, and the steady drone of the tambura.',
    technique:
        'A performance moves from a slow, unmetred alapana that sketches the raga, through composed kritis, to brisk swara kalpana and a rhythmic exchange called thani avartanam.',
    community:
        'Concerts in temple halls and the annual Madras Music Season bring together dancers, accompanists, students, and listeners who follow subtle melodic nuance with intense attention.',
    meaning:
        'Ragas are associated with times of day, seasons, and devotional moods; the discipline of improvisation within a framework mirrors a larger conversation between freedom and order.',
    shift:
        'The decline of princely courts shifted patronage to public halls, recordings, and music academies, widening access while changing how lessons and concerts were organised.',
    today:
        'Sabha concerts, university departments, and global festivals sustain the tradition, and young violinists and vocalists learn hundreds of compositions by heart.',
    quote:
        'The raga is not a ladder of notes but a landscape the musician learns to walk through.',
    pictures: [
      _Pic(HeritageArtworkStyle.raga, 'Raga performance',
          'Vocalist and violinist unfolding a raga before a tambura drone'),
      _Pic(HeritageArtworkStyle.raga, 'Gamaka ornament detail',
          'Oscillating melodic phrase and tonal colour within a single note', 1),
      _Pic(HeritageArtworkStyle.kora, 'Mridangam rhythm',
          'Mridangam and ghatam sustaining the rhythmic cycle', 2),
      _Pic(HeritageArtworkStyle.festival, 'Music season hall',
          'A packed concert hall during the annual music season', 1),
    ],
  ),
  'West African Griots': ChapterManuscript(
    genre: ManuscriptGenre.performance,
    place: 'Mali, Senegal, Guinea, and The Gambia',
    period: 'Centuries-old oral lineages, especially associated with the Manding world',
    opening:
        'A griot is a keeper of memory. With a twenty-one-string kora across the lap, a singer can recite genealogies, epic histories, and praise poetry that link a family to the great empires of the past.',
    origins:
        'In Manding societies, jeli families specialised in recording history, mediating disputes, and praising rulers and patrons; their art was transmitted within families and through long apprenticeship.',
    signature:
        'The Epic of Sundiata, telling of the founder of the Mali Empire, is carried in performances that combine spoken narrative, praise names, and interwoven kora melodies.',
    detail:
        'The kora’s calabash resonator is covered with cowhide, and its strings are tuned to interlocking patterns that let the musician accompany a story without drowning out the voice.',
    materials:
        'Instruments include the kora, the ngoni lute, balafon xylophone, and hand drums; the voice remains the central vessel of history and praise.',
    technique:
        'A griot memorises long narratives in performance rather than on the page, using repeated epithets, call-and-response, and melodic signposts to hold a crowd through an entire evening.',
    community:
        'Griots attend naming ceremonies, weddings, and festivals, and their praise songs can honour, advise, or gently restrain the powerful through the force of remembered example.',
    meaning:
        'Because history is living speech, the past stays answerable to the present; a name spoken in praise carries moral obligation as well as fame.',
    shift:
        'Colonial boundaries, radio, and migration changed how griots travelled and earned a living, while recording studios carried their voices far beyond the savanna.',
    today:
        'Contemporary kora players and storytellers perform worldwide, teaching apprentices and collaborating with orchestras while keeping family praise traditions intact.',
    quote:
        'Where an archive keeps paper, the griot keeps a voice that can answer back.',
    pictures: [
      _Pic(HeritageArtworkStyle.kora, 'Kora and griot singer',
          'Griot playing the twenty-one-string kora while singing praise history'),
      _Pic(HeritageArtworkStyle.kora, 'Calabash resonator detail',
          'Cowhide-covered calabash and bridge of the kora', 1),
      _Pic(HeritageArtworkStyle.fables, 'Sundiata epic',
          'Story cycles and praise names carried through spoken performance', 2),
      _Pic(HeritageArtworkStyle.festival, 'Ceremonial gathering',
          'Griots performing at a family or community celebration', 1),
    ],
  ),
  'Javanese Gamelan Bronze': ChapterManuscript(
    genre: ManuscriptGenre.performance,
    place: 'Yogyakarta and Surakarta, central Java, Indonesia',
    period: 'Rooted in court traditions of the 8th century onward',
    opening:
        'A gamelan ensemble sounds like light breaking over water. Bronze gongs, metallophones, and kettle drums interlock in repeating cycles that can last for hours, guiding dance, shadow theatre, and ceremony.',
    origins:
        'Developed in the royal courts of central Java, gamelan was refined alongside wayang kulit shadow theatre and court etiquette, with sets believed to carry the spiritual presence of their makers.',
    signature:
        'A complete set pairs two related tunings, slendro and pelog, so a single gong ageng — a vast hanging gong — can anchor an entire colotomic cycle of smaller gongs.',
    detail:
        'Bronze keys are suspended over resonating troughs and struck with padded mallets; the largest gong’s long decay is felt in the chest as much as heard in the ears.',
    materials:
        'Smiths cast bronze from copper and tin, then hammer, file, and tune each key and gong by ear so that paired instruments beat gently against one another.',
    technique:
        'Musicians read a skeletal notation called ladrang or keep the structure in memory, listening across the ensemble to mark the gong ageng while elaborating in the spaces between.',
    community:
        'Gamelan accompanies wayang performances, royal ceremonies, weddings, and temple festivals; players learn in community groups where status and age shape seating and instrument choice.',
    meaning:
        'Interlocking parts model social harmony: each musician has a modest role, and the gong marks a shared centre to which all voices return.',
    shift:
        'Court reductions after independence and the rise of popular music narrowed patronage, yet conservatories, villages, and diaspora ensembles kept many sets in active use.',
    today:
        'Javanese workshops still cast and tune bronze gamelan, while composers and dancers collaborate across continents without losing the discipline of the gong cycle.',
    quote:
        'No single instrument leads the gamelan; the shared gong gathers everyone home.',
    pictures: [
      _Pic(HeritageArtworkStyle.gamelan, 'Gamelan bronze ensemble',
          'Hanging gong ageng and rows of tuned bronze metallophones'),
      _Pic(HeritageArtworkStyle.gamelan, 'Bronze key and mallet',
          'Hammered bronze key suspended above its resonator', 1),
      _Pic(HeritageArtworkStyle.raga, 'Interlocking cycles',
          'Layered rhythmic cycles converging on the great gong', 2),
      _Pic(HeritageArtworkStyle.festival, 'Wayang ceremony',
          'Gamelan accompanying a shadow-puppet performance', 1),
    ],
  ),
  'Flamenco Compás': ChapterManuscript(
    genre: ManuscriptGenre.performance,
    place: 'Andalusia, southern Spain',
    period: 'Developed from the 18th and 19th centuries',
    opening:
        'Flamenco begins in the body before it reaches the voice. A dancer’s footwork, a singer’s cry, and the sharp geometry of handclaps all meet inside a demanding twelve-beat rhythmic cycle called compás.',
    origins:
        'Born from the crossroads of Romani, Andalusian, Sephardic, and North African traditions, flamenco grew in the taverns, patios, and family gatherings of southern Spain.',
    signature:
        'The soleá and bulerías share a twelve-beat accent pattern that places emphasis on beats three, six, eight, ten, and twelve, giving the dance its driving, off-balance tension.',
    detail:
        'A dancer’s zapateado footwork builds a percussive dialogue with the guitarist’s rasgueado strums, while palmas claps lock the accents for everyone in the room.',
    materials:
        'The classic trio is cante (song), toque (guitar), and baile (dance), joined by palmas, castanets, and sometimes a hand drum; the body itself is the chief percussion instrument.',
    technique:
        'Singers hold long melismatic phrases over a strict compás, and guitarists answer with quick runs and rasgueados, leaving deliberate silences that intensify the next entrance.',
    community:
        'In a peña or family celebration, flamenco is participatory: spectators encourage with jaleo shouts, and elders judge the authenticity of a phrase as closely as its virtuosity.',
    meaning:
        'The art is often described as a vessel for duende — a sudden, unsummoned intensity of feeling that arises when discipline and vulnerability meet.',
    shift:
        'Theatre stages and international festivals in the twentieth century brought flamenco to global audiences, prompting debate over commercial spectacle versus intimate tradition.',
    today:
        'Andalusian academies, peñas, and young performers preserve the old palos while creating new choreography and collaborations with jazz and contemporary dance.',
    quote:
        'The compás is a circle of twelve beats, and feeling is what makes it breathe.',
    pictures: [
      _Pic(HeritageArtworkStyle.flamenco, 'Flamenco dancer',
          'Dancer’s arching arms and zapateado footwork inside the compás'),
      _Pic(HeritageArtworkStyle.flamenco, 'Palmas and guitar detail',
          'Handclaps and rasgueado guitar strings marking the twelve-beat accents', 1),
      _Pic(HeritageArtworkStyle.tilework, 'Andalusian patio',
          'Tiled courtyard and arches of the Andalusian gathering place', 2),
      _Pic(HeritageArtworkStyle.festival, 'Peña celebration',
          'Singers, guitarists, and dancers sharing an evening peña', 1),
    ],
  ),
  'Noh Theatre Masks': ChapterManuscript(
    genre: ManuscriptGenre.performance,
    place: 'Kyoto and Nara, Japan',
    period: '14th century onward, Muromachi period and after',
    opening:
        'A Noh mask is carved with such restraint that a tilt of a few millimetres changes its entire expression. Turned slightly downward it hides sorrow; lifted toward the light, the same wooden face seems to smile.',
    origins:
        'Zeami Motokiyo and his contemporaries shaped Noh from earlier shrine and court entertainments into a disciplined art of restrained movement, poetry, and masked presence.',
    signature:
        'Masks such as the young woman, the old man, and the demon are worn by the principal actor, while supporting actors and chorus often perform without masks.',
    detail:
        'Carvers leave the eyes only faintly pierced, so light and shadow fall across the polished cypress surface and produce a shifting emotional life.',
    materials:
        'Hinoki cypress is carved, polished, primed with gofun made from crushed oyster shell, and finished with mineral pigments and delicate ink lines for hair and brows.',
    technique:
        'An actor studies how each mask catches light from the stage lanterns, learning to control angle and stillness so that a single nod can suggest grief, recognition, or release.',
    community:
        'Performances are presented on a bare wooden stage with a painted pine backdrop, accompanied by flute, drums, and a chanting chorus drawn from hereditary schools.',
    meaning:
        'The mask is not a disguise but a vessel: by effacing individual features, it allows universal human feeling — grief, longing, compassion — to become visible.',
    shift:
        'After centuries of hereditary transmission, post-war reforms opened training to outsiders and tours brought Noh to international theatres.',
    today:
        'Noh schools in Tokyo, Kyoto, and Osaka maintain monthly performances, mask-carving workshops, and university programmes that introduce new audiences to the slow art of yūgen.',
    quote:
        'A Noh mask does not show one feeling; it waits for the actor’s angle to choose.',
    pictures: [
      _Pic(HeritageArtworkStyle.noh, 'Noh mask',
          'Pale gofun-finished cypress mask with faintly pierced eyes'),
      _Pic(HeritageArtworkStyle.noh, 'Mask angle and light',
          'The same carved face shifting expression with a slight turn', 1),
      _Pic(HeritageArtworkStyle.timber, 'Cypress carving',
          'Hinoki wood grain and oyster-shell gofun preparation', 2),
      _Pic(HeritageArtworkStyle.festival, 'Noh stage',
          'Bare wooden Noh stage with painted pine and musicians', 1),
    ],
  ),
  'Panchatantra Fables': ChapterManuscript(
    genre: ManuscriptGenre.story,
    place: 'Ancient India, later carried across Asia and Europe',
    period: 'Compiled roughly between the 3rd century BCE and 6th century CE',
    opening:
        'In the Panchatantra, jackals, monkeys, lions, and turtles argue, scheme, and learn like courtiers. Each animal tale ends with a practical maxim about friendship, prudence, or the danger of trusting flattery.',
    origins:
        'Tradition attributes the collection to the scholar Vishnusharma, who composed the stories as instruction for young princes; the frame narrative links five books of interconnected tales.',
    signature:
        'Stories such as the lion and the clever rabbit, or the tortoise who flies by holding a stick in two birds’ beaks, turn a surprising twist into a memorable lesson in statecraft.',
    detail:
        'The tales are nested: one character tells a story to make a point, which prompts another story, so a single sitting can open into a lattice of examples.',
    materials:
        'Originally composed in Sanskrit, the collection travelled through Pahlavi, Arabic, Persian, Tibetan, Greek, Latin, and modern vernaculars, changing detail while keeping its narrative logic.',
    technique:
        'Storytellers use a framing device, vivid animal Types, and a closing verse that states the moral, making each episode easy to remember and retell aloud.',
    community:
        'The fables were read in courts, taught in schools, and carried by merchants and pilgrims; the famous story of the three rogues and the Brahmin even shaped the plot of the Thousand and One Nights.',
    meaning:
        'Rather than abstract virtue, the tales prize clear-eyed wisdom: knowing whom to trust, when to act, and how to read the intentions of the powerful.',
    shift:
        'Translation into Arabic as Kalila wa Dimna and later into European languages made the Panchatantra one of the most widely transmitted story collections in world history.',
    today:
        'Illustrated editions, school retellings, and animated adaptations continue to introduce its clever animals to new generations.',
    quote:
        'A clever tale can teach a lesson that a commandment never manages to make memorable.',
    pictures: [
      _Pic(HeritageArtworkStyle.fables, 'Animal fable scene',
          'Clever rabbit and lion from a Panchatantra tale'),
      _Pic(HeritageArtworkStyle.manuscript, 'Illustrated manuscript folio',
          'Nested tales and closing moral verse on a manuscript leaf', 1),
      _Pic(HeritageArtworkStyle.fables, 'Tortoise and birds',
          'The tortoise carried skyward by two birds in a classic fable', 2),
      _Pic(HeritageArtworkStyle.tilework, 'Storytelling border',
          'Decorative border framing an illustrated fable page', 1),
    ],
  ),
  'Celtic Seanchai Tales': ChapterManuscript(
    genre: ManuscriptGenre.story,
    place: 'Ireland and the Scottish Highlands',
    period: 'Oral tradition recorded from the 19th century, with older roots',
    opening:
        'On a winter night, when the fire burned low and the work was done, the seanchai took the room. In a voice pitched between song and conversation, he carried older tales of fairies, saints, wolves, and local families.',
    origins:
        'The seanchai was a recognised bearer of local lore in Gaelic-speaking communities, preserving genealogy, place-names, and the cautionary stories that explained the landscape.',
    signature:
        'Cycles such as the Fenian tales of Fionn mac Cumhaill and the Ulster stories of Cú Chulainn sit alongside intimate local accounts of hill, well, and household.',
    detail:
        'A skilled storyteller did not recite a fixed text; he shaped length, repetition, and dialect for the people present, sometimes inviting an elder to correct a detail.',
    materials:
        'The medium was the voice, helped by the rhythm of the Irish and Scottish Gaelic languages, and later preserved in field recordings and transcribed collections.',
    technique:
        'Repetitive triad phrases, formulaic openings, and musical cadence gave the teller time to remember while holding listeners in a shared, unhurried attention.',
    community:
        'Storytelling belonged to the hearth, the ceilidh house, and the fair; it was a way of passing memory across generations without relying on print.',
    meaning:
        'The tales drew a map of belonging: a certain hill was the dwelling of a fairy host, a certain well was holy, and every family had a story that explained its name.',
    shift:
        'Migration, the decline of Gaelic-speaking communities, and radio and television reduced the everyday setting for hearth storytelling, while folklorists began recording surviving tellers.',
    today:
        'Storytelling festivals, archives of field recordings, and Gaelic immersion schools keep the repertoire and the cadence of the seanchai alive.',
    quote:
        'The story belonged to the room, and every listener helped to keep it true.',
    pictures: [
      _Pic(HeritageArtworkStyle.celtic, 'Hearth storytelling',
          'Seanchai telling tales beside a winter fireside'),
      _Pic(HeritageArtworkStyle.celtic, 'Interlaced knotwork',
          'Celtic spiral and knotwork motifs echoing woven narrative paths', 1),
      _Pic(HeritageArtworkStyle.fables, 'Fenian hero tale',
          'Heroic episodes and woodland encounters from the Fenian cycle', 2),
      _Pic(HeritageArtworkStyle.landscape, 'Highland landscape',
          'Hills and wells that gave local tales their place-names', 1),
    ],
  ),
  'Polynesian Star Chants': ChapterManuscript(
    genre: ManuscriptGenre.story,
    place: 'Hawaiian, Tahitian, Māori, and other Pacific island communities',
    period: 'Transmitted orally across many centuries',
    opening:
        'A star chant is a map sung rather than drawn. Chanted in the dark, its lines name the rising of stars, the direction of swells, and the islands that lie beyond the horizon.',
    origins:
        'Oceanic navigators and poets developed a body of chants that stored environmental knowledge in rhythmic language, making it possible to teach a route across thousands of kilometres of open sea.',
    signature:
        'Chants such as the Hawaiian Kumulipo set out genealogies of creation alongside the movements of the night sky, joining navigation, history, and spirituality in one composition.',
    detail:
        'A navigator memorised the rising point of key stars on the horizon, then used the angle of a swell and the flight of birds to hold course when clouds hid the sky.',
    materials:
        'Voice, drum, and hula movement carried the texts; in some islands, carved sticks, shells, and woven charts supplemented memory without replacing it.',
    technique:
        'Parallel phrasing, repeated place-names, and metrical regularity helped singers retain long sequences accurately while performing them for apprentices.',
    community:
        'Chants were taught in families and on voyaging canoes, and performed at ceremonies to honour ancestors and to reaffirm connections between distant islands.',
    meaning:
        'The sky was a kind of ancestral archive: to name a star was to remember a voyage, a chief, and a relationship between people and ocean.',
    shift:
        'Colonial suppression, missionary influence, and the end of regular long-distance voyaging interrupted transmission, but late twentieth-century cultural revival recovered many texts.',
    today:
        'Voyaging societies such as the Polynesian Voyaging Society sail traditional canoes by star and swell, and language nests teach chants to children again.',
    quote:
        'The horizon is not empty to a people who have sung its stars for a thousand years.',
    pictures: [
      _Pic(HeritageArtworkStyle.stars, 'Star path over the ocean',
          'Rising stars tracing a navigational path above a dark Pacific swell'),
      _Pic(HeritageArtworkStyle.stars, 'Horizon star compass',
          'Named horizon points and star houses used to hold a course', 1),
      _Pic(HeritageArtworkStyle.landscape, 'Island silhouette',
          'A low island appearing at the edge of the horizon', 2),
      _Pic(HeritageArtworkStyle.caravan, 'Voyaging canoe',
          'Double-hulled voyaging canoe carrying navigators and chants', 1),
    ],
  ),
  'Inuit Song Duels': ChapterManuscript(
    genre: ManuscriptGenre.performance,
    place: 'Arctic communities across Canada, Greenland, and Alaska',
    period: 'Long-standing oral tradition documented from the 19th century',
    opening:
        'Disagreement in an Inuit camp could be settled not with a blow but with a song. Two opponents faced one another in a gentle, witty duel, and the gathered community judged whose words carried the sharper balance of truth and humour.',
    origins:
        'In small, interdependent Arctic communities, open conflict threatened everyone’s survival; song duels offered a public, controlled way to ease tension and restore equilibrium.',
    signature:
        'Known as ajajaq in some regions, the duel alternates songs of teasing and self-deprecation, with the audience sometimes joining the chorus to keep the mood from turning cruel.',
    detail:
        'A singer might drum on a frame drum, shift rhythm mid-phrase, or answer an insult with an unexpected compliment, winning approval through composure as much as wit.',
    materials:
        'The voice and a frame drum are the essential instruments; the words are composed extemporaneously or reshaped from remembered songs and local incidents.',
    technique:
        'Competitors take turns answering one another’s accusations in metaphor and playful exaggeration, while onlookers laugh, chorus, and finally signal a winner by acclamation.',
    community:
        'The duel turns private grievance into shared performance, allowing a whole camp to witness the dispute and participate in restoring good feeling.',
    meaning:
        'It values restraint, humour, and social balance: to make an enemy ridiculous without destroying dignity is a higher art than to silence them by force.',
    shift:
        'Settlement, residential schools, and modern legal systems changed how disputes are handled, and the practice became rare in everyday life.',
    today:
        'Arctic cultural centres, festivals, and elders’ programmes document and occasionally restage song duels as a living example of Inuit wit and conflict resolution.',
    quote:
        'A song could settle what a fist would only make worse.',
    pictures: [
      _Pic(HeritageArtworkStyle.inuit, 'Song duel gathering',
          'Two singers facing one another with a frame drum before the community'),
      _Pic(HeritageArtworkStyle.inuit, 'Frame drum and carving',
          'Drum frame and carved bone ornament used in performance', 1),
      _Pic(HeritageArtworkStyle.stars, 'Arctic night sky',
          'The winter sky and snow landscape that shaped the imagery of songs', 2),
      _Pic(HeritageArtworkStyle.fables, 'Witty verse',
          'Playful metaphor and teasing verse passed from singer to singer', 1),
    ],
  ),
  'Caravanserai Nights': ChapterManuscript(
    genre: ManuscriptGenre.story,
    place: 'Anatolia, Persia, Central Asia, and the Silk Roads',
    period: 'Flourishing from the 11th to 16th centuries',
    opening:
        'Behind a heavy arched gate, a caravanserai offered shelter, fodder, tea, and conversation to travellers who had crossed a day’s march of dust or snow. In the courtyard at night, stories travelled as freely as goods.',
    origins:
        'Seljuk, Persian, and Mughal rulers built fortified roadside inns at regular intervals to protect merchants, encourage trade, and bind distant provinces to a shared network.',
    signature:
        'A typical caravanserai is a square court ringed by vaulted rooms, with a raised lecture or prayer platform in the centre and stabling beneath the arcades.',
    detail:
        'A massive portal framed in carved stone announced the building from afar, while small windows and thick walls kept the interior cool by day and warm by night.',
    materials:
        'Cut stone, fired brick, vaulted mud-brick domes, and timber doors formed a sturdy enclosure adapted to desert, steppe, and mountain climates.',
    technique:
        'Builders set vaults and domes on squinch arches to span square bays, leaving a single grand gateway that could be closed against bandits and winter storms.',
    community:
        'Merchants, pilgrims, dervishes, and officials shared tea and bread; a storyteller with a lute or a travelling scholar could find an audience in any courtyard.',
    meaning:
        'The inn embodied hospitality as a civic duty: a stranger under its roof was owed safety and a meal, and the road became a classroom of languages and faiths.',
    shift:
        'Caravan trade declined with the rise of maritime routes and modern roads, and many inns fell into ruin or were reused as warehouses and homes.',
    today:
        'Restored caravanserais in Turkey, Iran, and Uzbekistan host cultural festivals, craft markets, and concerts that recall their cosmopolitan nights.',
    quote:
        'Goods changed hands at the gate, but stories changed hands around the fire.',
    pictures: [
      _Pic(HeritageArtworkStyle.caravan, 'Caravanserai courtyard',
          'Vaulted caravanserai court with merchants, packs, and tea'),
      _Pic(HeritageArtworkStyle.stoneWall, 'Portal and arch detail',
          'Carved stone portal and muqarnas framing the guarded entrance', 1),
      _Pic(HeritageArtworkStyle.caravan, 'Loaded caravan',
          'Camels and pack animals arriving at the roadside inn', 2),
      _Pic(HeritageArtworkStyle.manuscript, 'Traveller’s tale',
          'Painted manuscript scene of storytelling on the road', 1),
    ],
  ),
  'Malabar Pepper Routes': ChapterManuscript(
    genre: ManuscriptGenre.kitchen,
    place: 'Malabar Coast, Kerala, southwestern India',
    period: 'Ancient maritime trade through the medieval and early modern periods',
    opening:
        'Black pepper grew on climbing vines in the humid hills behind the Malabar Coast, and its tiny dried berries travelled by monsoon ship to kitchens and courts across three continents.',
    origins:
        'Indian Ocean sailors learned to time their voyages with the seasonal winds, carrying pepper, cardamom, and cinnamon west to Arabia and Rome and east toward Southeast Asia and China.',
    signature:
        'Tellicherry and Calicut became bywords for quality pepper, and the peppercorn’s heat and fragrance made it a prized ingredient, preservative, and medium of exchange.',
    detail:
        'A pepper vine climbs a support tree for several years before fruiting, and berries are harvested green, then dried and rubbed until the dark wrinkled outer skin forms.',
    materials:
        'The crop depends on monsoon rain, shaded hill slopes, and the careful drying of whole berry clusters; coins, ships, and wooden chests carried it onward.',
    technique:
        'Growers select mature spikes, sun-dry them on mats, and separate the berries by hand and sieve; merchants packed them in sacks for the long sea passage.',
    community:
        'Coastal villages, Arab and Chinese merchants, and later Portuguese, Dutch, and British trading posts created a cosmopolitan coastline shaped by spice wealth.',
    meaning:
        'Pepper was more than seasoning: it signified refinement, warmth, and long-distance connection, appearing in medieval European accounts as a marker of status.',
    shift:
        'European maritime empires fought to control the pepper trade, while the spice later became widely affordable as cultivation spread to other tropical regions.',
    today:
        'Kerala’s spice gardens, cooperatives, and kitchens continue to grow and celebrate pepper, and the old routes are remembered in museums and food festivals.',
    quote:
        'A single peppercorn once carried the weight of monsoon winds and imperial ambition.',
    pictures: [
      _Pic(HeritageArtworkStyle.pepper, 'Pepper vines and berries',
          'Climbing pepper vines and drying black peppercorns on the Malabar Coast'),
      _Pic(HeritageArtworkStyle.pepper, 'Harvest and drying detail',
          'Green pepper spikes spread on mats to darken in the sun', 1),
      _Pic(HeritageArtworkStyle.caravan, 'Monsoon trading ship',
          'Dhow and merchant vessels riding the seasonal monsoon winds', 2),
      _Pic(HeritageArtworkStyle.mezze, 'Spiced table',
          'Pepper and neighbouring spices seasoning a shared meal', 1),
    ],
  ),
  'East Asian Fermentation': ChapterManuscript(
    genre: ManuscriptGenre.kitchen,
    place: 'China, Korea, and Japan',
    period: 'Documented for more than two millennia',
    opening:
        'In an East Asian kitchen, a row of earthenware jars is a quiet workshop of transformation. Salt, grain, soybeans, and time turn humble ingredients into soy sauce, miso, kimchi, and doenjang.',
    origins:
        'Fermentation developed as a way to preserve seasonal harvests through lean months, and over centuries it became a foundation of flavour, nutrition, and regional identity.',
    signature:
        'Korean kimjang — the communal making and sharing of kimchi before winter — gathers families and neighbours to prepare hundreds of cabbages together.',
    detail:
        'A jar is never simply left alone: cookers taste, turn, and top up the brine, watching for the precise moment when tang, aroma, and texture come into balance.',
    materials:
        'Soybeans, rice, barley, cabbage, radish, chili, garlic, ginger, salt, and locally made koji mould or natural starters provide the raw material and cultures.',
    technique:
        'Cooks steam and mash soybeans with grain, inoculate with koji, and ferment the mixture in brine for months; vegetables are salted, spiced, and packed to ferment at cool temperatures.',
    community:
        'Fermented foods link households to the calendar and to one another: jars are opened at New Year, gifts of kimchi and miso travel between families, and recipes pass from elder to child.',
    meaning:
        'The transformation of raw ingredients by patient, invisible life came to symbolise thrift, resilience, and the wisdom of working with the seasons rather than against them.',
    shift:
        'Refrigeration and industrial factories changed how much fermenting families do at home, though artisanal producers and UNESCO recognition have renewed public pride.',
    today:
        'Households in Korea, Japan, and China still keep jars and hold seasonal fermenting days, while chefs worldwide study the depth of flavour that patient fermentation builds.',
    quote:
        'Time, salt, and a patient jar can turn a harvest into an heirloom.',
    pictures: [
      _Pic(HeritageArtworkStyle.fermentation, 'Earthenware fermentation jars',
          'Rows of glazed earthenware jars aging soy paste and kimchi'),
      _Pic(HeritageArtworkStyle.fermentation, 'Kimjang preparation',
          'Families salting and spicing cabbage during a communal kimjang', 1),
      _Pic(HeritageArtworkStyle.mezze, 'Shared fermented dishes',
          'Small bowls of kimchi, miso, and pickled vegetables at the table', 2),
      _Pic(HeritageArtworkStyle.landscape, 'Autumn harvest',
          'Autumn fields supplying cabbage, radish, and soybeans', 1),
    ],
  ),
  'Mesoamerican Nixtamalization': ChapterManuscript(
    genre: ManuscriptGenre.kitchen,
    place: 'Mexico and Central America',
    period: 'Practised since at least 1500 BCE',
    opening:
        'Before a tortilla can be pressed, dried corn must spend a night in warm alkaline water. This ancient kitchen step, called nixtamalization, softens the kernel, loosens its hull, and unlocks nourishment that plain boiling cannot.',
    origins:
        'Mesoamerican cooks discovered that treating corn with wood ash or slaked lime made it easier to grind and far more sustaining, supporting the rise of maize-based civilisations.',
    signature:
        'The nixtamal is ground on a volcanic stone metate into masa, then patted or pressed into tortillas that are toasted on a clay comal.',
    detail:
        'The alkaline bath frees bound niacin and makes amino acids more available, which helped prevent deficiency diseases where maize was the daily staple.',
    materials:
        'Dried heirloom corn, water, cal (slaked lime) or wood ash, a volcanic metate and mano, and a clay or iron comal are the essentials of the process.',
    technique:
        'Corn is simmered until the skins slip, soaked overnight in the alkaline liquor, rinsed by hand, and ground wet into a smooth, fragrant dough.',
    community:
        'In many households the rhythm of soaking, grinding, and pressing shapes the day; tortillerías and family comales remain centres of neighbourhood life.',
    meaning:
        'Corn is understood as both sustenance and kinship, and the transformation from hard kernel to soft masa is woven into creation narratives and daily gratitude.',
    shift:
        'Industrial flour mills and commercial tortilla presses spread in the twentieth century, while nutrition science confirmed the chemical wisdom of the old method.',
    today:
        'Heirloom maize growers, community kitchens, and restaurants across Mexico and beyond nixtamalize corn by hand, celebrating native varieties and the flavour of fresh masa.',
    quote:
        'A little lime and a night of soaking turned a humble grain into the foundation of a civilisation.',
    pictures: [
      _Pic(HeritageArtworkStyle.nixtamal, 'Nixtamal soaking',
          'Corn kernels simmering in alkaline water before hulling'),
      _Pic(HeritageArtworkStyle.nixtamal, 'Metate and masa',
          'Grinding nixtamal on a volcanic metate into fresh masa', 1),
      _Pic(HeritageArtworkStyle.mezze, 'Comal tortillas',
          'Fresh tortillas toasting on a clay comal beside bowls of salsa', 2),
      _Pic(HeritageArtworkStyle.landscape, 'Maize field',
          'Heirloom maize growing in a Mesoamerican milpa', 1),
    ],
  ),
  'Levantine Mezze Tables': ChapterManuscript(
    genre: ManuscriptGenre.kitchen,
    place: 'Lebanon, Syria, Jordan, Palestine, and neighbouring regions',
    period: 'Centuries of shared Levantine foodways',
    opening:
        'A mezze table is arranged for lingering. Small bowls of hummus, muhammara, labneh, olives, and herbs cover the surface so that conversation, bread, and shared dipping can unfold at an unhurried pace.',
    origins:
        'Levantine kitchens developed a repertoire of small dishes shaped by olive groves, wheat fields, goat herds, and the trade routes that brought spices and techniques across the eastern Mediterranean.',
    signature:
        'A well-set mezze balances cool and warm dishes: silky hummus with olive oil, smoky baba ghanoush, bright tabbouleh, and warm flatbread to scoop each mouthful.',
    detail:
        'The arrangement matters as much as the recipes: bowls are placed within reach of everyone, and a host keeps refilling them so the table never feels finished.',
    materials:
        'Chickpeas, sesame tahini, eggplant, bulgur, olive oil, roasted peppers, walnuts, pomegranate molasses, garlic, and fresh parsley and mint form the palette.',
    technique:
        'Cooks simmer and whip chickpeas with tahini until smooth, char eggplant over flame for smoke, and chop herbs fine by hand so tabbouleh stays light rather than bruised.',
    community:
        'Mezze is food for company: family gatherings, neighbourhood cafés, and festive evenings turn a meal into a long, generous conversation.',
    meaning:
        'Serving many small dishes expresses hospitality without hierarchy; no single plate dominates, and everyone participates in building the meal together.',
    shift:
        'Restaurants carried mezze to cities across the world, and diaspora families adapted ingredients while keeping the custom of shared small plates.',
    today:
        'Home cooks and chefs continue to revive regional recipes, documenting village variations of hummus, muhammara, and pickled vegetables.',
    quote:
        'Hospitality is measured here not in the size of one dish but in the number of bowls kept full.',
    pictures: [
      _Pic(HeritageArtworkStyle.mezze, 'Mezze spread',
          'Small bowls of hummus, muhammara, olives, and herbs around flatbread'),
      _Pic(HeritageArtworkStyle.mezze, 'Hummus and olive oil detail',
          'Swirled hummus finished with tahini, olive oil, and paprika', 1),
      _Pic(HeritageArtworkStyle.pepper, 'Spice and pepper bowls',
          'Aleppo pepper, sumac, and sesame seasoning the table', 2),
      _Pic(HeritageArtworkStyle.festival, 'Shared table',
          'Family and friends gathered around a generous mezze meal', 1),
    ],
  ),
  'Ethiopian Injera & Gursha': ChapterManuscript(
    genre: ManuscriptGenre.kitchen,
    place: 'Ethiopia and Eritrea, Horn of Africa',
    period: 'Centuries-old staple and hospitality custom',
    opening:
        'A round injera covers the shared platter like a soft, slightly tangy tablecloth. Stews of lentils, chickpeas, and spiced meat are spooned onto its surface, and diners tear pieces of the flatbread to scoop each bite.',
    origins:
        'Teff, a tiny nutrient-rich grain native to the Ethiopian highlands, was domesticated long ago and became the basis of a fermented flatbread suited to the cool highland climate.',
    signature:
        'Injera’s distinctive honeycomb eyes form as the batter ferments in a clay pot called a mitad or on a heated clay griddle, giving the bread its light, spongy texture.',
    detail:
        'Gursha is the custom of feeding a morsel by hand to another person at the table, a gesture of affection, respect, and welcome.',
    materials:
        'Teff flour, water, and a wild fermented starter are left to rise for days; the stews that accompany it use lentils, chickpeas, niter kibbeh clarified butter, and berbere spice.',
    technique:
        'The batter is poured in a spiral onto a hot mitad, covered to steam, and cooked only on one side so the top stays dotted with bubbles and elastic enough to fold.',
    community:
        'Meals are eaten communally from a single mesob basket or platter, and offering gursha to a guest turns eating into an act of welcome and relationship.',
    meaning:
        'Sharing one bread and one platter expresses unity; the fermented loaf carries the household’s continuity, as a starter is often tended and passed between generations.',
    shift:
        'Modern griddles and wheat blends appeared in some kitchens, but teff cultivation and the social etiquette of gursha remain sources of cultural pride.',
    today:
        'Ethiopian and Eritrean restaurants worldwide introduce diners to injera and gursha, while highland farmers and food researchers champion teff as a resilient grain.',
    quote:
        'One platter, one bread, and a morsel offered by hand make a stranger a guest.',
    pictures: [
      _Pic(HeritageArtworkStyle.injera, 'Injera platter',
          'Round teff injera topped with lentil and spiced stews'),
      _Pic(HeritageArtworkStyle.injera, 'Honeycomb eyes detail',
          'Spongy honeycomb texture formed by fermentation on the mitad', 1),
      _Pic(HeritageArtworkStyle.mezze, 'Gursha gesture',
          'A hand offering a folded morsel of injera at a shared meal', 2),
      _Pic(HeritageArtworkStyle.landscape, 'Teff fields',
          'Highland fields of teff, the grain behind injera', 1),
    ],
  ),
  'The First Cities of Mesopotamia': ChapterManuscript(
    genre: ManuscriptGenre.atlas,
    place: 'Tigris & Euphrates, Iraq',
    period: '3500–1800 BCE',
    opening:
        'Between two great rivers, communities such as Uruk and Ur raised mud-brick temples called ziggurats that stepped toward the sky. These monumental platforms organised grain storage, craft workshops, and civic ceremony in one rising centre.',
    origins:
        'Irrigation farming in the fertile alluvium produced surpluses that supported full-time priests, scribes, masons, and traders, giving rise to the world’s first urban centres.',
    signature:
        'The Ziggurat of Ur, built under King Ur-Nammu, rises in three broad terraces of baked brick set in bitumen, with monumental stairways converging on a temple platform.',
    detail:
        'Scribes pressed reed styluses into damp clay to keep ledgers of barley, sheep, and traded goods; over time those practical marks grew into cuneiform writing.',
    materials:
        'Sun-dried and kiln-baked mud brick, reed bundles, bitumen mortar, copper tools, and clay tablets supplied nearly every aspect of construction and record-keeping.',
    technique:
        'Builders formed stepped terraces with battered walls and weep holes to release moisture, while scribes impressed wedge-shaped signs into wet clay that hardened in the sun or kiln.',
    community:
        'City wards housed families, workshops, and temples; markets exchanged grain, pottery, textiles, and metals, and cylinder seals rolled across wet clay identified families and offices.',
    meaning:
        'The ziggurat linked the city to its patron deity, while the earliest tablets show that accounting, law, hymns, and epics grew from the same human impulse to make memory durable.',
    shift:
        'Rival city-states, shifting river courses, and invasions altered the political map, yet cuneiform scholarship and urban institutions endured for millennia.',
    today:
        'Archaeologists and Iraqi heritage conservators study and protect Ur, Uruk, and the clay tablet archives that preserve humanity’s earliest written record.',
    quote:
        'Practical marks pressed into damp clay grew into cuneiform, allowing laws, hymns, and epics to outlive their makers.',
    pictures: [
      _Pic(HeritageArtworkStyle.manuscript, 'Cuneiform tablet',
          'Clay tablet impressed with wedge-shaped cuneiform signs'),
      _Pic(HeritageArtworkStyle.stoneWall, 'Ziggurat of Ur',
          'Stepped mud-brick ziggurat and converging stairways at Ur', 1),
      _Pic(HeritageArtworkStyle.relief, 'Cylinder seal impression',
          'Rolled cylinder seal marking ownership and office', 2),
      _Pic(HeritageArtworkStyle.landscape, 'Tigris-Euphrates plain',
          'The river plain whose irrigation made the first cities possible', 1),
    ],
  ),
  'Indus Valley Streets & Drainage': ChapterManuscript(
    genre: ManuscriptGenre.atlas,
    place: 'Harappa & Mohenjo-daro, Pakistan & India',
    period: '2600–1900 BCE',
    opening:
        'Long before modern city planning, the towns of the Indus Valley were laid out on straight grids with brick-lined drains, covered sewers, and courtyard wells that served ordinary households as well as elites.',
    origins:
        'Farming along the Indus and its seasonal tributaries supported a network of cities and towns linked by trade in cotton, carnelian beads, copper, and timber.',
    signature:
        'Mohenjo-daro’s Great Bath is a waterproof brick tank reached by steps, likely used for ritual bathing, while nearby streets run at right angles with inspected drainage channels.',
    detail:
        'Many houses opened inward onto a private courtyard, and small terracotta pipes carried wastewater from upper rooms into street drains fitted with removable covers.',
    materials:
        'Standardised fired brick, gypsum mortar, timber, copper, and finely carved steatite and carnelian shaped the built and material world.',
    technique:
        'Builders used a remarkably consistent brick ratio across distant towns, laid drains with gentle gradients, and set inspection sumps where accumulated silt could be cleared.',
    community:
        'Artisans, merchants, and farmers lived in a city without obvious royal palaces; shared civic works suggest a strong tradition of collective organisation.',
    meaning:
        'Clean water and ordered streets point to a culture that valued practical wellbeing, public hygiene, and measured proportion in daily life.',
    shift:
        'Climate change and shifting river systems led to the gradual decline of the urban network around 1900 BCE, though smaller settlements and crafts continued.',
    today:
        'Excavations at Harappa and Mohenjo-daro continue to reveal the sophistication of Indus engineering, while conservation protects the fragile brick remains.',
    quote:
        'A covered street drain is a quiet declaration that civic care belongs to everyone.',
    pictures: [
      _Pic(HeritageArtworkStyle.stoneWall, 'Grid-planned street',
          'Straight fired-brick street with covered drainage channels'),
      _Pic(HeritageArtworkStyle.tilework, 'Great Bath steps',
          'Waterproof brick steps descending into the Great Bath', 1),
      _Pic(HeritageArtworkStyle.relief, 'Seal and bead craft',
          'Steatite seal and carnelian beads from Indus workshops', 2),
      _Pic(HeritageArtworkStyle.landscape, 'Indus river plain',
          'The river landscape that sustained Harappa and Mohenjo-daro', 1),
    ],
  ),
  'Ancient Egypt: River & Afterlife': ChapterManuscript(
    genre: ManuscriptGenre.atlas,
    place: 'Nile Valley, Egypt',
    period: 'c. 3100–30 BCE',
    opening:
        'Egyptian monumentalism grew from the rhythm of the Nile. Each year the flood laid down fertile silt, and the promise of renewal shaped a civilisation that built tombs, temples, and river boats for both this life and the next.',
    origins:
        'The unification of Upper and Lower Egypt around 3100 BCE created a state capable of organising quarry expeditions, irrigation works, and a written bureaucracy along the river.',
    signature:
        'The pyramids of Giza set colossal limestone and granite blocks into geometric forms aligned with the cardinal directions, while the Valley of the Kings hides richly painted rock-cut tombs.',
    detail:
        'Scribes wrote on papyrus made from river reeds, and Book of the Dead spells were painted on tomb walls to guide the deceased through the judgement of the afterlife.',
    materials:
        'Limestone, Aswan granite, mud brick, gypsum plaster, papyrus, linen, and mineral pigments such as ochre, malachite, and lapis lazuli supplied builders and artists.',
    technique:
        'Quarry teams cut stone with copper chisels and dolerite pounders, moved blocks on sledges over dampened sand, and raised courses with ramps and levers.',
    community:
        'Village labourers, priests, artisans, and farmers worked to a calendar of flood, planting, and harvest; temples distributed grain and hosted public festivals.',
    meaning:
        'The annual return of the flood and the rising sun symbolised rebirth; mummification, tomb painting, and offerings expressed a conviction that memory and life continued beyond death.',
    shift:
        'Successive kingdoms, Persian and Greek rule, and the eventual rise of Christianity transformed religious practice, while the monuments remained admired and studied.',
    today:
        'Egyptian archaeologists and conservators care for Giza, Luxor, and the Valley of the Kings, and epigraphers record inscriptions before weather erases them.',
    quote:
        'The Nile taught Egypt that what returns from the water can be made to endure in stone.',
    pictures: [
      _Pic(HeritageArtworkStyle.cliff, 'Pyramids of Giza',
          'Limestone pyramids rising above the Nile valley'),
      _Pic(HeritageArtworkStyle.manuscript, 'Papyrus and hieroglyphs',
          'Painted papyrus and hieroglyphic inscription from a tomb', 1),
      _Pic(HeritageArtworkStyle.relief, 'Tomb wall painting',
          'Registered figures and offerings painted on a tomb wall', 2),
      _Pic(HeritageArtworkStyle.landscape, 'The Nile floodplain',
          'Fertile river strip bordered by desert cliffs', 1),
    ],
  ),
  'The Silk Road Caravans': ChapterManuscript(
    genre: ManuscriptGenre.atlas,
    place: 'From Chang’an through Central Asia to the Mediterranean',
    period: 'c. 2nd century BCE to 15th century CE',
    opening:
        'The Silk Road was never one road but a shifting web of caravan tracks, oasis towns, and mountain passes. Along it travelled silk, paper, spices, glass, horses, religions, and the techniques that transformed distant societies.',
    origins:
        'Han Chinese expansion westward and Central Asian oasis commerce linked East Asia with Persia and Rome, creating a chain of intermediaries rather than a single direct journey.',
    signature:
        'Oasis cities such as Samarkand, Kashgar, and Dunhuang grew wealthy as caravan hubs, and the Dunhuang Mogao caves preserve painted shrines and manuscripts left by travellers.',
    detail:
        'A bale of silk could change hands dozens of times, each merchant adding a language, a technique, or a motif before it reached a distant market.',
    materials:
        'Silk thread, paper, lacquer, jade, Chinese porcelain, Central Asian horses, Sogdian silver, Roman glass, spices, and cotton moved in both directions.',
    technique:
        'Caravans organised camels, pack saddles, water thatched stations, and seasonal timing to cross deserts and passes, while caravanserais provided secure halts at day’s end.',
    community:
        'Merchants, monks, diplomats, and artisans shared roads and inns; Buddhism, Nestorian Christianity, Islam, and Manichaeism travelled beside commercial goods.',
    meaning:
        'The routes show that cultures are rarely isolated: papermaking, astronomy, musical instruments, and culinary staples spread through ordinary trade and curiosity.',
    shift:
        'The rise of maritime trade and changing Central Asian empires reduced overland traffic after the fifteenth century, and modern borders reshaped the old oasis network.',
    today:
        'UNESCO routes, museum exhibitions, and archaeological work at Dunhuang and Samarkand trace the shared inheritance of these transcontinental exchanges.',
    quote:
        'No single traveller crossed the whole Silk Road, yet every town along it changed the world.',
    pictures: [
      _Pic(HeritageArtworkStyle.caravan, 'Caravan crossing dunes',
          'Laden camels and merchants crossing a desert pass'),
      _Pic(HeritageArtworkStyle.silk, 'Silk bolts and patterns',
          'Woven silk and patterned textiles traded along the routes', 1),
      _Pic(HeritageArtworkStyle.manuscript, 'Dunhuang manuscript',
          'Painted shrine and manuscript leaf from the Mogao caves', 2),
      _Pic(HeritageArtworkStyle.stoneWall, 'Oasis architecture',
          'Brick domes and tiled facades of a Central Asian oasis city', 1),
    ],
  ),
  'West African Kingdoms & Griot Memory': ChapterManuscript(
    genre: ManuscriptGenre.atlas,
    place: 'Ghana, Mali, and Songhai, West Africa',
    period: 'c. 6th to 16th centuries',
    opening:
        'The great West African empires were built on gold, salt, trade, and learning. Their histories were recorded both in Arabic chronicles and in the praise poems and genealogies carried by griot families.',
    origins:
        'Control of trans-Saharan caravan routes linking goldfields to North African salt mines enriched Ghana, then Mali under Mansa Musa, and later the Songhai Empire centred on Timbuktu.',
    signature:
        'Timbuktu became a centre of manuscript copying and scholarship, while the Great Mosque of Djenné, rebuilt in mud brick each year, stands as a monumental expression of communal craft.',
    detail:
        'Mansa Musa’s fourteenth-century pilgrimage to Mecca, famously generous with gold, drew scholarly attention to Mali and helped attract architects and books to its cities.',
    materials:
        'Mud brick and timber for mosques, gold and salt for trade, paper and leather for manuscripts, and the kora and ngoni for oral history.',
    technique:
        'Masons replaster the Great Mosque of Djenné annually in a collective festival, while scribes copied and bound manuscripts by hand and griots trained memory through performance.',
    community:
        'Scholars, merchants, farmers, and praise singers shared a cosmopolitan region where laws, commercial contracts, poetry, and genealogy were actively maintained.',
    meaning:
        'Wealth was measured not only in gold but in learning and generosity; the griot’s word and the scholar’s page together guarded the memory of empire.',
    shift:
        'The Moroccan invasion of Songhai in 1591 and later colonial rule disrupted political structures, though families preserved manuscripts and oral traditions.',
    today:
        'West African libraries, manuscript preservation projects, and griot ensembles continue to protect and perform this heritage for new generations.',
    quote:
        'Gold built the courts, but words and books kept the memory of the kingdoms alive.',
    pictures: [
      _Pic(HeritageArtworkStyle.stoneWall, 'Great Mosque of Djenné',
          'Mud-brick facade and timber beams of the Great Mosque of Djenné'),
      _Pic(HeritageArtworkStyle.manuscript, 'Timbuktu manuscript',
          'Hand-copied scholarly manuscript bound in leather', 1),
      _Pic(HeritageArtworkStyle.kora, 'Griot memory',
          'Kora player reciting the genealogies of Mali and Songhai', 2),
      _Pic(HeritageArtworkStyle.caravan, 'Salt caravan',
          'Trans-Saharan caravan carrying salt slabs southward', 1),
    ],
  ),
  'Maya Observatories & Calendars': ChapterManuscript(
    genre: ManuscriptGenre.atlas,
    place: 'Yucatán, Guatemala, and southern Mexico',
    period: 'Classic period c. 250–900 CE, with later Postclassic centres',
    opening:
        'Maya astronomers tracked Venus, eclipses, and the movements of the moon from plazas and tower temples aligned to the horizon. Their observations fed calendars that interwove ritual time, agriculture, and royal history.',
    origins:
        'City-states such as Tikal, Palenque, Copán, and Chichén Itzá competed and traded, supporting a class of priest-scribes who maintained long-count dates and painted codices.',
    signature:
        'The Caracol at Chichén Itzá is a circular observatory whose windows and terraces frame sightlines toward Venus and the solstice horizons.',
    detail:
        'The Long Count recorded dates as a continuous count of days from a mythic starting point, letting scribes inscribe precise historical dates on stelae for centuries.',
    materials:
        'Limestone masonry, stucco, painted plaster, jade, and amate paper or deer-hide codices carried the records of Maya astronomy and history.',
    technique:
        'Priests used sighting lines between architecture and horizon markers, together with arithmetical tables preserved in codices, to predict cycles of Venus and lunar eclipses.',
    community:
        'Calendar keepers advised rulers on planting, warfare, and ceremony; markets and ball courts joined urban centres to surrounding farming communities.',
    meaning:
        'Time was understood as a repeating weave of sacred and historical cycles, and the alignment of stone buildings made cosmos and civic order visible to the eye.',
    shift:
        'The decline of Classic centres, Spanish conquest, and the burning of many codices destroyed much written record, though surviving texts and inscriptions endure.',
    today:
        'Maya communities, epigraphers, and archaeoastronomers continue to study the calendars and protect sites such as Chichén Itzá and Palenque.',
    quote:
        'In stone and painted codex, the Maya turned the sky into a readable calendar.',
    pictures: [
      _Pic(HeritageArtworkStyle.stars, 'Venus observatory',
          'Circular Caracol observatory aligned to horizon sightlines'),
      _Pic(HeritageArtworkStyle.manuscript, 'Maya codex',
          'Painted codex page with calendrical glyphs and Venus tables', 1),
      _Pic(HeritageArtworkStyle.relief, 'Stela inscription',
          'Long Count date carved on a limestone stela', 2),
      _Pic(HeritageArtworkStyle.landscape, 'Forest temple',
          'Limestone temple rising above the Yucatán forest', 1),
    ],
  ),
  'Inca Roads & Andean Terraces': ChapterManuscript(
    genre: ManuscriptGenre.atlas,
    place: 'Peruvian Andes and the Pacific coast',
    period: '15th to early 16th centuries',
    opening:
        'The Inca Empire stretched along the spine of the Andes without wheels, iron tools, or written script. It was held together by paved mountain roads, suspension bridges, stepped terraces, and knotted cords called quipu.',
    origins:
        'Building on earlier Andean engineering, the Inca state organised labour tribute to create a monumental infrastructure across deserts, high passes, and cloud forest.',
    signature:
        'The Qhapaq Ñan road network ran more than forty thousand kilometres, with stone stairways, retaining walls, way stations, and fibre suspension bridges spanning deep gorges.',
    detail:
        'Quipu cords used knots, colour, and position to record census numbers, storehouses, and tribute, administered by trained quipucamayoc keepers.',
    materials:
        'Andean stone fitted dry without mortar, packed earth, woven ichu grass ropes for bridges, and dyed camelid fibre for quipu records.',
    technique:
        'Engineers cut terraces into steep slopes to create level planting beds and drainage, and laid road paving that shed rain and resisted landslides through careful grading.',
    community:
        'Ayllu communities worked collectively on roads and terraces; relay runners carried messages along the roads, and state storehouses supported communities in times of need.',
    meaning:
        'Reciprocal labour and care for the land were expressed in stone: terraces turned steep mountainsides into enduring farmland for maize and potatoes.',
    shift:
        'Spanish conquest and colonial reorganisation broke the imperial system, yet roads, terraces, and quipu knowledge survived in Andean communities.',
    today:
        'Peru and neighbouring countries are documenting and restoring the Qhapaq Ñan, while quipu researchers and weavers continue to study its encoding traditions.',
    quote:
        'A road of fitted stone and a cord of knots held an empire together without a single written page.',
    pictures: [
      _Pic(HeritageArtworkStyle.andean, 'Inca mountain road',
          'Stone-paved Qhapaq Ñan climbing an Andean pass'),
      _Pic(HeritageArtworkStyle.cliff, 'Andean terraces',
          'Stepped agricultural terraces cut into steep mountain slopes', 1),
      _Pic(HeritageArtworkStyle.andean, 'Quipu cords',
          'Knotted and coloured quipu cords used to keep records', 2),
      _Pic(HeritageArtworkStyle.stoneWall, 'Dry-stone masonry',
          'Polygonal fitted stones of an Inca retaining wall', 1),
    ],
  ),
  'Medieval Guilds & Great Cathedrals': ChapterManuscript(
    genre: ManuscriptGenre.atlas,
    place: 'Towns of France, England, Italy, and the Low Countries',
    period: '11th to 15th centuries',
    opening:
        'Medieval cathedrals rose over generations through the organised skill of stonemasons, carpenters, glaziers, and sculptors. Guilds regulated training and quality, while civic pride turned each city’s cathedral into a collective masterpiece.',
    origins:
        'Growing towns, pilgrimage routes, and bishoprics demanded churches on a new scale; master masons developed point arches, rib vaults, and flying buttresses to lift stone walls higher and open them to light.',
    signature:
        'Chartres and Notre-Dame de Paris unite lofty rib-vaulted naves with stained-glass windows that transform daylight into coloured narrative.',
    detail:
        'Glaziers assembled stained glass from small pieces of coloured glass joined by lead cames, setting scenes of scripture and guild patrons into luminous windows.',
    materials:
        'Cut limestone and sandstone, oak for roofs and scaffolding, iron cramps, and pot-metal glass coloured with cobalt, copper, and manganese.',
    technique:
        'Master masons worked from full-scale drawings traced on plaster floors, cutting template stones in the lodge and raising them with treadwheel cranes and pulleys.',
    community:
        'Guilds of masons, glassmakers, and carvers trained apprentices, set fair wages, and marked their work; towns funded cathedrals through taxes, donations, and civic competition.',
    meaning:
        'Light through stained glass was read as an image of divine presence, and the skilled labour of ordinary townspeople was offered as a shared act of devotion.',
    shift:
        'The Black Death, shifting trade, and later Reformation conflicts interrupted many building campaigns, leaving some cathedrals unfinished for centuries.',
    today:
        'Cathedral workshops and heritage conservators continue repairs using traditional masonry and glass techniques, while guided tours reveal the marks of medieval craftspeople.',
    quote:
        'A cathedral is a town’s patience in stone, raised one cut block and one pane at a time.',
    pictures: [
      _Pic(HeritageArtworkStyle.relief, 'Cathedral facade',
          'Carved Gothic portal and rose window of a medieval cathedral'),
      _Pic(HeritageArtworkStyle.tilework, 'Stained-glass light',
          'Coloured leaded glass casting patterned light across stone', 1),
      _Pic(HeritageArtworkStyle.stoneWall, 'Rib vault and buttress',
          'Rib-vaulted stone ceiling supported by flying buttresses', 2),
      _Pic(HeritageArtworkStyle.manuscript, 'Guild mark',
          'Mason’s mark and guild emblem carved on a block', 1),
    ],
  ),
  'Islamic Golden Age Libraries': ChapterManuscript(
    genre: ManuscriptGenre.atlas,
    place: 'Baghdad, Cairo, Damascus, Córdoba, and Samarkand',
    period: '8th to 13th centuries',
    opening:
        'In the great libraries of the Islamic world, scholars translated, criticised, and extended the learning of Greece, India, Persia, and China. Paper, ink, and organised catalogues made knowledge more widely shareable than ever before.',
    origins:
        'Abbasid patronage in Baghdad’s House of Wisdom and later foundations in Cairo and Córdoba gathered translators and scientists from many faiths around a shared commitment to inquiry.',
    signature:
        'Al-Biruni’s measurements of the Earth, Ibn al-Haytham’s experimental optics, and Omar Khayyam’s algebra stand beside vast encyclopaedias and hospital manuals.',
    detail:
        'Paper manufacture, adopted from Central Asia, replaced costly parchment and allowed scholars to copy, bind, and circulate books in numbers unthinkable on vellum alone.',
    materials:
        'Paper, reed pens, carbon and iron-gall inks, leather bindings, astrolabes of brass, and observatory instruments supplied the work of libraries and laboratories.',
    technique:
        'Translators compared multiple manuscripts, collated variants, and added commentaries; librarians arranged subjects into catalogues and endowed reading rooms for public use.',
    community:
        'Muslim, Christian, Jewish, and Sabian scholars worked together in courts, hospitals, and madrasas, debating astronomy, medicine, law, philosophy, and poetics.',
    meaning:
        'Seeking knowledge was treated as a religious and civic virtue, and the translation movement preserved texts that might otherwise have vanished.',
    shift:
        'The Mongol sack of Baghdad in 1258 and later political upheavals dispersed collections, yet learning centres in Cairo, Damascus, and Istanbul carried the tradition forward.',
    today:
        'Manuscript digitisation projects and libraries across the Muslim world and beyond are recovering, conserving, and studying these collections for a global readership.',
    quote:
        'A library is a conversation across centuries, carried on paper and kept alive by readers.',
    pictures: [
      _Pic(HeritageArtworkStyle.manuscript, 'House of Wisdom folio',
          'Translated scientific manuscript with diagram and commentary'),
      _Pic(HeritageArtworkStyle.stars, 'Astrolabe and astronomy',
          'Brass astrolabe and star chart from an observatory', 1),
      _Pic(HeritageArtworkStyle.tilework, 'Library arcade',
          'Tiled courtyard and book-lined reading arcade', 2),
      _Pic(HeritageArtworkStyle.relief, 'Scholarly gathering',
          'Scholars debating a text beneath a carved dome', 1),
    ],
  ),
  'Pacific Wayfinding & Star Chants': ChapterManuscript(
    genre: ManuscriptGenre.atlas,
    place: 'Micronesia and Polynesia, Pacific Ocean',
    period: 'Transmitted over many centuries, revived in the 20th century',
    opening:
        'Without compasses or charts, Pacific navigators crossed vast stretches of ocean by reading stars, swells, clouds, and birds. Their knowledge was carried in the body and voiced through chants learned over years at sea.',
    origins:
        'Austronesian voyagers settled the islands of the Pacific in deliberate, repeated journeys, developing an environmental science tuned to the behaviour of wind and water.',
    signature:
        'Carolinian navigators use a star compass dividing the horizon into houses of rising and setting stars, combined with the feel of long ocean swells against a moving canoe.',
    detail:
        'A navigator lies in the hull at night to feel the cross-swell against the canoe, detecting an island’s bending of the waves long before its shore is visible.',
    materials:
        'Double-hulled and outrigger canoes, woven sails, carved paddles, and occasionally stick charts that diagram swell patterns serve the art of wayfinding.',
    technique:
        'Apprentices memorise star paths and swell names, then practise on short voyages until they can hold a course for days without instruments and identify land by birds and cloud glow.',
    community:
        'Master navigators teach crews within families and voyaging societies; a successful landfall is a communal achievement that reaffirms kinship between islands.',
    meaning:
        'The ocean is understood as a connected highway rather than a barrier, and navigation is a disciplined form of attention to the living environment.',
    shift:
        'Missionary influence, colonial rule, and motorised boats interrupted long-distance teaching, leaving only a handful of master navigators by the mid-twentieth century.',
    today:
        'Revival voyages across the Pacific, including the Hōkūleʻa, have retrained a new generation of navigators and inspired cultural education across island communities.',
    quote:
        'The sea is read like a text by those who have learned its swells and stars.',
    pictures: [
      _Pic(HeritageArtworkStyle.stars, 'Star compass at sea',
          'Night sky and horizon star houses guiding a voyaging canoe'),
      _Pic(HeritageArtworkStyle.caravan, 'Double-hulled canoe',
          'Polynesian double-hulled canoe under sail on the open ocean'),
      _Pic(HeritageArtworkStyle.tilework, 'Swell stick chart',
          'Curved stick chart mapping intersecting ocean swells', 1),
      _Pic(HeritageArtworkStyle.landscape, 'Atoll landfall',
          'Low coral atoll appearing through a break in the clouds', 2),
    ],
  ),
  'Japan’s Living Craft Traditions': ChapterManuscript(
    genre: ManuscriptGenre.atlas,
    place: 'Kyoto, Kanazawa, Tokushima, and communities across Japan',
    period: 'Centuries-old lineages, actively practised today',
    opening:
        'Japan’s craft traditions are united less by a single style than by an attitude toward materials: wood, clay, lacquer, indigo, and paper are worked with patience, and visible repair can become part of an object’s beauty.',
    origins:
        'Temple building, tea ceremony, and household needs supported specialist workshops whose techniques were handed down through family and apprentice lineages.',
    signature:
        'Kintsugi joins broken ceramic with lacquer dusted in gold, while sashiko mends worn cotton with running stitches that turn repair into a deliberate pattern.',
    detail:
        'A potter or lacquerer may spend weeks repeating a seemingly simple step, because the quality of a rim, a glaze, or a join is judged in the hand as much as by the eye.',
    materials:
        'Hinoki wood, local clays, urushi lacquer, indigo dye, washi paper, bamboo, silk, and gold powder connect each craft to a specific regional landscape.',
    technique:
        'Artisans prepare materials slowly — curing lacquer in humidity, fermenting indigo, seasoning timber — so the object and its making remain inseparable.',
    community:
        'Craft guilds, temple workshops, and regional cooperatives link makers to tea masters, architects, and everyday households who use and care for the objects.',
    meaning:
        'Wabi-sabi finds value in imperfection, age, and use; kintsugi in particular teaches that breakage and repair can deepen an object’s history rather than erase it.',
    shift:
        'Industrial production after the Meiji era made many goods cheaper and faster to make, but preserve-the-craft movements and museum institutions defended hand skills.',
    today:
        'Living National Treasures, apprenticeship programmes, and contemporary designers carry these traditions into modern architecture, textiles, and tableware.',
    quote:
        'A repaired bowl is not less than it was; it carries the story of how it was kept.',
    pictures: [
      _Pic(HeritageArtworkStyle.timber, 'Wood and joinery',
          'Seasoned hinoki timber and interlocking temple joinery'),
      _Pic(HeritageArtworkStyle.indigo, 'Indigo and shibori',
          'Fermented indigo vat and bound shibori cloth', 1),
      _Pic(HeritageArtworkStyle.tilework, 'Kintsugi gold seam',
          'Gold-lacquered repair seam across a ceramic bowl', 2),
      _Pic(HeritageArtworkStyle.landscape, 'Craft landscape',
          'Regional hills and forests supplying clay, timber, and dye plants', 1),
    ],
  ),
  'Festivals of Light & Harvest': ChapterManuscript(
    genre: ManuscriptGenre.atlas,
    place: 'Across Asia, Europe, Africa, and the Americas',
    period: 'Ancient seasonal cycles to the present',
    opening:
        'When the dark nights lengthen or the first harvest ripens, communities around the world mark the turning year with light, food, music, and gathering. The names differ, but the impulse to give thanks and renew hope is shared.',
    origins:
        'Agricultural calendars and solstice observations shaped festivals tied to planting, harvest, and the return of warmth; religious traditions later layered their own histories onto these seasons.',
    signature:
        'Diwali’s rows of clay lamps, Hanukkah’s menorah, the lanterns of Chōchin and Loy Krathong, and the candles of harvest vigils all make light visible in the darkness.',
    detail:
        'Families often prepare special foods for the occasion, invite neighbours, and clean or decorate the home so the celebration begins with an act of care.',
    materials:
        'Clay diyas, beeswax candles, paper lanterns, marigolds, rangoli powders, woven garlands, drums, and seasonal dishes furnish the days of celebration.',
    technique:
        'Each community follows a sequence of rituals — lighting lamps in order, sharing a first serving, singing processional songs — that turns private feeling into shared rhythm.',
    community:
        'Festivals briefly widen the circle of family to include the whole street or village, with processions, markets, and performances that welcome children and elders alike.',
    meaning:
        'Light stands for guidance, gratitude, and the victory of warmth over darkness; harvest celebrations acknowledge the labour and generosity that sustain a community.',
    shift:
        'Urban life, migration, and commercial media have changed how festivals are staged, yet diaspora communities often preserve rituals with renewed care.',
    today:
        'Cities worldwide host public lightings and harvest fairs, while families continue the older home rituals that give each season its familiar shape.',
    quote:
        'A small lamp set in a window can gather an entire neighbourhood into the same season.',
    pictures: [
      _Pic(HeritageArtworkStyle.festival, 'Festival of lamps',
          'Rows of clay lamps and lanterns lighting an evening street'),
      _Pic(HeritageArtworkStyle.festival, 'Rangoli and marigolds',
          'Coloured rangoli pattern framed by marigold garlands', 1),
      _Pic(HeritageArtworkStyle.mezze, 'Harvest table',
          'Seasonal dishes shared at a harvest celebration', 2),
      _Pic(HeritageArtworkStyle.stars, 'Night sky and lanterns',
          'Lanterns rising beneath the turning night sky', 1),
    ],
  ),
  'Atlas of Shared Human Heritage': ChapterManuscript(
    genre: ManuscriptGenre.atlas,
    place: 'Every inhabited continent',
    period: 'From earliest memory to the living present',
    opening:
        'Across the world, people answer the same basic questions in astonishingly different ways: how to hold water, how to honour the dead, how to feed a family, how to carry a story from one generation to the next.',
    origins:
        'This atlas gathers the threads already followed in these pages — stone, cloth, song, spice, star, and shared meal — to show how local ingenuity forms a common human inheritance.',
    signature:
        'From the stepped wells of Gujarat to the quipu of the Andes, each tradition solves a local need with a form so distinctive that it becomes a signature of place.',
    detail:
        'Not one of these traditions is frozen: every living heritage is remade by apprentices, parents, and neighbours who decide what to keep and what to change.',
    materials:
        'Stone, timber, clay, fibre, dye, grain, bronze, paper, and voice are the common materials of human culture, shaped by climate and imagination.',
    technique:
        'Techniques travel and return: paper moves from Central Asia to Baghdad and Europe, indigo crosses oceans, and rhythm travels with musicians and migrants.',
    community:
        'Holding a heritage means more than admiring it; communities need the time, resources, and recognition to keep teaching it to their own children.',
    meaning:
        'Difference is not a wall between peoples but a record of shared resourcefulness; to learn another tradition carefully is to recognise ourselves in a new form.',
    shift:
        'Industrialisation, conflict, and climate change put many living traditions under pressure, even as digital archives and travel connect practitioners across borders.',
    today:
        'Museums, community workshops, and cultural agreements work alongside families and artisans to safeguard living heritage while respecting the people who carry it.',
    quote:
        'The world’s heritage is not a collection of objects behind glass; it is a conversation that ordinary people keep having.',
    pictures: [
      _Pic(HeritageArtworkStyle.atlas, 'Atlas of world traditions',
          'A visual atlas of stone, cloth, song, and seasonal celebration'),
      _Pic(HeritageArtworkStyle.caravan, 'Connected routes',
          'Trade and voyaging routes linking distant communities', 1),
      _Pic(HeritageArtworkStyle.festival, 'Shared celebration',
          'Communities gathering in light and music across continents', 2),
      _Pic(HeritageArtworkStyle.landscape, 'Many homelands',
          'Landscapes from desert to highland that shape local craft', 1),
    ],
  ),
};

const Map<String, ManuscriptGenre> chapterGenres = {
  'Stepwells of Gujarat': ManuscriptGenre.monument,
  'Angkor Sandstone Reliefs': ManuscriptGenre.monument,
  'Alhambra Geometric Tilework': ManuscriptGenre.monument,
  'Great Zimbabwe Stone Walls': ManuscriptGenre.monument,
  'Kyoto Timber Joinery': ManuscriptGenre.monument,
  'Petra Rock-Cut Facades': ManuscriptGenre.monument,
  'Kanchipuram Silk & Zari': ManuscriptGenre.craft,
  'Kente Cloth Symbolism': ManuscriptGenre.craft,
  'Andean Backstrap Weaving': ManuscriptGenre.craft,
  'Japanese Indigo & Shibori': ManuscriptGenre.craft,
  'Persian Carpet Medallions': ManuscriptGenre.craft,
  'Carnatic Ragas & Mood': ManuscriptGenre.performance,
  'West African Griots': ManuscriptGenre.performance,
  'Javanese Gamelan Bronze': ManuscriptGenre.performance,
  'Flamenco Compás': ManuscriptGenre.performance,
  'Noh Theatre Masks': ManuscriptGenre.performance,
  'Panchatantra Fables': ManuscriptGenre.story,
  'Celtic Seanchai Tales': ManuscriptGenre.story,
  'Polynesian Star Chants': ManuscriptGenre.story,
  'Inuit Song Duels': ManuscriptGenre.story,
  'Caravanserai Nights': ManuscriptGenre.story,
  'Malabar Pepper Routes': ManuscriptGenre.kitchen,
  'East Asian Fermentation': ManuscriptGenre.kitchen,
  'Mesoamerican Nixtamalization': ManuscriptGenre.kitchen,
  'Levantine Mezze Tables': ManuscriptGenre.kitchen,
  'Ethiopian Injera & Gursha': ManuscriptGenre.kitchen,
  'The First Cities of Mesopotamia': ManuscriptGenre.atlas,
  'Indus Valley Streets & Drainage': ManuscriptGenre.atlas,
  'Ancient Egypt: River & Afterlife': ManuscriptGenre.atlas,
  'The Silk Road Caravans': ManuscriptGenre.atlas,
  'West African Kingdoms & Griot Memory': ManuscriptGenre.atlas,
  'Maya Observatories & Calendars': ManuscriptGenre.atlas,
  'Inca Roads & Andean Terraces': ManuscriptGenre.atlas,
  'Medieval Guilds & Great Cathedrals': ManuscriptGenre.atlas,
  'Islamic Golden Age Libraries': ManuscriptGenre.atlas,
  'Pacific Wayfinding & Star Chants': ManuscriptGenre.atlas,
  'Japan’s Living Craft Traditions': ManuscriptGenre.atlas,
  'Festivals of Light & Harvest': ManuscriptGenre.atlas,
  'Atlas of Shared Human Heritage': ManuscriptGenre.atlas,
};

extension ChapterManuscriptComposition on ChapterManuscript {
  List<BookSection> buildSections(String chapterTitle) {
    final headings = _headingsFor(genre);
    final pictures = this.pictures;
    return [
      BookSection(
        heading: headings[0],
        paragraphs: [
          opening,
          '$origins In $place, $period, this tradition took shape around $signature.',
          'What makes the subject memorable is the concrete detail: $detail',
        ],
        picture: pictures.isNotEmpty ? pictures[0] : null,
      ),
      BookSection(
        heading: headings[1],
        paragraphs: [
          'The material vocabulary is specific to its setting. $materials $technique',
          _materialReflection(genre, signature),
        ],
        picture: pictures.length > 1 ? pictures[1] : null,
        pullQuote: quote,
      ),
      BookSection(
        heading: headings[2],
        paragraphs: [
          '$community $meaning',
          _communityReflection(genre, chapterTitle),
          shift,
        ],
        picture: pictures.length > 2 ? pictures[2] : null,
      ),
      BookSection(
        heading: headings[3],
        paragraphs: [
          today,
          _closingReflection(genre, signature),
        ],
        picture: pictures.length > 3 ? pictures[3] : null,
      ),
    ];
  }

  List<String> _headingsFor(ManuscriptGenre genre) {
    switch (genre) {
      case ManuscriptGenre.monument:
        return const [
          'Place, Purpose & Beginnings',
          'Stone, Timber & Method',
          'Who It Served & What It Meant',
          'Keeping the Landmark Alive',
        ];
      case ManuscriptGenre.craft:
        return const [
          'A Cloth, a Vat & a Lineage',
          'Material & Hand',
          'Worn, Shared & Understood',
          'Passing the Pattern On',
        ];
      case ManuscriptGenre.performance:
        return const [
          'Where the Performance Began',
          'Voice, Body & Instrument',
          'The Room & Its Meaning',
          'A Living Stage Today',
        ];
      case ManuscriptGenre.story:
        return const [
          'First Told in This Place',
          'The Art of the Telling',
          'What the Listeners Carry Away',
          'Retold for a New Age',
        ];
      case ManuscriptGenre.kitchen:
        return const [
          'Harvest, Coast & Kitchen',
          'Ingredient & Technique',
          'The Table & Its Meaning',
          'Recipes That Travel',
        ];
      case ManuscriptGenre.atlas:
        return const [
          'A Landmark in World History',
          'How It Was Made',
          'Society & Symbol',
          'The Heritage We Hold Today',
        ];
    }
  }

  String _materialReflection(ManuscriptGenre genre, String signature) {
    switch (genre) {
      case ManuscriptGenre.monument:
        return 'Every surface of $signature records a decision about endurance: what to carve deeply, what to leave plain, and how to let weather become part of the design rather than an enemy of it.';
      case ManuscriptGenre.craft:
        return 'In $signature, the material is never merely a backdrop for the design. Its grain, tension, or colour dictates the rhythm of the work, and a practitioner learns to read those qualities before making a single cut.';
      case ManuscriptGenre.performance:
        return 'The tools of performance are tuned to one another rather than to a fixed score. $signature depends on listening as much as execution, because the ensemble adjusts moment by moment to the room.';
      case ManuscriptGenre.story:
        return 'A spoken tradition has its own craft of pacing and repetition. $signature lives in the cadence of a voice and the attention of the listeners, not on a printed page.';
      case ManuscriptGenre.kitchen:
        return 'In $signature, time is an ingredient as important as heat or salt. Cooks judge readiness by smell, texture, and memory, adjusting to the season and the harvest at hand.';
      case ManuscriptGenre.atlas:
        return 'The making of $signature reveals how a society solved a practical problem with lasting form. Technique, local materials, and shared labour turned necessity into an achievement people still recognise.';
    }
  }

  String _communityReflection(ManuscriptGenre genre, String chapterTitle) {
    switch (genre) {
      case ManuscriptGenre.monument:
        return 'To read $chapterTitle only as an architectural object is to miss its daily life. It was built for people to pass through, gather beneath, and return to across generations.';
      case ManuscriptGenre.craft:
        return 'Each finished piece carries a social relationship: maker and wearer, teacher and apprentice, household and ceremony. $chapterTitle is as much about those bonds as about the finished object.';
      case ManuscriptGenre.performance:
        return 'The audience is never passive in $chapterTitle. Applause, call-and-response, and shared silence all help shape the performance, making each evening slightly different from the last.';
      case ManuscriptGenre.story:
        return 'A story changes a little every time it is told. In $chapterTitle, each teller adapts emphasis for the listeners present, which is precisely how the tradition stays truthful to its own community.';
      case ManuscriptGenre.kitchen:
        return 'Recipes travel with people. $chapterTitle keeps its identity through the gestures of serving and sharing, even when a family kitchen is thousands of miles from where the dish first took shape.';
      case ManuscriptGenre.atlas:
        return 'Seen on a world map, $chapterTitle belongs to a particular place; seen through the people who sustain it, it belongs to a wider human conversation about ingenuity, care, and memory.';
    }
  }

  String _closingReflection(ManuscriptGenre genre, String signature) {
    switch (genre) {
      case ManuscriptGenre.monument:
        return 'To stand before $signature today is to meet both its builders and the generations who chose to preserve it. Conservation is a continuation of the same long act of making.';
      case ManuscriptGenre.craft:
        return 'Every new apprentice who masters $signature adds a fresh line to a very old pattern, proving that a living craft is preserved by being practised rather than merely displayed.';
      case ManuscriptGenre.performance:
        return 'The future of $signature rests on rehearsal rooms, family gatherings, and young performers willing to learn the discipline that makes spontaneity possible.';
      case ManuscriptGenre.story:
        return 'As long as someone still gathers to listen and then retells what they heard, $signature remains a living voice rather than a recorded relic.';
      case ManuscriptGenre.kitchen:
        return 'The table keeps its memory through ordinary meals. $signature survives because families still prepare it for one another, adapting quantities and ingredients without losing the gesture of sharing.';
      case ManuscriptGenre.atlas:
        return 'The story of $signature is unfinished. What each generation chooses to protect, teach, and pass on will determine how clearly the next century can read this chapter of our shared past.';
    }
  }
}
