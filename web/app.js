(function () {
  "use strict";

  const RATING_NS = "vibecomposing.sebastianadams.net";

  function readLocalBuckets(slug) {
    try {
      const raw = localStorage.getItem("vc_ratings_" + slug);
      if (raw) {
        const parsed = JSON.parse(raw);
        if (Array.isArray(parsed) && parsed.length === 5) {
          return parsed.map((n) => Math.max(0, Number(n) || 0));
        }
      }
    } catch (_) {}
    return [0, 0, 0, 0, 0];
  }

  function writeLocalBuckets(slug, buckets) {
    try {
      localStorage.setItem("vc_ratings_" + slug, JSON.stringify(buckets));
    } catch (_) {}
  }

  function fetchBucketCount(slug, star) {
    return fetch(
      "https://abacus.jasoncameron.dev/get/" +
        encodeURIComponent(RATING_NS) +
        "/" +
        encodeURIComponent(slug + "-s" + star)
    ).then((resp) => {
      if (resp.status === 404) return 0;
      if (!resp.ok) throw new Error("HTTP " + resp.status);
      return resp.json().then((d) => Number(d.value) || 0);
    });
  }

  function loadRatingBuckets(slug) {
    return Promise.all([1, 2, 3, 4, 5].map((s) => fetchBucketCount(slug, s)))
      .then((counts) => {
        writeLocalBuckets(slug, counts);
        return counts;
      })
      .catch(() => readLocalBuckets(slug));
  }

  function computeRatingStats(buckets) {
    const total = buckets.reduce((a, b) => a + b, 0);
    const weighted = buckets.reduce((sum, count, idx) => sum + count * (idx + 1), 0);
    const avg = total > 0 ? weighted / total : 0;
    return { total, avg, rounded: Math.round(avg) };
  }

  function formatRatingSummary(stats) {
    if (stats.total === 0) return "(0 ratings)";
    if (stats.total === 1) return stats.avg.toFixed(1) + "/5 (1 rating)";
    return stats.avg.toFixed(1) + "/5 (" + stats.total + " ratings)";
  }

  const catalogGrid = document.getElementById("catalog-grid");
  const catalogSort = document.getElementById("catalog-sort");

  function sortCatalog(mode) {
    if (!catalogGrid) return;
    const cards = Array.from(catalogGrid.querySelectorAll(".piece-card"));
    cards.sort((a, b) => {
      const aNum = Number(a.dataset.number) || 0;
      const bNum = Number(b.dataset.number) || 0;
      const aDate = a.dataset.date || "";
      const bDate = b.dataset.date || "";
      const aCost = Number(a.dataset.cost) || 0;
      const bCost = Number(b.dataset.cost) || 0;
      const aAvg = Number(a.dataset.ratingAvg) || 0;
      const bAvg = Number(b.dataset.ratingAvg) || 0;
      const aCount = Number(a.dataset.ratingCount) || 0;
      const bCount = Number(b.dataset.ratingCount) || 0;

      if (mode === "date-asc") return aDate.localeCompare(bDate) || (aNum - bNum);
      if (mode === "date-desc") return bDate.localeCompare(aDate) || (bNum - aNum);
      if (mode === "rating-desc") return (bAvg - aAvg) || (bCount - aCount) || (bNum - aNum);
      if (mode === "rating-asc") return (aAvg - bAvg) || (aCount - bCount) || (aNum - bNum);
      if (mode === "cost-desc") return (bCost - aCost) || (bNum - aNum);
      if (mode === "cost-asc") return (aCost - bCost) || (aNum - bNum);
      return bNum - aNum;
    });
    cards.forEach((card) => catalogGrid.appendChild(card));
  }

  if (catalogSort && catalogGrid) {
    catalogSort.addEventListener("change", () => {
      sortCatalog(catalogSort.value);
    });
  }

  // Hydrate read-only star ratings on home page cards
  const cardRatings = document.querySelectorAll(".card-rating[data-rating-slug]");
  cardRatings.forEach((cardEl) => {
    const slug = cardEl.getAttribute("data-rating-slug");
    if (!slug) return;
    const stars = Array.from(cardEl.querySelectorAll(".star-icon"));
    const summaryEl = cardEl.querySelector(".rating-summary");
    const parentCard = cardEl.closest(".piece-card");
    loadRatingBuckets(slug).then((buckets) => {
      const stats = computeRatingStats(buckets);
      if (parentCard) {
        parentCard.dataset.ratingAvg = String(stats.avg);
        parentCard.dataset.ratingCount = String(stats.total);
      }
      stars.forEach((el, idx) => {
        el.classList.toggle("is-active", idx + 1 <= stats.rounded);
      });
      if (summaryEl) {
        summaryEl.textContent = formatRatingSummary(stats);
      }
      if (catalogSort && (catalogSort.value === "rating-desc" || catalogSort.value === "rating-asc")) {
        sortCatalog(catalogSort.value);
      }
    });
  });

  function closeAllPopovers(restoreFocusTrigger) {
    document.querySelectorAll(".info-popover").forEach((pop) => {
      if (!pop.hidden) {
        pop.hidden = true;
        const trigger = document.querySelector('.info-popover-trigger[aria-controls="' + pop.id + '"]');
        if (trigger) {
          trigger.setAttribute("aria-expanded", "false");
          if (restoreFocusTrigger && (pop.contains(document.activeElement) || document.activeElement === trigger)) {
            trigger.focus();
          }
        }
      }
    });
  }

  document.addEventListener("click", (evt) => {
    const trigger = evt.target && evt.target.closest ? evt.target.closest(".info-popover-trigger") : null;
    if (trigger) {
      evt.stopPropagation();
      const targetId = trigger.getAttribute("aria-controls");
      const pop = targetId ? document.getElementById(targetId) : null;
      if (!pop) return;
      const willOpen = pop.hidden;
      closeAllPopovers(false);
      if (willOpen) {
        pop.hidden = false;
        trigger.setAttribute("aria-expanded", "true");
      }
      return;
    }

    const closeBtn = evt.target && evt.target.closest ? evt.target.closest(".info-popover-close") : null;
    if (closeBtn) {
      const pop = closeBtn.closest(".info-popover");
      const triggerForPop = pop
        ? document.querySelector('.info-popover-trigger[aria-controls="' + pop.id + '"]')
        : null;
      closeAllPopovers(false);
      if (triggerForPop) triggerForPop.focus();
      return;
    }

    if (evt.target && evt.target.closest && evt.target.closest(".info-popover")) {
      return;
    }
    closeAllPopovers(false);
  });

  document.addEventListener("keydown", (evt) => {
    if (evt.key === "Escape") {
      closeAllPopovers(true);
    }
  });

  const audio = document.getElementById("piece-audio");
  if (!audio) return; // Only run player logic on piece detail pages.

  const playBtn = document.getElementById("play-btn");
  const backBtn = document.getElementById("back-btn");
  const fwdBtn = document.getElementById("fwd-btn");
  const seekSlider = document.getElementById("seek-slider");
  const timeReadout = document.getElementById("time-readout");
  const barReadout = document.getElementById("bar-readout");
  const speedSelect = document.getElementById("speed-select");
  const zoomSlider = document.getElementById("zoom-slider");
  const autoscrollToggle = document.getElementById("autoscroll-toggle");
  const viewport = document.getElementById("score-viewport");
  const scoreGutter = document.getElementById("score-gutter");
  const stage = document.getElementById("score-stage");
  const svgHost = document.getElementById("score-svg-host");
  const playhead = document.getElementById("playhead");

  const promptBody = document.getElementById("prompt-body");
  const scriptSelect = document.getElementById("script-select");
  const scriptPrev = document.getElementById("script-prev");
  const scriptNext = document.getElementById("script-next");
  const scriptCopy = document.getElementById("script-copy");
  const scriptPathLabel = document.getElementById("script-path-label");
  const scriptCode = document.getElementById("script-code");

  let syncData = { duration_sec: 0, tempo_map: [], measures: [] };
  let anchorPoints = []; // [{ timeSec, normX, measure }]
  let baseSvgWidth = 1000;
  let baseSvgHeight = 200;
  let gutterVbW = 0;
  let gutterVbH = 0;
  let zoomPct = Number(zoomSlider.value) || 135;
  let rafId = null;
  let scriptsList = [];
  let userDraggingScroll = false;

  function formatTime(sec) {
    const s = Math.max(0, Math.floor(sec || 0));
    const mins = Math.floor(s / 60);
    const rem = s % 60;
    return mins + ":" + String(rem).padStart(2, "0");
  }

  function escapeHtml(text) {
    return text
      .replace(/&/g, "&amp;")
      .replace(/</g, "&lt;")
      .replace(/>/g, "&gt;");
  }

  function highlightPython(source) {
    const keywords = new Set([
      "False", "None", "True", "and", "as", "assert", "async", "await",
      "break", "class", "continue", "def", "del", "elif", "else", "except",
      "finally", "for", "from", "global", "if", "import", "in", "is",
      "lambda", "nonlocal", "not", "or", "pass", "raise", "return", "try",
      "while", "with", "yield"
    ]);
    const tokenRe = /(#[^\n]*|"""[\s\S]*?"""|'''[\s\S]*?'''|"(?:\\.|[^"\\])*"|'(?:\\.|[^'\\])*'|\b\d+(?:\.\d+)?\b|\b[A-Za-z_][A-Za-z0-9_]*\b)/g;
    let out = "";
    let last = 0;
    let prevWord = "";
    let match;
    while ((match = tokenRe.exec(source)) !== null) {
      out += escapeHtml(source.slice(last, match.index));
      const tok = match[0];
      if (tok.startsWith("#")) {
        out += '<span class="tok-com">' + escapeHtml(tok) + "</span>";
      } else if (tok.startsWith('"') || tok.startsWith("'")) {
        out += '<span class="tok-str">' + escapeHtml(tok) + "</span>";
      } else if (/^\d/.test(tok)) {
        out += '<span class="tok-num">' + escapeHtml(tok) + "</span>";
      } else if (keywords.has(tok)) {
        out += '<span class="tok-kw">' + escapeHtml(tok) + "</span>";
        prevWord = tok;
        last = tokenRe.lastIndex;
        continue;
      } else if (prevWord === "def" || prevWord === "class") {
        out += '<span class="tok-def">' + escapeHtml(tok) + "</span>";
      } else {
        out += escapeHtml(tok);
      }
      prevWord = "";
      last = tokenRe.lastIndex;
    }
    out += escapeHtml(source.slice(last));
    return out;
  }

  function momentToTimeSec(moment) {
    const map = syncData.tempo_map || [];
    if (!map.length) {
      const dur = syncData.duration_sec || audio.duration || 1;
      const tot = syncData.total_moments || 1;
      return (moment / tot) * dur;
    }
    let idx = 0;
    for (let i = 0; i < map.length; i++) {
      if (map[i].moment <= moment) idx = i;
      else break;
    }
    const seg = map[idx];
    const deltaMoments = Math.max(0, moment - seg.moment);
    const secPerWhole = (4 * 60) / (seg.bpm || 120);
    return seg.time_sec + deltaMoments * secPerWhole;
  }

  function parseFraction(str) {
    if (!str) return null;
    if (str.includes("/")) {
      const parts = str.split("/");
      const num = parseFloat(parts[0]);
      const den = parseFloat(parts[1]);
      if (Number.isFinite(num) && Number.isFinite(den) && den !== 0) {
        return num / den;
      }
      return null;
    }
    const val = parseFloat(str);
    return Number.isFinite(val) ? val : null;
  }

  function buildAnchorsFromSvg(svgEl) {
    const viewBox = svgEl.viewBox && svgEl.viewBox.baseVal;
    if (viewBox && viewBox.width > 0) {
      baseSvgWidth = viewBox.width * 4.2;
      baseSvgHeight = viewBox.height * 4.2;
    } else {
      const rect = svgEl.getBoundingClientRect();
      baseSvgWidth = rect.width || 1200;
      baseSvgHeight = rect.height || 220;
    }
    applyZoom();

    const svgRect = svgEl.getBoundingClientRect();
    const width = svgRect.width || 1;
    const rawMap = new Map();

    const tagged = svgEl.querySelectorAll("[data-moment]");
    tagged.forEach((el) => {
      const mom = parseFraction(el.getAttribute("data-moment"));
      if (mom === null) return;
      const r = el.getBoundingClientRect();
      if (!r || (r.width === 0 && r.height === 0)) return;
      const normX = Math.max(0, Math.min(1, (r.left - svgRect.left) / width));
      const measure = parseInt(el.getAttribute("data-measure") || "1", 10) || 1;
      const key = mom.toFixed(6);
      if (!rawMap.has(key) || normX < rawMap.get(key).normX) {
        rawMap.set(key, { moment: mom, normX, measure });
      }
    });

    const sorted = Array.from(rawMap.values()).sort((a, b) => a.moment - b.moment);
    const points = [];
    let maxX = 0;
    const totalDur = syncData.duration_sec || audio.duration || 1;

    sorted.forEach((item) => {
      const x = Math.max(maxX, item.normX);
      maxX = x;
      points.push({
        timeSec: momentToTimeSec(item.moment),
        normX: x,
        measure: item.measure,
      });
    });

    if (points.length === 0) {
      anchorPoints = [
        { timeSec: 0, normX: 0, measure: 1 },
        { timeSec: totalDur, normX: 1, measure: 1 },
      ];
      return;
    }

    if (points[0].timeSec > 0) {
      points.unshift({ timeSec: 0, normX: Math.max(0, points[0].normX * 0.5), measure: 1 });
    }
    const last = points[points.length - 1];
    if (last.timeSec < totalDur) {
      points.push({
        timeSec: totalDur,
        normX: Math.min(1, Math.max(last.normX, 0.985)),
        measure: last.measure,
      });
    }
    anchorPoints = points;
  }

  function buildInstrumentGutter(svgEl) {
    if (!scoreGutter || !svgEl) return;
    scoreGutter.innerHTML = "";
    scoreGutter.hidden = true;
    gutterVbW = 0;
    gutterVbH = 0;

    const viewBox = svgEl.viewBox && svgEl.viewBox.baseVal;
    if (!viewBox || viewBox.height <= 0) return;

    const matched = [];
    const attrNames = ["font-family", "font-size", "font-weight", "font-style", "fill", "text-anchor"];

    function walk(node, tx, ty, inherited) {
      let curX = tx;
      let curY = ty;
      const tr = node.getAttribute && node.getAttribute("transform");
      if (tr) {
        const re = /translate\(\s*([0-9.-]+)[,\s]+([0-9.-]+)\s*\)/g;
        let m;
        while ((m = re.exec(tr)) !== null) {
          curX += parseFloat(m[1]) || 0;
          curY += parseFloat(m[2]) || 0;
        }
      }
      const nextStyle = Object.assign({}, inherited);
      if (node.getAttribute) {
        attrNames.forEach((a) => {
          const val = node.getAttribute(a);
          if (val) nextStyle[a] = val;
        });
      }
      if (node.tagName && node.tagName.toLowerCase() === "text") {
        const txt = (node.textContent || "").trim();
        if (txt && curX <= 2.5) {
          matched.push({ el: node, x: curX, y: curY, style: nextStyle });
        }
        return;
      }
      const kids = node.children || [];
      for (let i = 0; i < kids.length; i++) {
        walk(kids[i], curX, curY, nextStyle);
      }
    }

    walk(svgEl, 0, 0, {});
    if (!matched.length) return;

    const svgNS = "http://www.w3.org/2000/svg";
    const gSvg = document.createElementNS(svgNS, "svg");
    gSvg.id = "score-gutter-svg";

    const groups = [];
    matched.forEach((item) => {
      const g = document.createElementNS(svgNS, "g");
      g.setAttribute("transform", "translate(" + item.x + ", " + item.y + ")");
      const clone = item.el.cloneNode(true);
      attrNames.forEach((a) => {
        if (!clone.getAttribute(a) && item.style[a]) {
          clone.setAttribute(a, item.style[a]);
        }
      });
      g.appendChild(clone);
      gSvg.appendChild(g);
      groups.push(g);
    });

    scoreGutter.hidden = false;
    scoreGutter.appendChild(gSvg);

    let minX = Infinity;
    let maxX = -Infinity;
    groups.forEach((g) => {
      try {
        const b = g.getBBox();
        const tr = g.getAttribute("transform") || "";
        const m = /translate\(\s*([0-9.-]+)[,\s]+([0-9.-]+)\s*\)/.exec(tr);
        const gx = m ? parseFloat(m[1]) || 0 : 0;
        minX = Math.min(minX, gx + b.x);
        maxX = Math.max(maxX, gx + b.x + b.width);
      } catch (_) {}
    });

    if (!Number.isFinite(minX) || !Number.isFinite(maxX) || maxX <= minX) {
      scoreGutter.hidden = true;
      scoreGutter.innerHTML = "";
      return;
    }

    gutterVbW = maxX - minX + 3.0;
    gutterVbH = viewBox.height;
    gSvg.setAttribute("viewBox", (minX - 1.5).toFixed(3) + " " + viewBox.y.toFixed(3) + " " + gutterVbW.toFixed(3) + " " + gutterVbH.toFixed(3));

    matched.forEach((item) => {
      item.el.style.display = "none";
    });
  }

  function applyZoom() {
    const svgEl = svgHost.querySelector("svg");
    if (!svgEl) return;
    const scale = zoomPct / 100;
    const targetW = Math.round(baseSvgWidth * scale);
    const targetH = Math.round(baseSvgHeight * scale);
    svgEl.style.width = targetW + "px";
    svgEl.style.height = targetH + "px";
    stage.style.width = targetW + "px";

    const gSvg = document.getElementById("score-gutter-svg");
    if (gSvg && gutterVbW > 0 && gutterVbH > 0) {
      const targetGutterW = Math.max(44, Math.round(gutterVbW * (targetH / gutterVbH)));
      gSvg.style.width = targetGutterW + "px";
      gSvg.style.height = targetH + "px";
    }
  }

  function timeToState(t) {
    if (!anchorPoints.length) return { normX: 0, measure: 1 };
    if (t <= anchorPoints[0].timeSec) return anchorPoints[0];
    const last = anchorPoints[anchorPoints.length - 1];
    if (t >= last.timeSec) return last;

    let lo = 0;
    let hi = anchorPoints.length - 1;
    while (lo + 1 < hi) {
      const mid = (lo + hi) >> 1;
      if (anchorPoints[mid].timeSec <= t) lo = mid;
      else hi = mid;
    }
    const a = anchorPoints[lo];
    const b = anchorPoints[hi];
    const span = b.timeSec - a.timeSec;
    const frac = span > 0 ? (t - a.timeSec) / span : 0;
    return {
      normX: a.normX + frac * (b.normX - a.normX),
      measure: a.measure,
    };
  }

  function normXToTime(normX) {
    if (!anchorPoints.length) return 0;
    if (normX <= anchorPoints[0].normX) return anchorPoints[0].timeSec;
    const last = anchorPoints[anchorPoints.length - 1];
    if (normX >= last.normX) return last.timeSec;

    for (let i = 0; i < anchorPoints.length - 1; i++) {
      const a = anchorPoints[i];
      const b = anchorPoints[i + 1];
      if (normX >= a.normX && normX <= b.normX) {
        const span = b.normX - a.normX;
        const frac = span > 0 ? (normX - a.normX) / span : 0;
        return a.timeSec + frac * (b.timeSec - a.timeSec);
      }
    }
    return 0;
  }

  function updateVisuals(autoScroll) {
    const dur = audio.duration || syncData.duration_sec || 1;
    const cur = audio.currentTime || 0;
    const state = timeToState(cur);
    const svgEl = svgHost.querySelector("svg");
    const width = svgEl ? svgEl.getBoundingClientRect().width : stage.clientWidth;
    const px = state.normX * width;

    playhead.style.transform = "translateX(" + px.toFixed(1) + "px)";
    timeReadout.textContent = formatTime(cur) + " / " + formatTime(dur);
    barReadout.textContent = "Bar " + state.measure;
    seekSlider.value = String(Math.round((cur / dur) * 1000));

    if (autoScroll && autoscrollToggle.checked && !userDraggingScroll) {
      const targetScroll = Math.max(0, px - viewport.clientWidth * 0.28);
      viewport.scrollLeft += (targetScroll - viewport.scrollLeft) * 0.18;
    }
  }

  function tick() {
    updateVisuals(true);
    if (!audio.paused && !audio.ended) {
      rafId = requestAnimationFrame(tick);
    } else {
      playBtn.textContent = "Play";
      rafId = null;
    }
  }

  function togglePlay() {
    if (audio.paused) {
      audio.play().then(() => {
        playBtn.textContent = "Pause";
        if (!rafId) rafId = requestAnimationFrame(tick);
      }).catch(() => {});
    } else {
      audio.pause();
      playBtn.textContent = "Play";
    }
  }

  function renderScriptAt(index) {
    if (!scriptsList.length) {
      scriptSelect.innerHTML = '<option value="">No Python scripts used</option>';
      scriptSelect.disabled = true;
      scriptPrev.disabled = true;
      scriptNext.disabled = true;
      scriptCopy.disabled = true;
      scriptPathLabel.textContent = "This piece was scored directly in LilyPond without Python generator scripts.";
      scriptCode.textContent = "# No Python scripts were used for this piece.";
      return;
    }
    const idx = Math.max(0, Math.min(scriptsList.length - 1, index));
    scriptSelect.value = String(idx);
    const item = scriptsList[idx];
    scriptPathLabel.textContent = item.repo_path + " (" + item.scope + ")";
    scriptCode.innerHTML = highlightPython(item.code);
  }

  function populateScripts(scripts) {
    const raw = scripts || [];
    scriptsList = [
      ...raw.filter((s) => s.scope !== "shared"),
      ...raw.filter((s) => s.scope === "shared"),
    ];
    scriptSelect.innerHTML = "";
    if (!scriptsList.length) {
      renderScriptAt(0);
      return;
    }

    const pieceGroup = document.createElement("optgroup");
    pieceGroup.label = "Piece Scripts";
    const sharedGroup = document.createElement("optgroup");
    sharedGroup.label = "Shared vibe_lib Helpers";

    scriptsList.forEach((s, idx) => {
      const opt = document.createElement("option");
      opt.value = String(idx);
      opt.textContent = s.label;
      if (s.scope === "shared") sharedGroup.appendChild(opt);
      else pieceGroup.appendChild(opt);
    });

    if (pieceGroup.children.length) scriptSelect.appendChild(pieceGroup);
    if (sharedGroup.children.length) scriptSelect.appendChild(sharedGroup);
    renderScriptAt(0);
  }

  playBtn.addEventListener("click", togglePlay);
  backBtn.addEventListener("click", () => {
    audio.currentTime = Math.max(0, audio.currentTime - 5);
    updateVisuals(true);
  });
  fwdBtn.addEventListener("click", () => {
    const dur = audio.duration || syncData.duration_sec || 0;
    audio.currentTime = Math.min(dur, audio.currentTime + 5);
    updateVisuals(true);
  });
  seekSlider.addEventListener("input", () => {
    const dur = audio.duration || syncData.duration_sec || 1;
    audio.currentTime = (Number(seekSlider.value) / 1000) * dur;
    updateVisuals(true);
  });
  speedSelect.addEventListener("change", () => {
    audio.playbackRate = Number(speedSelect.value) || 1;
  });
  zoomSlider.addEventListener("input", () => {
    zoomPct = Number(zoomSlider.value) || 100;
    applyZoom();
    updateVisuals(false);
  });

  viewport.addEventListener("mousedown", () => { userDraggingScroll = true; });
  window.addEventListener("mouseup", () => { userDraggingScroll = false; });

  viewport.addEventListener("click", (evt) => {
    const svgEl = svgHost.querySelector("svg");
    if (!svgEl) return;
    const rect = svgEl.getBoundingClientRect();
    if (!rect.width) return;
    const normX = Math.max(0, Math.min(1, (evt.clientX - rect.left) / rect.width));
    audio.currentTime = normXToTime(normX);
    updateVisuals(false);
  });

  document.addEventListener("keydown", (evt) => {
    const tag = (evt.target && evt.target.tagName || "").toLowerCase();
    if (
      tag === "input" ||
      tag === "select" ||
      tag === "textarea" ||
      tag === "button" ||
      tag === "a" ||
      (evt.target && evt.target.closest && evt.target.closest(".info-popover"))
    ) {
      return;
    }
    if (evt.code === "Space") {
      evt.preventDefault();
      togglePlay();
    } else if (evt.code === "ArrowLeft") {
      evt.preventDefault();
      audio.currentTime = Math.max(0, audio.currentTime - 5);
      updateVisuals(true);
    } else if (evt.code === "ArrowRight") {
      evt.preventDefault();
      const dur = audio.duration || syncData.duration_sec || 0;
      audio.currentTime = Math.min(dur, audio.currentTime + 5);
      updateVisuals(true);
    }
  });

  scriptSelect.addEventListener("change", () => {
    renderScriptAt(Number(scriptSelect.value) || 0);
  });
  scriptPrev.addEventListener("click", () => {
    if (!scriptsList.length) return;
    const cur = Number(scriptSelect.value) || 0;
    const next = (cur - 1 + scriptsList.length) % scriptsList.length;
    renderScriptAt(next);
  });
  scriptNext.addEventListener("click", () => {
    if (!scriptsList.length) return;
    const cur = Number(scriptSelect.value) || 0;
    const next = (cur + 1) % scriptsList.length;
    renderScriptAt(next);
  });
  scriptCopy.addEventListener("click", () => {
    const cur = Number(scriptSelect.value) || 0;
    const item = scriptsList[cur];
    if (!item || !navigator.clipboard) return;
    navigator.clipboard.writeText(item.code).then(() => {
      scriptCopy.textContent = "Copied";
      setTimeout(() => { scriptCopy.textContent = "Copy"; }, 1200);
    }).catch(() => {});
  });

  audio.addEventListener("loadedmetadata", () => updateVisuals(false));
  audio.addEventListener("ended", () => { playBtn.textContent = "Play"; });

  // Anonymous 5-star rating widget backed by Abacus counter API with localStorage fallback
  const ratingWidget = document.getElementById("rating-widget");
  if (ratingWidget) {
    const slug = ratingWidget.getAttribute("data-slug") || "piece";
    const starBtns = Array.from(ratingWidget.querySelectorAll(".star-btn"));
    const ratingSummary = document.getElementById("rating-summary");
    let buckets = [0, 0, 0, 0, 0];

    function renderRating(hoverStars) {
      const stats = computeRatingStats(buckets);
      const lit = hoverStars > 0 ? hoverStars : stats.rounded;

      starBtns.forEach((btn, idx) => {
        const starVal = idx + 1;
        btn.classList.toggle("is-hover", hoverStars > 0 && starVal <= hoverStars);
        btn.classList.toggle("is-active", hoverStars === 0 && starVal <= lit);
      });

      ratingSummary.textContent = formatRatingSummary(stats);
    }

    loadRatingBuckets(slug).then((counts) => {
      buckets = counts;
      renderRating(0);
    });

    starBtns.forEach((btn) => {
      const star = Number(btn.getAttribute("data-star")) || 1;
      btn.addEventListener("mouseenter", () => renderRating(star));
      btn.addEventListener("mouseleave", () => renderRating(0));
      btn.addEventListener("click", () => {
        buckets[star - 1] += 1;
        writeLocalBuckets(slug, buckets);
        renderRating(0);
        fetch(
          "https://abacus.jasoncameron.dev/hit/" +
            encodeURIComponent(RATING_NS) +
            "/" +
            encodeURIComponent(slug + "-s" + star)
        )
          .then((resp) => (resp.ok ? resp.json() : null))
          .then((data) => {
            if (data && typeof data.value === "number") {
              buckets[star - 1] = data.value;
              writeLocalBuckets(slug, buckets);
              renderRating(0);
            }
          })
          .catch(() => {});
      });
    });
  }

  Promise.all([
    fetch("piece-data.json").then((r) => r.json()),
    fetch("sync.json").then((r) => r.json()),
    fetch("score.scroll.svg").then((r) => r.text()),
  ]).then(([pieceData, sync, svgText]) => {
    syncData = sync || syncData;
    promptBody.textContent = (pieceData.prompt || "").trim() || "No prompt recorded.";
    populateScripts(pieceData.scripts || []);

    svgHost.innerHTML = svgText;
    const svgEl = svgHost.querySelector("svg");
    if (svgEl) {
      buildInstrumentGutter(svgEl);
      buildAnchorsFromSvg(svgEl);
      updateVisuals(false);
    }
  }).catch((err) => {
    svgHost.innerHTML = '<p class="muted">Failed to load score assets: ' + escapeHtml(String(err)) + "</p>";
  });
})();
