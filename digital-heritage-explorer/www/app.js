// Digital Heritage Bookmark Explorer — Interactive Application Logic

(function () {
  const STORAGE_KEY = "dhbe_state_v1";

  const defaultState = {
    lang: "en",
    theme: "light",
    bookmarks: [], // array of item ids
    notes: {}, // { [itemId]: string }
    explored: [], // array of item ids
    timelineVisited: [], // array of timeline ids
    quizBest: 0,
    gameHigh: 0,
  };

  let state = loadState();
  let activeCategory = "all";
  let showSavedOnly = false;
  let searchQuery = "";

  // Quiz session state
  let quizIndex = 0;
  let quizScore = 0;
  let quizAnswered = false;
  let quizFinished = false;

  // Game session state
  let gameIndex = 0;
  let gameScore = 0;
  let gameStreak = 0;
  let gameHintVisible = false;
  let gameAnswered = false;
  let gameFinished = false;

  function loadState() {
    try {
      const raw = localStorage.getItem(STORAGE_KEY);
      if (!raw) return { ...defaultState };
      return { ...defaultState, ...JSON.parse(raw) };
    } catch {
      return { ...defaultState };
    }
  }

  function saveState() {
    try {
      localStorage.setItem(STORAGE_KEY, JSON.stringify(state));
    } catch {
      // ignore quota/privacy errors
    }
  }

  function t(key) {
    return (I18N[state.lang] && I18N[state.lang][key]) || I18N.en[key] || key;
  }

  function localize(obj) {
    if (typeof obj === "string") return obj;
    return obj[state.lang] || obj.en;
  }

  let toastTimer = null;
  function showToast(msg) {
    const el = document.getElementById("toast");
    el.textContent = msg;
    el.hidden = false;
    clearTimeout(toastTimer);
    toastTimer = setTimeout(() => {
      el.hidden = true;
    }, 2400);
  }

  function applyTheme() {
    document.documentElement.setAttribute("data-theme", state.theme);
    const btn = document.getElementById("themeToggleBtn");
    btn.textContent = state.theme === "dark" ? "☀️" : "🌙";
  }

  function applyStaticTranslations() {
    document.documentElement.lang = state.lang;
    document.querySelectorAll("[data-i18n]").forEach((el) => {
      const key = el.getAttribute("data-i18n");
      el.textContent = t(key);
    });
    document.querySelectorAll("[data-i18n-placeholder]").forEach((el) => {
      const key = el.getAttribute("data-i18n-placeholder");
      el.setAttribute("placeholder", t(key));
    });
    const showSavedBtn = document.getElementById("showSavedOnlyBtn");
    showSavedBtn.textContent = showSavedOnly ? t("showAll") : t("showSavedOnly");
  }

  function renderHeroFeatured() {
    const featured = HERITAGE_ITEMS[0]; // Taj Mahal highlight
    const isSaved = state.bookmarks.includes(featured.id);
    const container = document.getElementById("heroFeaturedCard");
    container.innerHTML = `
      <div class="plate-wrap" data-open-id="${featured.id}">
        ${createHeritageSvg(featured.art, featured.palette)}
        <span class="plate-badge">${localize(featured.era)}</span>
        <button type="button" class="save-fab ${isSaved ? "saved" : ""}" data-toggle-save="${featured.id}" aria-label="Bookmark">
          ${isSaved ? "★" : "☆"}
        </button>
      </div>
      <div class="featured-card-body">
        <div class="card-meta">📍 ${localize(featured.location)}</div>
        <h3 class="card-title">${localize(featured.title)}</h3>
        <p class="card-desc">${localize(featured.summary)}</p>
        <div class="card-actions">
          <button type="button" class="btn btn-primary btn-sm" data-open-id="${featured.id}">${t("readMore")}</button>
          <button type="button" class="btn btn-text btn-sm" data-toggle-save="${featured.id}">
            ${isSaved ? "🔖 " + t("savedLabel") : "＋ " + t("saveLabel")}
          </button>
        </div>
      </div>
    `;
  }

  function renderCategoryFilters() {
    const wrap = document.getElementById("categoryFilters");
    wrap.innerHTML = CATEGORIES.map(
      (cat) => `
      <button type="button" class="filter-chip ${activeCategory === cat.id ? "active" : ""}" data-cat="${cat.id}">
        ${localize(cat)}
      </button>
    `
    ).join("");
  }

  function getFilteredItems() {
    const q = searchQuery.trim().toLowerCase();
    return HERITAGE_ITEMS.filter((item) => {
      if (activeCategory !== "all" && item.category !== activeCategory) return false;
      if (showSavedOnly && !state.bookmarks.includes(item.id)) return false;
      if (!q) return true;
      const hay = [
        item.title.en,
        item.title.ta,
        item.location.en,
        item.location.ta,
        item.era.en,
        item.summary.en,
        item.summary.ta,
        item.category,
      ]
        .join(" ")
        .toLowerCase();
      return hay.includes(q);
    });
  }

  function renderCards() {
    const items = getFilteredItems();
    const grid = document.getElementById("cardsGrid");
    const summary = document.getElementById("resultsSummary");
    summary.textContent =
      state.lang === "ta"
        ? `${items.length} பாரம்பரியத் தலைப்புகள் காட்டப்படுகின்றன`
        : `Showing ${items.length} of ${HERITAGE_ITEMS.length} heritage topics`;

    if (items.length === 0) {
      grid.innerHTML = `<div class="panel-card" style="grid-column:1/-1;text-align:center;">${t("noResults")}</div>`;
      return;
    }

    grid.innerHTML = items
      .map((item) => {
        const isSaved = state.bookmarks.includes(item.id);
        const isExplored = state.explored.includes(item.id);
        return `
        <article class="heritage-card">
          <div class="plate-wrap" data-open-id="${item.id}">
            ${createHeritageSvg(item.art, item.palette)}
            <span class="plate-badge">${localize(item.era)}</span>
            <button type="button" class="save-fab ${isSaved ? "saved" : ""}" data-toggle-save="${item.id}" aria-label="Save bookmark">
              ${isSaved ? "★" : "☆"}
            </button>
          </div>
          <div class="card-body">
            <div class="card-meta">📍 ${localize(item.location)}</div>
            <h3 class="card-title">${localize(item.title)}</h3>
            <p class="card-desc">${localize(item.summary)}</p>
            <div class="card-actions">
              <button type="button" class="btn btn-outline btn-sm" data-open-id="${item.id}">${t("readMore")}</button>
              ${isExplored ? `<span class="explored-tag">✓ ${t("exploredLabel")}</span>` : ""}
            </div>
          </div>
        </article>`;
      })
      .join("");
  }

  function renderTimeline() {
    const list = document.getElementById("timelineList");
    list.innerHTML = TIMELINE_EVENTS.map((ev) => {
      const visited = state.timelineVisited.includes(ev.id);
      return `
        <div class="timeline-item ${visited ? "visited" : ""}" data-tl-id="${ev.id}">
          <div class="timeline-era">${ev.era} ${visited ? "· ✓" : ""}</div>
          <h3 style="margin:4px 0 6px;">${localize(ev.title)}</h3>
          <p class="muted" style="margin:0;">${localize(ev.detail)}</p>
        </div>
      `;
    }).join("");
  }

  function renderGallery() {
    const grid = document.getElementById("galleryGrid");
    grid.innerHTML = HERITAGE_ITEMS.map(
      (item) => `
      <div class="gallery-tile" data-open-id="${item.id}">
        ${createHeritageSvg(item.art, item.palette)}
        <div class="gallery-caption">
          <strong>${localize(item.title)}</strong>
          <span>${localize(item.location)}</span>
        </div>
      </div>
    `
    ).join("");
  }

  function openDetailModal(itemId) {
    const item = HERITAGE_ITEMS.find((x) => x.id === itemId);
    if (!item) return;

    if (!state.explored.includes(item.id)) {
      state.explored.push(item.id);
      saveState();
      renderProgress();
      renderCards();
    }

    const isSaved = state.bookmarks.includes(item.id);
    const note = state.notes[item.id] || "";
    const facts = localize(item.facts);

    const body = document.getElementById("modalBody");
    body.innerHTML = `
      <div class="modal-plate">${createHeritageSvg(item.art, item.palette)}</div>
      <div class="modal-content">
        <div class="card-meta">📍 ${localize(item.location)} · 🗓️ ${localize(item.era)}</div>
        <h2 id="modalTitle" style="margin:6px 0 8px;">${localize(item.title)}</h2>
        <p style="margin:0 0 14px;">${localize(item.summary)}</p>
        <div style="display:flex;gap:10px;flex-wrap:wrap;margin-bottom:18px;">
          <button type="button" class="btn ${isSaved ? "btn-soft" : "btn-primary"} btn-sm" id="modalSaveBtn">
            ${isSaved ? "🔖 " + t("savedLabel") : "＋ " + t("saveLabel")}
          </button>
        </div>
        <h3>${t("factsHeading")}</h3>
        <ul class="facts-list">
          ${facts.map((f) => `<li>${f}</li>`).join("")}
        </ul>
        <h3>${t("notesHeading")}</h3>
        <textarea id="modalNoteInput" class="note-box" rows="3" placeholder="${t("notesPlaceholder")}">${note}</textarea>
        <button type="button" class="btn btn-outline btn-sm" id="modalSaveNoteBtn">${t("saveNoteBtn")}</button>
      </div>
    `;

    document.getElementById("modalSaveBtn").onclick = () => {
      toggleBookmark(item.id);
      openDetailModal(item.id);
    };

    document.getElementById("modalSaveNoteBtn").onclick = () => {
      const value = document.getElementById("modalNoteInput").value.trim();
      if (!state.bookmarks.includes(item.id)) state.bookmarks.push(item.id);
      state.notes[item.id] = value;
      saveState();
      renderProgress();
      renderDrawer();
      showToast(state.lang === "ta" ? "குறிப்பு சேமிக்கப்பட்டது!" : "Study note saved!");
    };

    document.getElementById("detailModal").hidden = false;
  }

  function closeDetailModal() {
    document.getElementById("detailModal").hidden = true;
  }

  function toggleBookmark(itemId) {
    const idx = state.bookmarks.indexOf(itemId);
    if (idx >= 0) {
      state.bookmarks.splice(idx, 1);
      showToast(state.lang === "ta" ? "புக்மார்க் நீக்கப்பட்டது" : "Bookmark removed");
    } else {
      state.bookmarks.push(itemId);
      showToast(state.lang === "ta" ? "புக்மார்க் சேமிக்கப்பட்டது!" : "Saved to bookmarks!");
    }
    saveState();
    renderHeroFeatured();
    renderCards();
    renderProgress();
    renderDrawer();
  }

  function renderDrawer() {
    const body = document.getElementById("drawerBody");
    document.getElementById("headerBookmarkCount").textContent = state.bookmarks.length;

    if (state.bookmarks.length === 0) {
      body.innerHTML = `<p class="muted">${t("emptyBookmarks")}</p>`;
      return;
    }

    body.innerHTML = state.bookmarks
      .map((id) => {
        const item = HERITAGE_ITEMS.find((x) => x.id === id);
        if (!item) return "";
        const note = state.notes[id];
        return `
          <div class="saved-item">
            <strong>${localize(item.title)}</strong>
            <div class="card-meta">📍 ${localize(item.location)}</div>
            ${note ? `<p style="margin:6px 0 0;font-size:0.86rem;">“${note}”</p>` : ""}
            <div class="saved-item-actions">
              <button type="button" class="btn btn-text btn-sm" data-open-id="${item.id}">${t("readMore")}</button>
              <button type="button" class="btn btn-text btn-sm danger" data-toggle-save="${item.id}">✕</button>
            </div>
          </div>
        `;
      })
      .join("");
  }

  // Interactive Quiz (Prompts 17–18)
  function renderQuiz() {
    const container = document.getElementById("quizContainer");
    document.getElementById("quizBestScore").textContent = `${state.quizBest}/${QUIZ_QUESTIONS.length}`;

    if (quizFinished) {
      const pct = Math.round((quizScore / QUIZ_QUESTIONS.length) * 100);
      container.innerHTML = `
        <div style="text-align:center;padding:18px 0;">
          <div style="font-size:2.6rem;">${pct >= 70 ? "🏆" : "🎉"}</div>
          <h3 style="margin:8px 0;">${state.lang === "ta" ? "வினாடிவினா முடிந்தது!" : "Quiz Complete!"}</h3>
          <p class="muted">${quizScore} / ${QUIZ_QUESTIONS.length} (${pct}%)</p>
          <button type="button" class="btn btn-primary" id="quizRestartBtn">${t("restartQuiz")}</button>
        </div>
      `;
      document.getElementById("quizRestartBtn").onclick = () => {
        quizIndex = 0;
        quizScore = 0;
        quizAnswered = false;
        quizFinished = false;
        renderQuiz();
      };
      return;
    }

    const current = QUIZ_QUESTIONS[quizIndex];
    const progressPct = Math.round(((quizIndex + (quizAnswered ? 1 : 0)) / QUIZ_QUESTIONS.length) * 100);
    container.innerHTML = `
      <div class="quiz-progress-row">
        <span>${state.lang === "ta" ? "கேள்வி" : "Question"} ${quizIndex + 1} / ${QUIZ_QUESTIONS.length}</span>
        <span>${state.lang === "ta" ? "மதிப்பெண்" : "Score"}: ${quizScore}</span>
      </div>
      <div class="progress-track"><div class="progress-fill" style="width:${progressPct}%"></div></div>
      <div class="quiz-question">${localize(current.q)}</div>
      <div class="options-grid">
        ${current.options
          .map(
            (opt, idx) =>
              `<button type="button" class="option-btn" data-qopt="${idx}">${opt}</button>`
          )
          .join("")}
      </div>
      <div id="quizFeedback"></div>
    `;

    container.querySelectorAll("[data-qopt]").forEach((btn) => {
      btn.onclick = () => {
        if (quizAnswered) return;
        quizAnswered = true;
        const chosen = Number(btn.getAttribute("data-qopt"));
        const isCorrect = chosen === current.answer;
        if (isCorrect) quizScore++;

        container.querySelectorAll("[data-qopt]").forEach((b, i) => {
          b.disabled = true;
          if (i === current.answer) b.classList.add("correct");
          else if (i === chosen) b.classList.add("wrong");
        });

        const fb = document.getElementById("quizFeedback");
        fb.innerHTML = `
          <div class="explanation-box">
            <strong>${isCorrect ? (state.lang === "ta" ? "✓ மிகச் சரி!" : "✓ Correct!") : (state.lang === "ta" ? "✕ தவறான பதில்" : "✕ Not quite")}</strong>
            <p style="margin:6px 0 12px;">${localize(current.exp)}</p>
            <button type="button" class="btn btn-primary btn-sm" id="quizNextBtn">
              ${quizIndex === QUIZ_QUESTIONS.length - 1 ? t("finishQuiz") : t("nextQuestion")}
            </button>
          </div>
        `;

        document.getElementById("quizNextBtn").onclick = () => {
          if (quizIndex === QUIZ_QUESTIONS.length - 1) {
            quizFinished = true;
            if (quizScore > state.quizBest) {
              state.quizBest = quizScore;
              saveState();
              renderProgress();
            }
          } else {
            quizIndex++;
            quizAnswered = false;
          }
          renderQuiz();
        };
      };
    });
  }

  // Heritage Clue & Match Game (Prompt 19)
  function renderGame() {
    const container = document.getElementById("gameContainer");
    document.getElementById("gameHighScore").textContent = state.gameHigh;

    if (gameFinished) {
      container.innerHTML = `
        <div style="text-align:center;padding:18px 0;">
          <div style="font-size:2.6rem;">🎮</div>
          <h3 style="margin:8px 0;">${state.lang === "ta" ? "சுற்று முடிந்தது!" : "Round Complete!"}</h3>
          <p class="muted">${state.lang === "ta" ? "உங்கள் மதிப்பெண்" : "Your Score"}: <strong>${gameScore}</strong></p>
          <button type="button" class="btn btn-primary" id="gameRestartBtn">${t("newRound")}</button>
        </div>
      `;
      document.getElementById("gameRestartBtn").onclick = () => {
        gameIndex = 0;
        gameScore = 0;
        gameStreak = 0;
        gameHintVisible = false;
        gameAnswered = false;
        gameFinished = false;
        renderGame();
      };
      return;
    }

    const round = GAME_CLUES[gameIndex];
    const answerItem = HERITAGE_ITEMS.find((x) => x.id === round.answerId);
    const distractors = HERITAGE_ITEMS.filter((x) => x.id !== round.answerId).slice(0, 3);
    const choices = [answerItem, ...distractors].sort((a, b) => a.id.localeCompare(b.id));

    container.innerHTML = `
      <div class="quiz-progress-row">
        <span>${state.lang === "ta" ? "குறிப்பு" : "Clue"} ${gameIndex + 1} / ${GAME_CLUES.length}</span>
        <span>🔥 ${state.lang === "ta" ? "தொடர்" : "Streak"}: ${gameStreak} · ⭐ ${gameScore}</span>
      </div>
      <div class="game-clue-box">“${localize(round.clue)}”</div>
      ${
        gameHintVisible
          ? `<p class="muted" style="margin:0 0 12px;">💡 ${localize(round.hint)}</p>`
          : `<button type="button" class="btn btn-outline btn-sm" id="showHintBtn" style="margin-bottom:14px;">💡 ${t("hintBtn")}</button>`
      }
      <div class="options-grid">
        ${choices
          .map(
            (item) =>
              `<button type="button" class="option-btn" data-gchoice="${item.id}">${localize(item.title)}</button>`
          )
          .join("")}
      </div>
      <div id="gameFeedback"></div>
    `;

    const hintBtn = document.getElementById("showHintBtn");
    if (hintBtn) {
      hintBtn.onclick = () => {
        gameHintVisible = true;
        renderGame();
      };
    }

    container.querySelectorAll("[data-gchoice]").forEach((btn) => {
      btn.onclick = () => {
        if (gameAnswered) return;
        gameAnswered = true;
        const chosen = btn.getAttribute("data-gchoice");
        const correct = chosen === round.answerId;
        if (correct) {
          gameStreak++;
          gameScore += gameHintVisible ? 10 : 15;
        } else {
          gameStreak = 0;
        }

        container.querySelectorAll("[data-gchoice]").forEach((b) => {
          b.disabled = true;
          const id = b.getAttribute("data-gchoice");
          if (id === round.answerId) b.classList.add("correct");
          else if (id === chosen) b.classList.add("wrong");
        });

        const fb = document.getElementById("gameFeedback");
        fb.innerHTML = `
          <div class="explanation-box">
            <strong>${correct ? (state.lang === "ta" ? "✓ அருமை! சரியான விடை." : "✓ Spot on!") : `${state.lang === "ta" ? "சரியான விடை:" : "Answer:"} ${localize(answerItem.title)}`}</strong>
            <div style="margin-top:10px;">
              <button type="button" class="btn btn-primary btn-sm" id="gameNextBtn">${t("nextClue")}</button>
            </div>
          </div>
        `;

        document.getElementById("gameNextBtn").onclick = () => {
          if (gameIndex === GAME_CLUES.length - 1) {
            gameFinished = true;
            if (gameScore > state.gameHigh) {
              state.gameHigh = gameScore;
              saveState();
              renderProgress();
            }
          } else {
            gameIndex++;
            gameHintVisible = false;
            gameAnswered = false;
          }
          renderGame();
        };
      };
    });
  }

  // Progress Tracker & Badges (Prompt 24)
  function renderProgress() {
    const exploredCount = state.explored.length;
    const savedCount = state.bookmarks.length;
    const timelineCount = state.timelineVisited.length;
    const quizPct = Math.round((state.quizBest / QUIZ_QUESTIONS.length) * 100);

    const totalPoints =
      exploredCount / HERITAGE_ITEMS.length * 40 +
      Math.min(savedCount, 5) / 5 * 20 +
      timelineCount / TIMELINE_EVENTS.length * 20 +
      quizPct / 100 * 20;
    const mastery = Math.min(100, Math.round(totalPoints));

    document.getElementById("statTopics").textContent = HERITAGE_ITEMS.length;
    document.getElementById("statSaved").textContent = savedCount;
    document.getElementById("statMastery").textContent = `${mastery}%`;

    document.getElementById("overallMasteryText").textContent = `${mastery}%`;
    document.getElementById("overallMasteryFill").style.width = `${mastery}%`;
    document.getElementById("metricExplored").textContent = `${exploredCount}/${HERITAGE_ITEMS.length}`;
    document.getElementById("metricBookmarks").textContent = savedCount;
    document.getElementById("metricTimeline").textContent = `${timelineCount}/${TIMELINE_EVENTS.length}`;
    document.getElementById("metricQuiz").textContent = `${quizPct}%`;
    document.getElementById("headerBookmarkCount").textContent = savedCount;

    const badges = [
      {
        icon: "🧭",
        title: { en: "First Explorer", ta: "முதல் ஆய்வாளர்" },
        desc: { en: "Open 1 heritage bookmark", ta: "1 தலைப்பைப் படிக்கவும்" },
        unlocked: exploredCount >= 1,
      },
      {
        icon: "🔖",
        title: { en: "Bookmark Collector", ta: "புக்மார்க் சேகரிப்பாளர்" },
        desc: { en: "Save 3 favourite topics", ta: "3 தலைப்புகளைச் சேமிக்கவும்" },
        unlocked: savedCount >= 3,
      },
      {
        icon: "🕰️",
        title: { en: "Time Traveler", ta: "காலப் பயணி" },
        desc: { en: "Explore 4 timeline eras", ta: "4 காலவரிசை நிகழ்வுகளைப் படிக்கவும்" },
        unlocked: timelineCount >= 4,
      },
      {
        icon: "🏆",
        title: { en: "Quiz Master", ta: "வினாடிவினா சாம்பியன்" },
        desc: { en: "Score 70%+ in the quiz", ta: "வினாடிவினாவில் 70%+ பெறவும்" },
        unlocked: quizPct >= 70,
      },
      {
        icon: "🎮",
        title: { en: "Clue Champion", ta: "குறிப்பு வெற்றியாளர்" },
        desc: { en: "Score 40+ in the clue game", ta: "விளையாட்டில் 40+ பெறவும்" },
        unlocked: state.gameHigh >= 40,
      },
    ];

    document.getElementById("badgesGrid").innerHTML = badges
      .map(
        (b) => `
      <div class="badge-card ${b.unlocked ? "unlocked" : ""}">
        <span style="font-size:1.5rem;">${b.icon}</span>
        <strong>${localize(b.title)}</strong>
        <small>${localize(b.desc)}</small>
      </div>
    `
      )
      .join("");
  }

  function renderAll() {
    applyTheme();
    applyStaticTranslations();
    renderHeroFeatured();
    renderCategoryFilters();
    renderCards();
    renderTimeline();
    renderGallery();
    renderQuiz();
    renderGame();
    renderProgress();
    renderDrawer();
  }

  // Event delegation & controls
  document.addEventListener("click", (event) => {
    const openBtn = event.target.closest("[data-open-id]");
    if (openBtn && !event.target.closest("[data-toggle-save]")) {
      document.getElementById("bookmarksDrawer").hidden = true;
      openDetailModal(openBtn.getAttribute("data-open-id"));
      return;
    }

    const saveBtn = event.target.closest("[data-toggle-save]");
    if (saveBtn) {
      event.stopPropagation();
      toggleBookmark(saveBtn.getAttribute("data-toggle-save"));
      return;
    }

    const catBtn = event.target.closest("[data-cat]");
    if (catBtn) {
      activeCategory = catBtn.getAttribute("data-cat");
      renderCategoryFilters();
      renderCards();
      return;
    }

    const jumpBtn = event.target.closest("[data-jump-id]");
    if (jumpBtn) {
      openDetailModal(jumpBtn.getAttribute("data-jump-id"));
      return;
    }

    const tlItem = event.target.closest("[data-tl-id]");
    if (tlItem) {
      const id = tlItem.getAttribute("data-tl-id");
      if (!state.timelineVisited.includes(id)) {
        state.timelineVisited.push(id);
        saveState();
        renderTimeline();
        renderProgress();
        showToast(state.lang === "ta" ? "வரலாற்று மைல்கல் பதிவு செய்யப்பட்டது!" : "Timeline milestone explored!");
      }
    }
  });

  document.getElementById("searchInput").addEventListener("input", (e) => {
    searchQuery = e.target.value;
    renderCards();
  });

  document.getElementById("showSavedOnlyBtn").addEventListener("click", () => {
    showSavedOnly = !showSavedOnly;
    applyStaticTranslations();
    renderCards();
  });

  document.getElementById("langToggleBtn").addEventListener("click", () => {
    state.lang = state.lang === "en" ? "ta" : "en";
    saveState();
    renderAll();
    showToast(state.lang === "ta" ? "மொழி தமிழுக்கு மாற்றப்பட்டது" : "Switched to English");
  });

  document.getElementById("themeToggleBtn").addEventListener("click", () => {
    state.theme = state.theme === "dark" ? "light" : "dark";
    saveState();
    applyTheme();
  });

  document.getElementById("bookmarksOpenBtn").addEventListener("click", () => {
    renderDrawer();
    document.getElementById("bookmarksDrawer").hidden = false;
  });

  document.getElementById("drawerCloseBtn").addEventListener("click", () => {
    document.getElementById("bookmarksDrawer").hidden = true;
  });

  document.getElementById("bookmarksDrawer").addEventListener("click", (e) => {
    if (e.target.id === "bookmarksDrawer") {
      document.getElementById("bookmarksDrawer").hidden = true;
    }
  });

  document.getElementById("modalCloseBtn").addEventListener("click", closeDetailModal);
  document.getElementById("detailModal").addEventListener("click", (e) => {
    if (e.target.id === "detailModal") closeDetailModal();
  });

  document.getElementById("clearBookmarksBtn").addEventListener("click", () => {
    state.bookmarks = [];
    saveState();
    renderAll();
    showToast(state.lang === "ta" ? "அனைத்துப் புக்மார்க்குகளும் நீக்கப்பட்டன" : "All bookmarks cleared");
  });

  document.getElementById("exportNotesBtn").addEventListener("click", () => {
    const lines = ["Digital Heritage Bookmark Explorer — Saved Bookmarks", "==================================================", ""];
    if (state.bookmarks.length === 0) {
      lines.push("No saved bookmarks yet.");
    } else {
      state.bookmarks.forEach((id) => {
        const item = HERITAGE_ITEMS.find((x) => x.id === id);
        if (!item) return;
        lines.push(`• ${localize(item.title)} (${localize(item.location)}, ${localize(item.era)})`);
        if (state.notes[id]) lines.push(`  Note: ${state.notes[id]}`);
        lines.push("");
      });
    }
    const blob = new Blob([lines.join("\n")], { type: "text/plain;charset=utf-8" });
    const url = URL.createObjectURL(blob);
    const a = document.createElement("a");
    a.href = url;
    a.download = "heritage-bookmarks.txt";
    a.click();
    URL.revokeObjectURL(url);
  });

  document.getElementById("resetProgressBtn").addEventListener("click", () => {
    state = { ...defaultState, lang: state.lang, theme: state.theme };
    quizIndex = 0;
    quizScore = 0;
    quizAnswered = false;
    quizFinished = false;
    gameIndex = 0;
    gameScore = 0;
    gameStreak = 0;
    gameHintVisible = false;
    gameAnswered = false;
    gameFinished = false;
    saveState();
    renderAll();
    showToast(state.lang === "ta" ? "முன்னேற்றம் மீட்டமைக்கப்பட்டது" : "Progress reset");
  });

  renderAll();
})();
