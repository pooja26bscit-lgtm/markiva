// Markiva Heritage World — Interactive Controller (Prompts 26–40)

(function () {
  const JOURNAL_KEY = "markiva_journal_v1";
  const PRESERVE_KEY = "markiva_preserve_v1";

  let activeSection = "tamil"; // tamil | civilizations | world | arts | knowledge | learning
  let activeSubTab = "overview";
  let selectedPinId = "pin-keeladi";
  let studyLevelFilter = "All";
  let tutorMessages = [];
  let journalEntries = loadJson(JOURNAL_KEY, []);
  let preserveChecks = loadJson(PRESERVE_KEY, {});

  function loadJson(key, fallback) {
    try {
      const raw = localStorage.getItem(key);
      return raw ? JSON.parse(raw) : fallback;
    } catch {
      return fallback;
    }
  }

  function saveJson(key, value) {
    try {
      localStorage.setItem(key, JSON.stringify(value));
    } catch {
      // ignore storage quota errors
    }
  }

  function currentLang() {
    try {
      const raw = localStorage.getItem("dhbe_state_v1");
      if (raw) {
        const parsed = JSON.parse(raw);
        if (parsed.lang === "ta" || parsed.lang === "en") return parsed.lang;
      }
    } catch {
      // default to en
    }
    return document.documentElement.lang === "ta" ? "ta" : "en";
  }

  function loc(obj) {
    if (typeof obj === "string") return obj;
    return obj[currentLang()] || obj.en;
  }

  function seedTutorWelcome() {
    if (tutorMessages.length > 0) return;
    tutorMessages.push({
      role: "ai",
      badge: currentLang() === "ta" ? "ஆஃப்லைன் AI ஆசிரியர்" : "On-Device AI Heritage Tutor",
      text:
        currentLang() === "ta"
          ? "வணக்கம்! தமிழ் பாரம்பரியம், கீழடி, சங்க இலக்கியம், இந்திய நாகரிகங்கள் அல்லது உலகப் பாரம்பரியம் பற்றி எதையும் கேளுங்கள். நான் எளிமையாக விளக்கி ஆதாரங்களுடன் பதில் தருவேன்."
          : "Welcome! Ask me anything about Tamil heritage, Keeladi, Sangam literature, Indian civilizations, ancient science, or UNESCO World Heritage sites. I explain simply in English or Tamil and distinguish facts from interpretations.",
      source: "UNESCO · ASI · Tamil Virtual Academy",
    });
  }

  function answerTutor(rawQuery) {
    const q = rawQuery.trim().toLowerCase();
    const lang = currentLang();
    if (!q) return null;

    const kb = [
      {
        keys: ["keeladi", "கீழடி", "vaigai", "tamil-brahmi", "brahmi"],
        badge: lang === "ta" ? "தொல்லியல் ஆதாரம்" : "Archaeological Fact",
        en: "Keeladi (near Madurai on the Vaigai River) revealed brick drainage, weaving whorls, glass beads, and Tamil-Brahmi inscribed pottery dated to around the 6th century BCE. It demonstrates thriving literacy and urban craft trade during the Sangam era.",
        ta: "மதுரைக்கு அருகில் வைகை ஆற்றங்கரையில் உள்ள கீழடி அகழாய்வில் கி.மு. 6-ஆம் நூற்றாண்டு செங்கல் வடிகால்கள், நெசவுக் கருவிகள் மற்றும் தமிழ்-பிராமி எழுத்து மட்கல ஓடுகள் கிடைத்துள்ளன.",
        source: "ASI / Tamil Nadu Dept. of Archaeology",
      },
      {
        keys: ["sangam", "epic", "silappathikaram", "thirukkural", "சங்க", "திருக்குறள்", "சிலப்பதிகாரம்"],
        badge: lang === "ta" ? "இலக்கிய ஆதாரம்" : "Literary Heritage",
        en: "Sangam literature (Ettuthokai & Pattuppattu) captures ancient Tamil love (Agam), ethics, and valor (Puram). The Five Great Epics (like Silappathikaram & Manimekalai) and Thirukkural (1,330 couplets) shape Tamil civic thought to this day.",
        ta: "சங்க இலக்கியங்கள் (எட்டுத்தொகை, பத்துப்பாட்டு) தமிழர்களின் அகம்-புறம் வாழ்க்கையைப் பதிவு செய்கின்றன. சிலப்பதிகாரம், மணிமேகலை மற்றும் 1,330 திருக்குறள்கள் இன்றும் வாழ்வியல் வழிகாட்டிகளாக உள்ளன.",
        source: "Tamil Virtual Academy (tamilvu.org)",
      },
      {
        keys: ["chola", "brihadeeswarar", "thanjavur", "kudavolai", "சோழ", "தஞ்சை", "குடவோலை"],
        badge: lang === "ta" ? "வரலாற்று ஆதாரம்" : "Verified History",
        en: "Imperial Cholas (9th–13th c. CE) built the granite Brihadeeswarar Temple at Thanjavur, crafted lost-wax bronzes, maintained Indian Ocean trade guilds, and practiced Kudavolai palm-leaf local elections recorded on Uttaramerur temple walls.",
        ta: "பிற்காலச் சோழர்கள் தஞ்சைப் பெரிய கோயில், மெழுகு அச்சு செப்புச் சிலைகள், கடல் வணிகம் மற்றும் உத்திரமேரூர் கல்வெட்டு குடவோலைத் தேர்தல் முறைக்காகப் புகழ்பெற்றவர்கள்.",
        source: "UNESCO & ASI Inscription Records",
      },
      {
        keys: ["kallanai", "water", "dam", "metallurgy", "iron pillar", "science", "கல்லணை", "அறிவியல்"],
        badge: lang === "ta" ? "பொறியியல் ஆதாரம்" : "Documented Science",
        en: "Built by Karikala Chola (~2nd c. CE), Kallanai diverts Kaveri River water with interlocking stones in flowing currents and remains functional today. Similarly, Delhi's 1,600-year-old Iron Pillar resists rust due to high-phosphorus chemistry.",
        ta: "கரிகாலச் சோழன் கட்டிய கல்லணை இன்றும் காவிரிப் பாசனத்திற்கு உதவும் பொறியியல் அதிசயம்; 1,600 ஆண்டு டெல்லி இரும்புத் தூண் வேதியியல் கலவையால் துருப்பிடிக்காமல் உள்ளது.",
        source: "ASI Engineering Documentation",
      },
      {
        keys: ["siddha", "ayurveda", "medicine", "சித்த", "மருத்துவம்"],
        badge: lang === "ta" ? "பாரம்பரிய அறிவு vs நவீன அறிவியல்" : "Tradition vs Modern Evidence",
        en: "Historically, Siddha and Ayurveda recorded herbs, seasonal diets, and hygiene observations valuable to cultural history. However, any specific medical treatment claim should always be evaluated alongside modern clinical evidence.",
        ta: "சித்த மற்றும் ஆயுர்வேத நூல்கள் மூலிகை மற்றும் உணவு முறைகளைப் பதிவு செய்துள்ளன; ஆயினும் மருத்துவச் சிகிச்சைகளுக்கு நவீன அறிவியல் சான்றுகளை இணைத்துப் பார்க்க வேண்டும்.",
        source: "History of Medicine Note",
      },
      {
        keys: ["unesco", "world", "machu", "giza", "pyramid", "angkor", "kyoto", "acropolis", "உலக"],
        badge: lang === "ta" ? "உலகப் பாரம்பரியம்" : "UNESCO World Heritage",
        en: "World Heritage sites preserve humanity's shared memory: Machu Picchu (earthquake-resistant Inca terraces), Pyramids of Giza (surveying & astronomy), Acropolis of Athens (civic architecture), Angkor Wat (hydraulic reservoirs), and Kyoto (kigumi timber joinery).",
        ta: "மாச்சு பிச்சு (இன்கா கட்டிடக்கலை), கிசா பிரமிடுகள், ஏதென்ஸ் அக்ரோபோலிஸ், அங்கோர் வாட் மற்றும் கியோட்டோ ஆகியவை உலகப் பொதுப் பாரம்பரியச் சின்னங்களாகும்.",
        source: "UNESCO World Heritage Centre (whc.unesco.org)",
      },
      {
        keys: ["dravidian", "nagara", "vesara", "temple", "gopuram", "vimana", "கோயில்", "திராவிட"],
        badge: lang === "ta" ? "கட்டிடக்கலை வழிகாட்டி" : "Architecture Guide",
        en: "Three major Indian temple styles: Dravidian (South India — stepped pyramid vimanas & tall gopurams), Nagara (North India — curving beehive shikharas), and Vesara (Deccan — blends both traditions).",
        ta: "திராவிடம் (தென் இந்தியா — படிநிலை விமானம்), நாகரம் (வட இந்தியா — வளைந்த சிகரம்), வேசரம் (இரண்டின் இணைப்பு) ஆகியவை முக்கிய இந்தியக் கோயில் பாணிகள்.",
        source: "IGNCA & ASI",
      },
      {
        keys: ["dance", "music", "carnatic", "hindustani", "bharatanatyam", "நடனம்", "இசை", "பரதநாட்டியம்"],
        badge: lang === "ta" ? "நிகழ்த்துக் கலைகள்" : "Performing Arts",
        en: "Indian classical music unites Raga (melodic framework) and Tala (rhythm cycle). Carnatic uses veena/mridangam/nadaswaram; Hindustani highlights sitar/tabla/bansuri. Classical dances like Bharatanatyam, Kathak, and Kathakali tell stories through mudras and rhythm.",
        ta: "இந்தியச் செவ்வியல் இசை ராகம் மற்றும் தாளத்தால் ஆனது. பரதநாட்டியம், கதக், கதகளி போன்ற நடனங்கள் முத்திரைகள் மற்றும் பாவனைகளால் கதை சொல்கின்றன.",
        source: "IGNCA (ignca.gov.in)",
      },
    ];

    for (const item of kb) {
      if (item.keys.some((k) => q.includes(k))) {
        return {
          role: "ai",
          badge: item.badge,
          text: lang === "ta" ? item.ta : item.en,
          source: item.source,
        };
      }
    }

    return {
      role: "ai",
      badge: lang === "ta" ? "AI வழிகாட்டி குறிப்பு" : "AI Tutor Guidance",
      text:
        lang === "ta"
          ? `"${rawQuery}" பற்றி ஆஃப்லைன் தரவில் நேரடி விடை இல்லை. கீழடி, சங்க இலக்கியம், சோழர், கல்லணை, திராவிடக் கோயில், சித்த மருத்துவம், அல்லது உலகப் பாரம்பரியம் குறித்துக் கேளுங்கள்!`
          : `I don't have a direct offline entry for "${rawQuery}" yet. Try asking about Keeladi, Sangam literature, Chola Kudavolai, Kallanai dam, Siddha vs modern medicine, Dravidian vs Nagara temples, Carnatic music, or UNESCO World Heritage sites.`,
      source: "Markiva On-Device Tutor",
    };
  }

  function renderPillarsAndDaily() {
    const pillarsEl = document.getElementById("hwPillars");
    const dailyEl = document.getElementById("hwDaily");
    if (!pillarsEl || !dailyEl) return;

    pillarsEl.innerHTML = HW_PILLARS.map(
      (p) => `
      <div class="hw-pillar-card">
        <strong>${p.icon} ${p.key}</strong>
        <p>${loc(p)}</p>
      </div>`
    ).join("");

    const lang = currentLang();
    dailyEl.innerHTML = `
      <div class="hw-daily-card">
        <span class="hw-daily-label">${lang === "ta" ? "இன்று வரலாற்றில்" : "Today in History"} · ${HW_DAILY.todayInHistory.date}</span>
        <h4>${lang === "ta" ? "நினைவுகூர வேண்டிய நிகழ்வு" : "Milestone Highlight"}</h4>
        <p>${loc(HW_DAILY.todayInHistory)}</p>
      </div>
      <div class="hw-daily-card">
        <span class="hw-daily-label">${lang === "ta" ? "இன்றைய பாரம்பரியம்" : "Heritage of the Day"}</span>
        <h4>${loc(HW_DAILY.heritageOfDay.title)}</h4>
        <p>${loc(HW_DAILY.heritageOfDay.desc)}</p>
      </div>
      <div class="hw-daily-card">
        <span class="hw-daily-label">${lang === "ta" ? "அரிய தகவல்" : "Unknown Fact"}</span>
        <h4>${lang === "ta" ? "தெரியுமா?" : "Did You Know?"}</h4>
        <p>${loc(HW_DAILY.unknownFact)}</p>
      </div>
      <div class="hw-daily-card">
        <span class="hw-daily-label">${lang === "ta" ? "இன்றைய சொல்" : "Word of the Day"}</span>
        <h4>${HW_DAILY.wordOfDay.word}</h4>
        <p>${loc(HW_DAILY.wordOfDay.meaning)}</p>
      </div>
    `;
  }

  function renderDashboardTiles() {
    const el = document.getElementById("hwDashboardTiles");
    if (!el) return;
    const lang = currentLang();
    el.innerHTML = HW_DASHBOARD_TILES.map(
      (tile) => `
      <button type="button" class="hw-tile ${activeSection === tile.id ? "active" : ""}" data-hw-sec="${tile.id}">
        <span class="hw-tile-icon">${tile.icon}</span>
        <strong>${loc(tile)}</strong>
        <span>${lang === "ta" ? tile.subTa : tile.subEn}</span>
      </button>`
    ).join("");
  }

  function renderActivePanel() {
    const panel = document.getElementById("hwActivePanel");
    if (!panel) return;
    const lang = currentLang();

    if (activeSection === "tamil") {
      panel.innerHTML = `
        <h3>🏛️ ${lang === "ta" ? "தமிழ் பாரம்பரியம் & நாகரிகம்" : "Tamil Heritage & Civilization"}</h3>
        <p class="muted" style="margin-top:0;">${lang === "ta" ? "சங்க இலக்கியம், மூவேந்தர், கீழடி அகழாய்வு மற்றும் பண்டைய தமிழர் அறிவு." : "Sangam literature, ancient Tamil kingdoms, Keeladi discoveries, inscriptions, maritime trade & traditional life."}</p>
        <div class="hw-card-grid">
          ${HW_TAMIL_HERITAGE.map(
            (item) => `
            <div class="hw-info-card">
              <span class="hw-badge">${item.tag}</span>
              <h4>${loc(item.title)}</h4>
              <p>${loc(item.body)}</p>
            </div>`
          ).join("")}
        </div>
      `;
      return;
    }

    if (activeSection === "civilizations") {
      panel.innerHTML = `
        <h3>⏳ ${lang === "ta" ? "இந்திய நாகரிக ஆய்வு" : "Indian Civilization Explorer"}</h3>
        <div class="hw-card-grid">
          ${HW_CIVILIZATIONS.map(
            (c) => `
            <div class="hw-info-card">
              <span class="hw-badge fact">${c.era}</span>
              <h4>${loc(c.title)}</h4>
              <p>${loc(c.highlights)}</p>
            </div>`
          ).join("")}
        </div>
      `;
      return;
    }

    if (activeSection === "world") {
      panel.innerHTML = `
        <h3>🌍 ${lang === "ta" ? "உலகப் பாரம்பரிய ஆய்வு" : "World Heritage Explorer"}</h3>
        <div class="hw-card-grid">
          ${HW_WORLD_HERITAGE.map(
            (w) => `
            <div class="hw-info-card">
              <span class="hw-badge">${w.country} · ${w.status}</span>
              <h4>${loc(w.title)}</h4>
              <p>${loc(w.body)}</p>
            </div>`
          ).join("")}
        </div>
      `;
      return;
    }

    if (activeSection === "arts") {
      panel.innerHTML = `
        <h3>🎭 ${lang === "ta" ? "கலை, கட்டிடக்கலை, நடனம், இசை & விழாக்கள்" : "Traditional Art, Architecture, Dance, Music & Festivals"}</h3>
        <div class="hw-card-grid">
          ${HW_ARTS_TRADITIONS.map(
            (a) => `
            <div class="hw-info-card">
              <span class="hw-badge">${a.tag}</span>
              <h4>${loc(a.title)}</h4>
              <p>${loc(a.body)}</p>
            </div>`
          ).join("")}
        </div>
      `;
      return;
    }

    if (activeSection === "knowledge") {
      const subTabs = [
        { id: "science", en: "Ancient Science", ta: "பண்டைய அறிவியல்" },
        { id: "archaeology", en: "Archaeology", ta: "அகழாய்வு" },
        { id: "map", en: "Cultural Map", ta: "பண்பாட்டு வரைபடம்" },
        { id: "compare", en: "Past vs Present", ta: "பண்டையம் vs நவீனம்" },
      ];
      if (!subTabs.some((t) => t.id === activeSubTab)) activeSubTab = "science";

      let bodyHtml = "";
      if (activeSubTab === "science") {
        bodyHtml = `<div class="hw-card-grid">${HW_ANCIENT_SCIENCE.map(
          (s) => `
          <div class="hw-info-card">
            <span class="hw-badge ${s.evidence === "fact" ? "fact" : "folklore"}">${s.tag}</span>
            <h4>${loc(s.title)}</h4>
            <p>${loc(s.body)}</p>
          </div>`
        ).join("")}</div>`;
      } else if (activeSubTab === "archaeology") {
        bodyHtml = `<div class="hw-card-grid">${HW_ARCHAEOLOGY.map(
          (a) => `
          <div class="hw-info-card">
            <span class="hw-badge">${a.tag}</span>
            <h4>${loc(a.title)}</h4>
            <p>${loc(a.body)}</p>
          </div>`
        ).join("")}</div>`;
      } else if (activeSubTab === "map") {
        const selectedPin = HW_MAP_PINS.find((p) => p.id === selectedPinId) || HW_MAP_PINS[0];
        bodyHtml = `
          <div class="hw-map-layout">
            <div class="hw-map-canvas">
              <svg viewBox="0 0 800 420" role="img" aria-label="Interactive Cultural World Map">
                <!-- Stylized continents -->
                <path d="M90 120l90-35 80 40 20 80-60 40-35 120-55-40-10-110-40-40z" fill="#3a6b6e" opacity="0.65"/>
                <path d="M350 95l125-15 110 25 145 30-25 85-65 30-55 55-45-35-35-25-25 60-65 40-45-55-15-95z" fill="#3d735f" opacity="0.65"/>
                <path d="M400 220l50-10 45 40-15 95-55 30-35-65z" fill="#4f825b" opacity="0.65"/>
                <path d="M625 280l85 10 25 60-65 30-55-35z" fill="#6b8054" opacity="0.6"/>
                ${HW_MAP_PINS.map((pin) => {
                  const isSel = pin.id === selectedPin.id;
                  return `
                    <g class="hw-map-pin" data-map-pin="${pin.id}">
                      <circle cx="${pin.x}" cy="${pin.y}" r="${isSel ? 11 : 7}" fill="${isSel ? "#F2BD42" : "#E07A5F"}" stroke="#fff" stroke-width="2.5"/>
                    </g>`;
                }).join("")}
              </svg>
            </div>
            <div class="hw-map-detail">
              <span class="hw-badge">${selectedPin.region} · ${selectedPin.cat} · ${selectedPin.era}</span>
              <h4 style="margin:10px 0 6px;font-size:1.2rem;">📍 ${loc(selectedPin.name)}</h4>
              <p class="muted" style="margin:0;">${loc(selectedPin.desc)}</p>
              <div style="margin-top:12px;display:flex;flex-wrap:wrap;gap:6px;">
                ${HW_MAP_PINS.map(
                  (pin) => `<button type="button" class="hw-tab ${pin.id === selectedPin.id ? "active" : ""}" data-map-pin="${pin.id}">${loc(pin.name)}</button>`
                ).join("")}
              </div>
            </div>
          </div>
        `;
      } else if (activeSubTab === "compare") {
        bodyHtml = HW_PAST_VS_PRESENT.map(
          (row) => `
          <div class="hw-compare-card">
            <h4 style="margin:0;">${loc(row.topic)}</h4>
            <div class="hw-compare-cols">
              <div class="hw-compare-box">
                <strong>${lang === "ta" ? "பண்டைய காலம்" : "Ancient"}</strong>
                <span>${loc(row.past)}</span>
              </div>
              <div class="hw-compare-box">
                <strong>${lang === "ta" ? "நவீன காலம்" : "Modern"}</strong>
                <span>${loc(row.present)}</span>
              </div>
            </div>
            <p class="muted" style="margin:0;font-size:0.86rem;"><strong>${lang === "ta" ? "ஏன் மாறியது?" : "Why it changed:"}</strong> ${loc(row.why)}</p>
          </div>`
        ).join("");
      }

      panel.innerHTML = `
        <div class="hw-tabs">
          ${subTabs.map((t) => `<button type="button" class="hw-tab ${activeSubTab === t.id ? "active" : ""}" data-hw-sub="${t.id}">${loc(t)}</button>`).join("")}
        </div>
        ${bodyHtml}
      `;
      return;
    }

    if (activeSection === "learning") {
      seedTutorWelcome();
      const subTabs = [
        { id: "tutor", en: "AI Heritage Tutor", ta: "AI ஆசிரியர்" },
        { id: "stories", en: "Stories & Legends", ta: "கதைகள் & தொன்மங்கள்" },
        { id: "centre", en: "Study Notes", ta: "படிப்புக் குறிப்புகள்" },
        { id: "journal", en: "My Heritage Journal", ta: "எனது குறிப்பேடு" },
        { id: "preserve", en: "Preservation", ta: "பாதுகாப்பு" },
      ];
      if (!subTabs.some((t) => t.id === activeSubTab)) activeSubTab = "tutor";

      let bodyHtml = "";
      if (activeSubTab === "tutor") {
        const prompts =
          lang === "ta"
            ? ["கீழடி பற்றி சொல்", "சங்க இலக்கியம்", "கல்லணை", "திராவிடக் கோயில்"]
            : ["Explain Keeladi", "Chola Kudavolai", "Dravidian vs Nagara", "Siddha vs modern science"];
        bodyHtml = `
          <div class="hw-tutor-box">
            <div class="hw-tutor-log" id="hwTutorLog">
              ${tutorMessages
                .map(
                  (m) => `
                <div class="hw-msg ${m.role}">
                  ${m.badge ? `<div style="font-size:0.72rem;font-weight:800;opacity:0.8;margin-bottom:3px;">${m.badge}</div>` : ""}
                  <div>${m.text}</div>
                  ${m.source ? `<div style="font-size:0.74rem;opacity:0.75;margin-top:4px;">Source: ${m.source}</div>` : ""}
                </div>`
                )
                .join("")}
            </div>
            <div class="hw-tabs" style="margin:0;">
              ${prompts.map((p) => `<button type="button" class="hw-tab" data-tutor-chip="${p}">${p}</button>`).join("")}
            </div>
            <div class="hw-tutor-input-row">
              <input id="hwTutorInput" type="text" placeholder="${lang === "ta" ? "தமிழ் அல்லது ஆங்கிலத்தில் கேள்வி கேளுங்கள்..." : "Ask a doubt in English or Tamil..."}"/>
              <button type="button" class="btn btn-primary btn-sm" id="hwTutorSendBtn">${lang === "ta" ? "அனுப்பு" : "Ask Tutor"}</button>
            </div>
          </div>
        `;
      } else if (activeSubTab === "stories") {
        bodyHtml = `<div class="hw-card-grid">${HW_STORIES.map(
          (st) => `
          <div class="hw-info-card">
            <span class="hw-badge ${st.labelType}">${loc(st.labelText)}</span>
            <h4>${loc(st.title)}</h4>
            <p>${loc(st.body)}</p>
          </div>`
        ).join("")}</div>`;
      } else if (activeSubTab === "centre") {
        const filtered = HW_STUDY_MATERIALS.filter(
          (m) => studyLevelFilter === "All" || m.level === studyLevelFilter
        );
        bodyHtml = `
          <div class="hw-tabs">
            ${["All", "School", "College"]
              .map(
                (lv) => `<button type="button" class="hw-tab ${studyLevelFilter === lv ? "active" : ""}" data-study-level="${lv}">${lv}</button>`
              )
              .join("")}
            <button type="button" class="btn btn-outline btn-sm" id="hwDownloadStudyBtn">⬇ ${lang === "ta" ? "பாடக்குறிப்பு (.txt)" : "Download Study Sheet (.txt)"}</button>
          </div>
          <div class="hw-card-grid">
            ${filtered
              .map(
                (m) => `
              <div class="hw-info-card">
                <span class="hw-badge">${m.level} · ${m.diff}</span>
                <h4>${loc(m.title)}</h4>
                <p>${loc(m.body)}</p>
              </div>`
              )
              .join("")}
          </div>
        `;
      } else if (activeSubTab === "journal") {
        bodyHtml = `
          <div class="hw-tutor-input-row" style="margin-bottom:12px;">
            <input id="hwJournalTitle" type="text" placeholder="${lang === "ta" ? "ஆய்வுத் தலைப்பு (எ.கா. என் ஊர் கோயில்)" : "Discovery title (e.g. Local Temple Notes)"}"/>
            <input id="hwJournalBody" type="text" placeholder="${lang === "ta" ? "நீங்கள் அறிந்த தகவல்..." : "What did you learn or observe?"}"/>
            <button type="button" class="btn btn-primary btn-sm" id="hwJournalAddBtn">${lang === "ta" ? "சேமி" : "Add Entry"}</button>
          </div>
          ${
            journalEntries.length === 0
              ? `<p class="muted">${lang === "ta" ? "இன்னும் குறிப்புகள் இல்லை. உங்கள் முதல் பாரம்பரியக் குறிப்பைச் சேர்க்கவும்!" : "Your Heritage Journal is empty. Record local traditions, elder stories, or museum discoveries here!"}</p>`
              : journalEntries
                  .map(
                    (e, i) => `
                <div class="hw-journal-item">
                  <div style="display:flex;justify-content:space-between;align-items:center;">
                    <strong>${e.title}</strong>
                    <button type="button" class="btn btn-text btn-sm danger" data-journal-del="${i}">✕</button>
                  </div>
                  <p class="muted" style="margin:4px 0 0;">${e.body}</p>
                  <small class="muted">${e.date}</small>
                </div>`
                  )
                  .join("")
          }
        `;
      } else if (activeSubTab === "preserve") {
        bodyHtml = HW_PRESERVATION_ITEMS.map(
          (item) => `
          <label class="hw-check-row">
            <input type="checkbox" data-preserve-id="${item.id}" ${preserveChecks[item.id] ? "checked" : ""}/>
            <span>${loc(item)}</span>
          </label>`
        ).join("");
      }

      panel.innerHTML = `
        <div class="hw-tabs">
          ${subTabs.map((t) => `<button type="button" class="hw-tab ${activeSubTab === t.id ? "active" : ""}" data-hw-sub="${t.id}">${loc(t)}</button>`).join("")}
        </div>
        ${bodyHtml}
      `;
    }
  }

  function renderReferences() {
    const el = document.getElementById("hwReferences");
    if (!el) return;
    el.innerHTML = HW_REFERENCES.map(
      (ref) => `
      <a class="hw-ref-link" href="${ref.url}" target="_blank" rel="noopener noreferrer">
        <strong>${ref.name} ↗</strong>
        <span>${loc(ref.desc)}</span>
      </a>`
    ).join("");
  }

  function renderAllHeritageWorld() {
    renderPillarsAndDaily();
    renderDashboardTiles();
    renderActivePanel();
    renderReferences();
  }

  document.addEventListener("click", (e) => {
    const secBtn = e.target.closest("[data-hw-sec]");
    if (secBtn) {
      activeSection = secBtn.getAttribute("data-hw-sec");
      activeSubTab = activeSection === "knowledge" ? "science" : "tutor";
      renderDashboardTiles();
      renderActivePanel();
      return;
    }

    const subBtn = e.target.closest("[data-hw-sub]");
    if (subBtn) {
      activeSubTab = subBtn.getAttribute("data-hw-sub");
      renderActivePanel();
      return;
    }

    const pinBtn = e.target.closest("[data-map-pin]");
    if (pinBtn) {
      selectedPinId = pinBtn.getAttribute("data-map-pin");
      renderActivePanel();
      return;
    }

    const levelBtn = e.target.closest("[data-study-level]");
    if (levelBtn) {
      studyLevelFilter = levelBtn.getAttribute("data-study-level");
      renderActivePanel();
      return;
    }

    const chip = e.target.closest("[data-tutor-chip]");
    if (chip) {
      const q = chip.getAttribute("data-tutor-chip");
      tutorMessages.push({ role: "user", text: q });
      tutorMessages.push(answerTutor(q));
      renderActivePanel();
      return;
    }

    if (e.target.id === "hwTutorSendBtn") {
      const input = document.getElementById("hwTutorInput");
      const q = (input && input.value.trim()) || "";
      if (!q) return;
      tutorMessages.push({ role: "user", text: q });
      tutorMessages.push(answerTutor(q));
      renderActivePanel();
      return;
    }

    if (e.target.id === "hwJournalAddBtn") {
      const tEl = document.getElementById("hwJournalTitle");
      const bEl = document.getElementById("hwJournalBody");
      const title = (tEl && tEl.value.trim()) || "";
      const body = (bEl && bEl.value.trim()) || "";
      if (!title || !body) return;
      journalEntries.unshift({ title, body, date: new Date().toLocaleDateString() });
      saveJson(JOURNAL_KEY, journalEntries);
      renderActivePanel();
      return;
    }

    const delBtn = e.target.closest("[data-journal-del]");
    if (delBtn) {
      const idx = Number(delBtn.getAttribute("data-journal-del"));
      journalEntries.splice(idx, 1);
      saveJson(JOURNAL_KEY, journalEntries);
      renderActivePanel();
      return;
    }

    if (e.target.id === "hwDownloadStudyBtn") {
      const lines = ["MARKIVA — Student Heritage Study Sheet", "=====================================", ""];
      HW_STUDY_MATERIALS.forEach((m) => {
        lines.push(`[${m.level} | ${m.diff}] ${loc(m.title)}`);
        lines.push(loc(m.body));
        lines.push("");
      });
      const blob = new Blob([lines.join("\n")], { type: "text/plain;charset=utf-8" });
      const url = URL.createObjectURL(blob);
      const a = document.createElement("a");
      a.href = url;
      a.download = "markiva-study-sheet.txt";
      a.click();
      URL.revokeObjectURL(url);
      return;
    }

    if (e.target.id === "langToggleBtn") {
      // Allow app.js to flip localStorage first, then re-render Heritage World
      setTimeout(renderAllHeritageWorld, 20);
    }
  });

  document.addEventListener("change", (e) => {
    const pid = e.target.getAttribute && e.target.getAttribute("data-preserve-id");
    if (pid) {
      preserveChecks[pid] = e.target.checked;
      saveJson(PRESERVE_KEY, preserveChecks);
    }
  });

  document.addEventListener("keydown", (e) => {
    if (e.key === "Enter" && e.target.id === "hwTutorInput") {
      const btn = document.getElementById("hwTutorSendBtn");
      if (btn) btn.click();
    }
  });

  renderAllHeritageWorld();
})();
