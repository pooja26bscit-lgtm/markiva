// Markiva — Offline Mobile App Shell Controller
// Adds a crisp 5-tab bottom navigation bar putting Books, Bookmarks, AI Guide (w/ Camera Scan + Dictionary),
// Heritage World, and Learn (Quiz/Game/Timeline/Gallery/Progress) FRONT AND CENTER — 100% OFFLINE.

(function () {
  const BOOKMARKS_KEY = "markiva_app_bookmarks_v1";
  const READ_KEY = "markiva_app_read_v1";

  let activeTab = "ai"; // Start right on AI Guide or Books? Let's make AI Guide & Books unmistakably visible; start on 'home' dashboard? Actually user said "no AI and not a feature what I needed" -> start on 'ai' OR 'books' with hero banner! 'ai' proves AI + Camera + Dictionary are RIGHT THERE immediately!
  let aiSubMode = "chat"; // chat | dictionary | scan
  let currentBookId = MARKIVA_BOOKS[0].id;
  let currentPageNum = 1;
  let savedBookmarks = loadJson(BOOKMARKS_KEY, []);
  let readPages = loadJson(READ_KEY, {});
  let dictQuery = "";
  let scanDataUrl = null;
  let scanLabel = "";
  let ocrBusy = false;

  const chatHistory = [];

  function loadJson(k, fb) {
    try {
      const v = localStorage.getItem(k);
      return v ? JSON.parse(v) : fb;
    } catch {
      return fb;
    }
  }

  function saveJson(k, v) {
    try {
      localStorage.setItem(k, JSON.stringify(v));
    } catch {}
  }

  function getLang() {
    try {
      const st = JSON.parse(localStorage.getItem("dhbe_state_v1") || "{}");
      if (st.lang === "ta" || st.lang === "en") return st.lang;
    } catch {}
    return document.documentElement.lang === "ta" ? "ta" : "en";
  }

  function L(obj) {
    if (typeof obj === "string") return obj;
    return obj[getLang()] || obj.en;
  }

  function toast(msg) {
    const el = document.getElementById("toast");
    if (!el) return;
    el.textContent = msg;
    el.hidden = false;
    setTimeout(() => {
      el.hidden = true;
    }, 2400);
  }

  // ---- FULL-INDEX OFFLINE AI ENGINE (ZERO INTERNET REQUIRED) ----
  const STOP = new Set([
    "the", "is", "a", "an", "of", "in", "to", "for", "on", "and", "or", "it",
    "this", "that", "with", "as", "at", "by", "from", "about", "what", "why",
    "how", "who", "where", "when", "does", "do", "did", "mean", "meaning",
    "define", "definition", "word", "explain", "help", "me", "understand",
    "can", "you", "please", "tell", "my", "doubt", "page", "book", "chapter",
    "are", "was", "were", "be", "not", "i", "we", "they", "their", "its",
  ]);

  function tokenize(text) {
    return (text || "")
      .toLowerCase()
      .replace(/[^\p{L}\p{N}\s-]/gu, " ")
      .split(/\s+/)
      .filter((w) => w.length >= 2 && !STOP.has(w));
  }

  function solveOffline(rawPrompt, opts = {}) {
    const prompt = (rawPrompt || "").trim();
    const lang = getLang();
    const tokens = tokenize(prompt);
    const lower = prompt.toLowerCase();

    if (!prompt && opts.imageUrl) {
      return {
        role: "ai",
        badge: lang === "ta" ? "ஸ்கேன் செய்யப்பட்ட பக்கம்" : "SCANNED PAGE",
        title: lang === "ta" ? "படம் இணைக்கப்பட்டது!" : "Textbook page captured!",
        text:
          lang === "ta"
            ? "உங்கள் பாடப்புத்தகப் படம் மேலே இணைக்கப்பட்டுள்ளது. இந்தப் பக்கத்தில் புரியாத வார்த்தை அல்லது வரியைக் கீழே தட்டச்சு செய்தால், ஆஃப்லைன் AI படத்துடன் எளிமையாக விளக்கும்."
            : "Your textbook page photo is attached above. Type or tap any unfamiliar word from the page below and I’ll explain it simply with a visual guide—100% offline.",
        art: "temple",
        palette: ["#8C2D19", "#D49B38"],
        caption: lang === "ta" ? "கீழடி, கல்வெட்டு, ஜெலிஜ் போன்ற சொற்களைத் தேடவும்" : "Try asking about Keeladi, Zellige, Kigumi, or Raga",
        chips: ["Keeladi", "Zellige", "Kigumi", "Kudavolai"],
      };
    }

    // 1. Glossary / Word Meaning match
    let bestGloss = null;
    let bestGScore = 0;
    for (const g of MARKIVA_GLOSSARY) {
      let s = 0;
      const tLower = g.term.toLowerCase();
      if (lower.includes(tLower) || tLower.includes(lower) && lower.length >= 3) s += 14;
      if (lower.includes(g.ta)) s += 14;
      for (const tok of tokens) {
        if (tLower.includes(tok)) s += 8;
        if (g.ta.includes(tok)) s += 8;
        if (g.meaningEn.toLowerCase().includes(tok)) s += 2;
      }
      if (s > bestGScore) {
        bestGScore = s;
        bestGloss = g;
      }
    }

    const asksMeaning =
      opts.forceWord ||
      lower.includes("mean") ||
      lower.includes("define") ||
      lower.includes("அர்த்தம்") ||
      lower.includes("பொருள்") ||
      tokens.length <= 2;

    if (bestGloss && (asksMeaning || bestGScore >= 8)) {
      return {
        role: "ai",
        badge: opts.imageUrl
          ? (lang === "ta" ? "ஸ்கேன் + பொருள்" : "SCANNED PAGE · WORD MEANING")
          : (lang === "ta" ? "சொல் பொருள்" : "WORD MEANING"),
        title: `${bestGloss.term} · ${bestGloss.ta}`,
        pron: bestGloss.pron,
        text: lang === "ta" ? bestGloss.meaningTa : bestGloss.meaningEn,
        example: bestGloss.example,
        art: bestGloss.art,
        palette: bestGloss.color,
        caption: lang === "ta" ? `${bestGloss.term} — காட்சி விளக்கம்` : `Visual guide: ${bestGloss.term}`,
        bookId: bestGloss.bookId,
        page: bestGloss.page,
        chips: ["Show another word", "Keeladi", "Kudavolai", "Raga"],
      };
    }

    // 2. Search across ALL Markiva Books pages
    let bestBook = null;
    let bestPage = null;
    let bestBScore = 0;
    for (const b of MARKIVA_BOOKS) {
      for (const p of b.pages) {
        const hay = `${p.chapter.en} ${p.chapter.ta} ${p.topics.join(" ")} ${p.text.en} ${p.text.ta} ${p.highlight.en} ${b.title.en}`.toLowerCase();
        let s = 0;
        for (const tok of tokens) {
          if (p.chapter.en.toLowerCase().includes(tok) || p.chapter.ta.includes(tok)) s += 7;
          if (p.topics.some((t) => t.toLowerCase().includes(tok))) s += 6;
          if (hay.includes(tok)) s += 2;
        }
        if (s > bestBScore) {
          bestBScore = s;
          bestBook = b;
          bestPage = p;
        }
      }
    }

    if (bestPage && bestBScore >= 3) {
      return {
        role: "ai",
        badge: opts.imageUrl
          ? (lang === "ta" ? "ஸ்கேன் செய்யப்பட்ட விளக்கம்" : "SCANNED PAGE EXPLAINED")
          : (lang === "ta" ? "புத்தக ஐய விளக்கம்" : "BOOK DOUBT CLARIFIED"),
        title: L(bestPage.chapter),
        text: `${L(bestPage.text)}\n\n${lang === "ta" ? "முக்கிய குறிப்பு:" : "Key takeaway:"} ${L(bestPage.highlight)}`,
        art: bestPage.art,
        palette: bestBook.palette,
        caption: `${L(bestBook.title)} · ${lang === "ta" ? "பக்கம்" : "Page"} ${bestPage.page} (${bestPage.era})`,
        bookId: bestBook.id,
        page: bestPage.page,
        chips: bestPage.topics.slice(0, 3),
      };
    }

    // 3. Search existing HERITAGE_ITEMS (Taj Mahal, Red Fort, Hampi, Mahabalipuram, Festivals, Dances, Personalities)
    if (typeof HERITAGE_ITEMS !== "undefined") {
      let bestItem = null;
      let bestIScore = 0;
      for (const item of HERITAGE_ITEMS) {
        const hay = `${item.title.en} ${item.title.ta} ${item.summary.en} ${item.summary.ta} ${item.location.en} ${item.facts.en.join(" ")}`.toLowerCase();
        let s = 0;
        for (const tok of tokens) {
          if (item.title.en.toLowerCase().includes(tok) || item.title.ta.includes(tok)) s += 8;
          if (hay.includes(tok)) s += 2;
        }
        if (s > bestIScore) {
          bestIScore = s;
          bestItem = item;
        }
      }
      if (bestItem && bestIScore >= 3) {
        const facts = L(bestItem.facts).slice(0, 2).map((f) => "• " + f).join("\n");
        return {
          role: "ai",
          badge: lang === "ta" ? "பாரம்பரிய விளக்கம்" : "HERITAGE EXPLAINED",
          title: L(bestItem.title),
          text: `${L(bestItem.summary)}\n\n${facts}`,
          art: bestItem.art,
          palette: bestItem.palette,
          caption: `${L(bestItem.location)} · ${L(bestItem.era)}`,
          chips: ["Taj Mahal", "Mahabalipuram", "Hampi", "Pongal"],
        };
      }
    }

    // 4. Honest helpful offline guidance
    return {
      role: "ai",
      badge: lang === "ta" ? "ஆஃப்லைன் AI வழிகாட்டி" : "OFFLINE AI GUIDE",
      title: lang === "ta" ? "இந்தத் தலைப்புகளை முயற்சிக்கவும்" : "Try these heritage topics offline",
      text:
        lang === "ta"
          ? `"${prompt}" பற்றி நேரடி ஆஃப்லைன் குறிப்பு கிடைக்கவில்லை. கீழடி, கல்வெட்டு, குடவோலை, தாஜ்மஹால், மாமல்லபுரம், ஹம்பி, ஜெலிஜ், கிகுமி, ராகம், பொங்கல் அல்லது ஆர்யபட்டா பற்றி கேளுங்கள் — உடனே படத்துடன் விளக்குவேன்!`
          : `I didn't find an exact offline entry for "${prompt}" yet. Because Markiva works 100% offline with zero internet, try asking about Keeladi, Kalvettu, Kudavolai, Taj Mahal, Mahabalipuram, Hampi, Zellige, Kigumi, Raga, Zari, Pongal, or Aryabhata—and I’ll answer instantly with a visual guide!`,
      art: "temple",
      palette: ["#9C3D28", "#C8932E"],
      caption: lang === "ta" ? "22+ சொல் பொருள் + 3 முழுப் புத்தகங்கள் ஆஃப்லைனில் உள்ளன" : "22+ illustrated definitions & 3 heritage books available offline",
      chips: ["Keeladi", "Zellige", "Kigumi", "Raga", "Taj Mahal"],
    };
  }

  function seedChat() {
    if (chatHistory.length > 0) return;
    const lang = getLang();
    chatHistory.push({
      role: "ai",
      badge: lang === "ta" ? "100% ஆஃப்லைன் AI" : "100% OFFLINE AI GUIDE",
      title: lang === "ta" ? "வணக்கம்! நான் உங்கள் மார்கிவா AI" : "Ask doubts, word meanings, or scan a page",
      text:
        lang === "ta"
          ? "இணையம் இல்லாமலே தமிழ் & இந்தியப் பாரம்பரியப் புத்தகங்கள், சொல் பொருள், மற்றும் கேமரா மூலம் ஸ்கேன் செய்த பாடப்புத்தகப் பக்கங்களுக்குப் படத்துடன் விளக்கம் தருவேன்!"
          : "Works completely offline with zero internet! Ask any doubt about your heritage books, look up word meanings with pronunciation, or scan a textbook page with your camera to get a visual explanation.",
      art: "mahabalipuram",
      palette: ["#8C2D19", "#D49B38"],
      caption: lang === "ta" ? "இணையம் தேவையில்லை — முழு ஆஃப்லைன்" : "Offline illustrated study guide ready",
      chips: ["What does Keeladi mean?", "Explain Kudavolai", "What is Zellige?", "Explain Raga"],
    });
  }

  function togglePageBookmark(book, page, note = "") {
    const id = `${book.id}_p${page.page}`;
    const idx = savedBookmarks.findIndex((b) => b.id === id);
    if (idx >= 0) {
      savedBookmarks.splice(idx, 1);
      toast(getLang() === "ta" ? "புக்மார்க் நீக்கப்பட்டது" : "Bookmark removed");
    } else {
      savedBookmarks.unshift({
        id,
        bookId: book.id,
        bookTitle: L(book.title),
        page: page.page,
        chapter: L(page.chapter),
        topic: page.topics[0],
        highlight: L(page.highlight),
        note,
        auto: false,
      });
      toast(getLang() === "ta" ? "பக்கம் புக்மார்க் செய்யப்பட்டது!" : "Page bookmarked!");
    }
    saveJson(BOOKMARKS_KEY, savedBookmarks);
    renderShell();
  }

  function markPageRead(book, page) {
    readPages[book.id] = readPages[book.id] || [];
    const first = !readPages[book.id].includes(page.page);
    if (first) {
      readPages[book.id].push(page.page);
      saveJson(READ_KEY, readPages);
      if (page.featured) {
        const id = `${book.id}_p${page.page}`;
        if (!savedBookmarks.some((b) => b.id === id)) {
          savedBookmarks.unshift({
            id,
            bookId: book.id,
            bookTitle: L(book.title),
            page: page.page,
            chapter: L(page.chapter),
            topic: page.topics[0],
            highlight: L(page.highlight),
            note: "Auto-bookmarked by Markiva while reading this key topic.",
            auto: true,
          });
          saveJson(BOOKMARKS_KEY, savedBookmarks);
          toast(getLang() === "ta" ? "முக்கியத் தலைப்பு தானாகச் சேமிக்கப்பட்டது!" : "Key topic auto-bookmarked!");
        }
      }
    }
  }

  // ---- RENDER APP WORKSPACE ABOVE LEGACY SECTIONS ----
  function mountWorkspace() {
    if (document.getElementById("markivaAppBar")) return;

    const bar = document.createElement("div");
    bar.id = "markivaAppBar";
    bar.className = "mk-workspace";
    const main = document.querySelector("main");
    main.parentNode.insertBefore(bar, main);

    const nav = document.createElement("nav");
    nav.id = "mkBottomNav";
    nav.className = "mk-bottom-nav";
    nav.setAttribute("aria-label", "Markiva App Navigation");
    document.body.appendChild(nav);

    document.body.classList.add("mk-mobile-shell");
    seedChat();
    renderShell();
  }

  function renderShell() {
    const lang = getLang();
    const workspace = document.getElementById("markivaAppBar");
    const main = document.querySelector("main");
    const nav = document.getElementById("mkBottomNav");
    if (!workspace || !main || !nav) return;

    // Show our dedicated offline app view for AI, Books, and Bookmarks;
    // Show the full Heritage World & Quiz/Timeline/Gallery <main> for World & Learn!
    if (activeTab === "world" || activeTab === "learn") {
      workspace.hidden = true;
      main.hidden = false;
      const targetId = activeTab === "world" ? "heritage-world" : "quiz";
      const el = document.getElementById(targetId);
      if (el) el.scrollIntoView({ behavior: "smooth", block: "start" });
    } else {
      main.hidden = true;
      workspace.hidden = false;
      if (activeTab === "ai") workspace.innerHTML = renderAiView(lang);
      if (activeTab === "books") workspace.innerHTML = renderBooksView(lang);
      if (activeTab === "bookmarks") workspace.innerHTML = renderBookmarksView(lang);
    }

    const tabs = [
      { id: "books", icon: "📖", label: lang === "ta" ? "புத்தகங்கள்" : "Books" },
      { id: "bookmarks", icon: "🔖", label: lang === "ta" ? "சேமித்தவை" : "Saved", count: savedBookmarks.length },
      { id: "ai", icon: "✨", label: lang === "ta" ? "AI உதவி" : "AI Guide", featured: true },
      { id: "world", icon: "🌍", label: lang === "ta" ? "உலகம்" : "World" },
      { id: "learn", icon: "🏆", label: lang === "ta" ? "கற்றல்" : "Learn" },
    ];

    nav.innerHTML = tabs
      .map(
        (t) => `
      <button type="button" class="mk-nav-btn ${activeTab === t.id ? "active" : ""} ${t.featured ? "featured" : ""}" data-mk-tab="${t.id}">
        <span class="mk-nav-icon">${t.icon}${t.count ? `<b class="mk-nav-badge">${t.count}</b>` : ""}</span>
        <span class="mk-nav-label">${t.label}</span>
      </button>`
      )
      .join("");
  }

  function renderAiView(lang) {
    const subTabs = [
      { id: "chat", label: lang === "ta" ? "💬 AI கேள்வி" : "💬 Ask AI" },
      { id: "dictionary", label: lang === "ta" ? "📘 சொல் பொருள்" : "📘 Dictionary" },
      { id: "scan", label: lang === "ta" ? "📷 பக்கம் ஸ்கேன்" : "📷 Scan Page" },
    ];

    let inner = "";
    if (aiSubMode === "chat") {
      inner = `
        <div class="mk-chat-list" id="mkChatList">
          ${chatHistory
            .map((m) =>
              m.role === "user"
                ? `<div class="mk-bubble user">
                    ${m.imageUrl ? `<img src="${m.imageUrl}" class="mk-scan-thumb" alt="Scanned page"/>` : ""}
                    <div>${m.text}</div>
                   </div>`
                : `<div class="mk-bubble ai">
                    <div class="mk-badge">${m.badge}</div>
                    <h4>${m.title}</h4>
                    ${m.pron ? `<div class="mk-pron">🔊 ${m.pron}</div>` : ""}
                    <p class="mk-pre">${m.text}</p>
                    ${m.example ? `<div class="mk-example">“${m.example}”</div>` : ""}
                    ${
                      m.art
                        ? `<div class="mk-visual">
                             ${createHeritageSvg(m.art, m.palette)}
                             <div class="mk-visual-cap">${m.caption || ""}</div>
                           </div>`
                        : ""
                    }
                    <div class="mk-ai-actions">
                      ${
                        m.bookId
                          ? `<button type="button" class="btn btn-outline btn-sm" data-mk-open-book="${m.bookId}" data-mk-open-page="${m.page}">📖 ${lang === "ta" ? "பக்கம் திற" : "Open Page"} ${m.page}</button>`
                          : ""
                      }
                    </div>
                    ${
                      m.chips && m.chips.length
                        ? `<div class="mk-chips">${m.chips.map((c) => `<button type="button" class="mk-chip" data-mk-ask="${c}">${c}</button>`).join("")}</div>`
                        : ""
                    }
                   </div>`
            )
            .join("")}
        </div>
        <div class="mk-composer">
          <button type="button" class="icon-btn" data-mk-aisub="scan" title="Scan textbook page">📷</button>
          <input id="mkAiInput" type="text" placeholder="${lang === "ta" ? "புத்தக ஐயம் அல்லது சொல் கேளுங்கள்..." : "Ask a book doubt or word meaning..."}" />
          <button type="button" class="btn btn-primary btn-sm" id="mkAiSendBtn">${lang === "ta" ? "கேள்" : "Ask"}</button>
        </div>
      `;
    } else if (aiSubMode === "dictionary") {
      const q = dictQuery.trim().toLowerCase();
      const list = MARKIVA_GLOSSARY.filter(
        (g) =>
          !q ||
          g.term.toLowerCase().includes(q) ||
          g.ta.includes(q) ||
          g.meaningEn.toLowerCase().includes(q) ||
          g.meaningTa.includes(q)
      );
      inner = `
        <div class="mk-dict-search">
          <input id="mkDictInput" type="search" value="${dictQuery}" placeholder="${lang === "ta" ? "சொல் தேடுக (எ.கா. கீழடி, ஜெலிஜ், ராகம்)..." : "Search word (e.g. Keeladi, Zellige, Raga)..."}"/>
        </div>
        <div class="mk-dict-grid">
          ${list
            .map(
              (g) => `
            <div class="mk-dict-card">
              <div class="mk-dict-art">${createHeritageSvg(g.art, g.color)}</div>
              <div class="mk-dict-body">
                <strong>${g.term} · ${g.ta}</strong>
                <div class="mk-pron">🔊 ${g.pron}</div>
                <p>${lang === "ta" ? g.meaningTa : g.meaningEn}</p>
                <div class="mk-ai-actions">
                  <button type="button" class="btn btn-soft btn-sm" data-mk-word="${g.term}">✨ ${lang === "ta" ? "படத்துடன் விளக்கு" : "Ask AI"}</button>
                  <button type="button" class="btn btn-text btn-sm" data-mk-open-book="${g.bookId}" data-mk-open-page="${g.page}">p.${g.page}</button>
                </div>
              </div>
            </div>`
            )
            .join("")}
        </div>
      `;
    } else {
      inner = `
        <div class="mk-scan-card">
          <h3>📷 ${lang === "ta" ? "பாடப்புத்தகப் பக்கத்தை ஸ்கேன் செய்க" : "Scan Textbook Page (Offline)"}</h3>
          <p class="muted">${lang === "ta" ? "உங்கள் போன் கேமராவில் படம் எடுத்துப் புரியாத சொல்லைக் கேளுங்கள். ஆண்ட்ராய்டு சாதனத்தில் ML Kit ஆஃப்லைன் OCR தானாக எழுத்துகளைப் படிக்கும்!" : "Capture a photo with your phone camera or pick from gallery. On Android, built-in offline OCR reads text straight from the page—zero internet needed."}</p>
          <div class="mk-scan-btns">
            <label class="btn btn-primary btn-sm mk-file-btn">
              📷 ${lang === "ta" ? "கேமரா திற" : "Open Camera"}
              <input id="mkCameraInput" type="file" accept="image/*" capture="environment" hidden />
            </label>
            <label class="btn btn-outline btn-sm mk-file-btn">
              🖼️ ${lang === "ta" ? "கேலரி" : "Gallery"}
              <input id="mkGalleryInput" type="file" accept="image/*" hidden />
            </label>
          </div>
          ${
            scanDataUrl
              ? `<div class="mk-scan-preview">
                   <img src="${scanDataUrl}" alt="Scanned textbook page"/>
                   <div class="mk-pron">${ocrBusy ? "⏳ Reading text offline..." : scanLabel}</div>
                 </div>`
              : ""
          }
          <textarea id="mkScanText" class="note-box" rows="3" placeholder="${lang === "ta" ? "ஸ்கேன் செய்த பக்கத்தின் புரியாத வார்த்தை அல்லது வரி..." : "Extracted text appears here — or type the confusing word/line..."}">${scanLabel && !ocrBusy ? "" : ""}</textarea>
          <button type="button" class="btn btn-primary" id="mkScanExplainBtn">✨ ${lang === "ta" ? "படத்துடன் விளக்கம் பெறு" : "Clarify with Visual Guide"}</button>
          <div class="mk-chips" style="margin-top:14px;">
            <span class="muted" style="font-size:0.82rem;width:100%;">${lang === "ta" ? "உடனே சோதிக்க மாதிரிப் பக்கங்கள்:" : "Quick sample pages:"}</span>
            <button type="button" class="mk-chip" data-mk-sample="Keeladi">Keeladi &amp; Tamil-Brahmi</button>
            <button type="button" class="mk-chip" data-mk-sample="Zellige">Alhambra Zellige</button>
            <button type="button" class="mk-chip" data-mk-sample="Nixtamalization">Nixtamalization</button>
          </div>
        </div>
      `;
    }

    return `
      <div class="container mk-container">
        <div class="mk-head">
          <div>
            <span class="mk-offline-pill">● ${lang === "ta" ? "ஆஃப்லைன் இயக்கம்" : "100% OFFLINE"}</span>
            <h2>${lang === "ta" ? "மார்கிவா AI வழிகாட்டி & ஸ்கேனர்" : "Markiva AI Guide & Scanner"}</h2>
          </div>
        </div>
        <div class="mk-subtabs">
          ${subTabs.map((s) => `<button type="button" class="hw-tab ${aiSubMode === s.id ? "active" : ""}" data-mk-aisub="${s.id}">${s.label}</button>`).join("")}
        </div>
        ${inner}
      </div>
    `;
  }

  function renderBooksView(lang) {
    const book = MARKIVA_BOOKS.find((b) => b.id === currentBookId) || MARKIVA_BOOKS[0];
    const page = book.pages.find((p) => p.page === currentPageNum) || book.pages[0];
    const isSaved = savedBookmarks.some((b) => b.id === `${book.id}_p${page.page}`);

    return `
      <div class="container mk-container">
        <div class="mk-head">
          <div>
            <span class="mk-offline-pill">📚 ${lang === "ta" ? "தானியங்கி புக்மார்க்" : "SMART AUTO-BOOKMARK"}</span>
            <h2>${lang === "ta" ? "பண்பாட்டுப் புத்தக வாசிப்பான்" : "Heritage Books & Reader"}</h2>
          </div>
        </div>
        <div class="mk-book-strip">
          ${MARKIVA_BOOKS.map(
            (b) => `
            <button type="button" class="mk-book-card ${b.id === book.id ? "active" : ""}" data-mk-book="${b.id}">
              <strong>${L(b.title)}</strong>
              <span>${b.pages.length} ${lang === "ta" ? "பக்கங்கள்" : "pages"}</span>
            </button>`
          ).join("")}
        </div>

        <article class="mk-reader">
          <div class="mk-reader-art">
            ${createHeritageSvg(page.art, book.palette)}
            <button type="button" class="save-fab ${isSaved ? "saved" : ""}" id="mkReaderBookmarkBtn" title="Bookmark page">
              ${isSaved ? "★" : "☆"}
            </button>
          </div>
          <div class="mk-reader-body">
            <div class="card-meta">${L(book.title)} · ${lang === "ta" ? "பக்கம்" : "Page"} ${page.page}/${book.pages.length} · ${page.era}</div>
            <h3>${L(page.chapter)}</h3>
            <p class="mk-reader-text">${L(page.text)}</p>
            <div class="mk-highlight">“${L(page.highlight)}”</div>
            <div class="mk-chips">
              ${page.topics.map((t) => `<button type="button" class="mk-chip" data-mk-word="${t}">✨ ${t}</button>`).join("")}
            </div>
            <div class="mk-reader-nav">
              <button type="button" class="btn btn-outline btn-sm" id="mkPrevPage" ${page.page <= 1 ? "disabled" : ""}>← ${lang === "ta" ? "முந்தைய" : "Prev"}</button>
              <button type="button" class="btn btn-soft btn-sm" data-mk-ask="${L(page.chapter)}">✨ ${lang === "ta" ? "AI விளக்கம்" : "Explain w/ AI"}</button>
              <button type="button" class="btn btn-primary btn-sm" id="mkNextPage" ${page.page >= book.pages.length ? "disabled" : ""}>${lang === "ta" ? "அடுத்த" : "Next"} →</button>
            </div>
          </div>
        </article>
      </div>
    `;
  }

  function renderBookmarksView(lang) {
    return `
      <div class="container mk-container">
        <div class="mk-head">
          <div>
            <h2>🔖 ${lang === "ta" ? "சேமித்த புக்மார்க்குகள்" : "Saved Bookmarks"} (${savedBookmarks.length})</h2>
          </div>
          <button type="button" class="btn btn-outline btn-sm" id="mkExportSaved">⬇ Export .txt</button>
        </div>
        ${
          savedBookmarks.length === 0
            ? `<div class="panel-card"><p class="muted">${lang === "ta" ? "இன்னும் புக்மார்க் இல்லை. புத்தகங்களைப் படிக்கும்போது முக்கியத் தலைப்புகள் தானாகவே இங்கே சேமிக்கப்படும்!" : "No saved bookmarks yet. Open Books to read—key heritage pages auto-bookmark right here!"}</p></div>`
            : `<div class="mk-dict-grid">
                ${savedBookmarks
                  .map(
                    (b) => `
                  <div class="panel-card">
                    <span class="hw-badge ${b.auto ? "fact" : ""}">${b.auto ? "AUTO-SAVED" : "SAVED"} · ${b.topic}</span>
                    <h4 style="margin:8px 0 4px;">${b.chapter}</h4>
                    <div class="card-meta">${b.bookTitle} · p.${b.page}</div>
                    <p class="muted" style="font-size:0.88rem;">“${b.highlight}”</p>
                    <div class="mk-ai-actions">
                      <button type="button" class="btn btn-primary btn-sm" data-mk-open-book="${b.bookId}" data-mk-open-page="${b.page}">📖 ${lang === "ta" ? "திற" : "Open"}</button>
                      <button type="button" class="btn btn-text btn-sm danger" data-mk-del-bm="${b.id}">✕</button>
                    </div>
                  </div>`
                  )
                  .join("")}
               </div>`
        }
      </div>
    `;
  }

  function handleAsk(raw, opts = {}) {
    const text = (raw || "").trim();
    if (!text && !opts.imageUrl) return;
    chatHistory.push({ role: "user", text: text || "Explain this scanned textbook page", imageUrl: opts.imageUrl });
    chatHistory.push(solveOffline(text, opts));
    activeTab = "ai";
    aiSubMode = "chat";
    renderShell();
    const list = document.getElementById("mkChatList");
    if (list) list.scrollTop = list.scrollHeight;
  }

  async function processScannedFile(file) {
    if (!file) return;
    const reader = new FileReader();
    reader.onload = async () => {
      scanDataUrl = reader.result;
      scanLabel = `Attached: ${file.name || "camera_page.jpg"}`;
      ocrBusy = false;

      // Call native Android offline ML Kit OCR bridge when running inside Markiva APK!
      if (window.MarkivaAndroidOcr && typeof window.MarkivaAndroidOcr.recognizeBase64 === "function") {
        ocrBusy = true;
        renderShell();
        try {
          const base64 = String(scanDataUrl).split(",")[1] || "";
          const extracted = await new Promise((resolve) => {
            const reqId = `ocr_${Date.now()}`;
            const timer = setTimeout(() => resolve(""), 15000);
            window.__markivaOcrResult = (id, text) => {
              if (id === reqId) {
                clearTimeout(timer);
                resolve(text || "");
              }
            };
            window.MarkivaAndroidOcr.recognizeBase64(reqId, base64);
          });
          ocrBusy = false;
          scanLabel = extracted.trim()
            ? "✓ Text read offline from page!"
            : "Photo ready — type a tricky word below";
          renderShell();
          const box = document.getElementById("mkScanText");
          if (box && extracted.trim()) {
            box.value = extracted.trim();
          }
        } catch {
          ocrBusy = false;
          scanLabel = "Photo ready — type a tricky word below";
        }
      }
      renderShell();
    };
    reader.readAsDataURL(file);
  }

  // Event delegation
  document.addEventListener("click", (e) => {
    const tabBtn = e.target.closest("[data-mk-tab]");
    if (tabBtn) {
      activeTab = tabBtn.getAttribute("data-mk-tab");
      if (activeTab === "books") {
        const b = MARKIVA_BOOKS.find((x) => x.id === currentBookId) || MARKIVA_BOOKS[0];
        const p = b.pages.find((x) => x.page === currentPageNum) || b.pages[0];
        markPageRead(b, p);
      }
      renderShell();
      window.scrollTo({ top: 0, behavior: "smooth" });
      return;
    }

    const subBtn = e.target.closest("[data-mk-aisub]");
    if (subBtn) {
      aiSubMode = subBtn.getAttribute("data-mk-aisub");
      renderShell();
      return;
    }

    const wordBtn = e.target.closest("[data-mk-word]");
    if (wordBtn) {
      handleAsk(`What does ${wordBtn.getAttribute("data-mk-word")} mean?`, { forceWord: true });
      return;
    }

    const askChip = e.target.closest("[data-mk-ask]");
    if (askChip) {
      handleAsk(askChip.getAttribute("data-mk-ask"));
      return;
    }

    if (e.target.id === "mkAiSendBtn") {
      const inp = document.getElementById("mkAiInput");
      handleAsk(inp ? inp.value : "");
      return;
    }

    const bookBtn = e.target.closest("[data-mk-book]");
    if (bookBtn) {
      currentBookId = bookBtn.getAttribute("data-mk-book");
      currentPageNum = 1;
      const b = MARKIVA_BOOKS.find((x) => x.id === currentBookId);
      markPageRead(b, b.pages[0]);
      renderShell();
      return;
    }

    const openBookBtn = e.target.closest("[data-mk-open-book]");
    if (openBookBtn) {
      currentBookId = openBookBtn.getAttribute("data-mk-open-book");
      currentPageNum = Number(openBookBtn.getAttribute("data-mk-open-page") || 1);
      activeTab = "books";
      const b = MARKIVA_BOOKS.find((x) => x.id === currentBookId);
      if (b) markPageRead(b, b.pages[currentPageNum - 1] || b.pages[0]);
      renderShell();
      return;
    }

    if (e.target.id === "mkPrevPage" && currentPageNum > 1) {
      currentPageNum--;
      const b = MARKIVA_BOOKS.find((x) => x.id === currentBookId);
      markPageRead(b, b.pages[currentPageNum - 1]);
      renderShell();
      return;
    }

    if (e.target.id === "mkNextPage") {
      const b = MARKIVA_BOOKS.find((x) => x.id === currentBookId);
      if (b && currentPageNum < b.pages.length) {
        currentPageNum++;
        markPageRead(b, b.pages[currentPageNum - 1]);
        renderShell();
      }
      return;
    }

    if (e.target.id === "mkReaderBookmarkBtn") {
      const b = MARKIVA_BOOKS.find((x) => x.id === currentBookId);
      togglePageBookmark(b, b.pages[currentPageNum - 1]);
      return;
    }

    const delBm = e.target.closest("[data-mk-del-bm]");
    if (delBm) {
      savedBookmarks = savedBookmarks.filter((b) => b.id !== delBm.getAttribute("data-mk-del-bm"));
      saveJson(BOOKMARKS_KEY, savedBookmarks);
      renderShell();
      return;
    }

    if (e.target.id === "mkScanExplainBtn") {
      const box = document.getElementById("mkScanText");
      handleAsk(box ? box.value : "", { imageUrl: scanDataUrl });
      scanDataUrl = null;
      return;
    }

    const sampleBtn = e.target.closest("[data-mk-sample]");
    if (sampleBtn) {
      const topic = sampleBtn.getAttribute("data-mk-sample");
      handleAsk(`Explain ${topic} from this textbook page`, { forceWord: true });
      return;
    }

    if (e.target.id === "mkExportSaved") {
      const lines = ["MARKIVA — Saved Bookmarks", "=========================", ""];
      savedBookmarks.forEach((b) => {
        lines.push(`• ${b.bookTitle} (p.${b.page}) — ${b.chapter}`);
        lines.push(`  "${b.highlight}"`);
        lines.push("");
      });
      const blob = new Blob([lines.join("\n")], { type: "text/plain;charset=utf-8" });
      const url = URL.createObjectURL(blob);
      const a = document.createElement("a");
      a.href = url;
      a.download = "markiva-saved-bookmarks.txt";
      a.click();
      URL.revokeObjectURL(url);
      return;
    }

    if (e.target.id === "langToggleBtn") {
      setTimeout(renderShell, 25);
    }
  });

  document.addEventListener("input", (e) => {
    if (e.target.id === "mkDictInput") {
      dictQuery = e.target.value;
      renderShell();
      const inp = document.getElementById("mkDictInput");
      if (inp) {
        inp.focus();
        inp.setSelectionRange(dictQuery.length, dictQuery.length);
      }
    }
  });

  document.addEventListener("change", (e) => {
    if (e.target.id === "mkCameraInput" || e.target.id === "mkGalleryInput") {
      processScannedFile(e.target.files && e.target.files[0]);
    }
  });

  document.addEventListener("keydown", (e) => {
    if (e.key === "Enter" && e.target.id === "mkAiInput") {
      const btn = document.getElementById("mkAiSendBtn");
      if (btn) btn.click();
    }
  });

  window.addEventListener("DOMContentLoaded", mountWorkspace);
  if (document.readyState !== "loading") mountWorkspace();
})();
