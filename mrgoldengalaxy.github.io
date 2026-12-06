<!DOCTYPE html>
<html lang="ta">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no, viewport-fit=cover" />
  <meta name="theme-color" content="#0A0D14" />
  <meta name="apple-mobile-web-app-capable" content="yes" />
  <meta name="apple-mobile-web-app-status-bar-style" content="black-translucent" />
  <title>MR. GOLDEN GALAXY STUDIO PRO v48.0</title>
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Anek+Tamil:wght@400;600;800&family=Baloo+Thambi+2:wght@500;700;800&family=Cinzel:wght@700;900&family=Hind+Madurai:wght@400;600;700&family=Kavivanar&family=Mukta+Malar:wght@400;600;800&family=Noto+Sans+Tamil:wght@400;700;900&family=Noto+Serif+Tamil:wght@500;700;900&family=Orbitron:wght@600;800&family=Tiro+Tamil&display=swap" rel="stylesheet" />
  <script src="https://cdn.jsdelivr.net/npm/mp4-muxer@5.1.3/build/mp4-muxer.min.js"></script>
  <style>
    :root {
      --bg-dark: #0A0D14;
      --bg-panel: #111624;
      --bg-card: #161C2E;
      --gold: #FFD700;
      --gold-dim: rgba(255, 215, 0, 0.25);
      --cyan: #00E5FF;
      --cyan-dim: rgba(0, 229, 255, 0.22);
      --success: #00E676;
      --danger: #FF5252;
      --text-main: #F5F7FA;
      --text-muted: #94A3B8;
      --safe-top: env(safe-area-inset-top, 0px);
      --safe-bottom: env(safe-area-inset-bottom, 0px);
    }

    * {
      box-sizing: border-box;
      margin: 0;
      padding: 0;
      -webkit-tap-highlight-color: transparent;
      user-select: none;
    }

    html, body {
      width: 100%;
      height: 100dvh;
      overflow: hidden;
      background: radial-gradient(circle at 50% 0%, #172038 0%, var(--bg-dark) 65%);
      color: var(--text-main);
      font-family: 'Noto Sans Tamil', sans-serif;
    }

    .app-shell {
      display: flex;
      flex-direction: column;
      width: 100%;
      max-width: 520px;
      height: 100dvh;
      margin: 0 auto;
      padding-top: var(--safe-top);
      padding-bottom: var(--safe-bottom);
      position: relative;
      background: linear-gradient(180deg, rgba(16, 21, 34, 0.96) 0%, rgba(10, 13, 20, 0.99) 100%);
      border-left: 1px solid rgba(255, 215, 0, 0.12);
      border-right: 1px solid rgba(255, 215, 0, 0.12);
    }

    /* TOP HEADER */
    .studio-header {
      display: flex;
      align-items: center;
      justify-content: space-between;
      padding: 8px 12px 6px;
      border-bottom: 1px solid rgba(255, 215, 0, 0.18);
      flex-shrink: 0;
    }

    .brand-left {
      display: flex;
      align-items: center;
      gap: 9px;
      min-width: 0;
    }

    .mg-emblem {
      width: 36px;
      height: 36px;
      border-radius: 50%;
      border: 2px solid var(--gold);
      background: radial-gradient(circle, #2A2208 0%, #0D1018 100%);
      display: flex;
      align-items: center;
      justify-content: center;
      font-family: 'Cinzel', serif;
      font-weight: 900;
      font-size: 13px;
      color: var(--gold);
      box-shadow: 0 0 12px rgba(255, 215, 0, 0.4);
      flex-shrink: 0;
    }

    .brand-titles {
      min-width: 0;
    }

    .brand-titles h1 {
      font-family: 'Orbitron', sans-serif;
      font-size: 12px;
      font-weight: 800;
      letter-spacing: 0.5px;
      background: linear-gradient(90deg, #FFE875, #FFD700, #FFA500);
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
      white-space: nowrap;
      overflow: hidden;
      text-overflow: ellipsis;
    }

    .brand-titles p {
      font-size: 10.5px;
      color: var(--cyan);
      font-weight: 600;
      margin-top: 1px;
    }

    .pro-badge {
      padding: 4px 9px;
      border-radius: 20px;
      border: 1px solid var(--cyan);
      background: rgba(0, 229, 255, 0.12);
      color: var(--cyan);
      font-family: 'Orbitron', sans-serif;
      font-size: 9.5px;
      font-weight: 800;
      box-shadow: 0 0 10px rgba(0, 229, 255, 0.25);
      flex-shrink: 0;
    }

    /* PLATFORM MODE PILL SWITCH */
    .mode-bar {
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 6px;
      padding: 6px 12px;
      background: rgba(17, 22, 36, 0.9);
      border-bottom: 1px solid rgba(255, 255, 255, 0.06);
      flex-shrink: 0;
    }

    .mode-pill-group {
      display: flex;
      flex: 1;
      background: #080B11;
      border: 1px solid rgba(255, 215, 0, 0.28);
      border-radius: 999px;
      padding: 2px;
    }

    .mode-btn {
      flex: 1;
      border: none;
      background: transparent;
      color: var(--text-muted);
      font-size: 11px;
      font-weight: 700;
      padding: 5px 8px;
      border-radius: 999px;
      cursor: pointer;
      transition: all 0.25s ease;
    }

    .mode-btn.active-yt {
      background: linear-gradient(90deg, #FFD700, #FFA000);
      color: #080B11;
      box-shadow: 0 0 10px rgba(255, 215, 0, 0.45);
    }

    .mode-btn.active-ig {
      background: linear-gradient(90deg, #00E5FF, #FF2A85);
      color: #FFFFFF;
      box-shadow: 0 0 10px rgba(0, 229, 255, 0.45);
    }

    /* LIVE CINEMA MONITOR */
    .monitor-zone {
      padding: 6px 12px 4px;
      display: flex;
      flex-direction: column;
      align-items: center;
      flex-shrink: 0;
    }

    .monitor-frame {
      width: 100%;
      background: #06080D;
      border: 1px solid rgba(255, 215, 0, 0.35);
      border-radius: 14px;
      padding: 6px;
      box-shadow: 0 6px 22px rgba(0, 0, 0, 0.65), inset 0 0 14px rgba(255, 215, 0, 0.08);
      display: flex;
      flex-direction: column;
      align-items: center;
    }

    .monitor-label {
      width: 100%;
      display: flex;
      justify-content: space-between;
      align-items: center;
      font-size: 10px;
      color: var(--text-muted);
      margin-bottom: 4px;
      padding: 0 4px;
    }

    .canvas-wrapper {
      width: 100%;
      display: flex;
      justify-content: center;
      align-items: center;
      background: #000;
      border-radius: 10px;
      overflow: hidden;
      position: relative;
      border: 1px solid rgba(0, 229, 255, 0.22);
    }

    canvas#cinemaCanvas {
      display: block;
      max-width: 100%;
      max-height: 215px;
      object-fit: contain;
    }

    /* SPECTRUM & TRANSPORT */
    .spectrum-bar-wrap {
      width: 100%;
      margin-top: 6px;
    }

    canvas#spectrumCanvas {
      width: 100%;
      height: 28px;
      display: block;
    }

    .seek-row {
      display: flex;
      align-items: center;
      gap: 8px;
      margin-top: 2px;
      font-size: 10px;
      color: var(--gold);
      font-family: 'Orbitron', sans-serif;
    }

    .seek-row input[type="range"] {
      flex: 1;
      accent-color: var(--gold);
      height: 4px;
      background: #1E293B;
      border-radius: 4px;
    }

    .transport-row {
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 18px;
      margin-top: 4px;
    }

    .t-btn {
      background: rgba(255, 255, 255, 0.05);
      border: 1px solid rgba(255, 215, 0, 0.25);
      color: var(--text-main);
      width: 30px;
      height: 30px;
      border-radius: 50%;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 12px;
      cursor: pointer;
    }

    .t-btn.play-main {
      width: 36px;
      height: 36px;
      background: linear-gradient(135deg, var(--gold), #FF9800);
      color: #080B11;
      font-weight: 900;
      border: none;
      box-shadow: 0 0 14px rgba(255, 215, 0, 0.5);
    }

    /* PRO STUDIO DRAWER (SCROLLABLE WORKSPACE) */
    .studio-drawer {
      flex: 1;
      overflow-y: auto;
      padding: 6px 12px 14px;
      display: flex;
      flex-direction: column;
      gap: 8px;
      scrollbar-width: none;
    }
    .studio-drawer::-webkit-scrollbar { display: none; }

    .drawer-handle {
      text-align: center;
      font-size: 10px;
      font-weight: 700;
      color: var(--gold);
      letter-spacing: 0.6px;
      padding-bottom: 2px;
      border-bottom: 1px dashed rgba(255, 215, 0, 0.25);
    }

    .step-card {
      background: var(--bg-panel);
      border: 1px solid rgba(255, 215, 0, 0.2);
      border-radius: 14px;
      padding: 10px;
      transition: border-color 0.25s ease;
    }

    .step-card.completed {
      border-color: rgba(0, 230, 118, 0.45);
    }

    .step-header {
      display: flex;
      align-items: center;
      justify-content: space-between;
      margin-bottom: 8px;
    }

    .step-title {
      font-size: 12px;
      font-weight: 700;
      color: var(--gold);
      display: flex;
      align-items: center;
      gap: 6px;
    }

    .status-pill {
      font-size: 9.5px;
      font-weight: 700;
      padding: 2px 8px;
      border-radius: 999px;
      background: rgba(148, 163, 184, 0.15);
      color: var(--text-muted);
    }

    .status-pill.done {
      background: rgba(0, 230, 118, 0.16);
      color: var(--success);
      border: 1px solid rgba(0, 230, 118, 0.4);
    }

    .pill-grid {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 7px;
    }

    .glow-pill {
      border-radius: 999px;
      padding: 8px 10px;
      font-size: 11px;
      font-weight: 700;
      cursor: pointer;
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 5px;
      background: #0D121D;
      transition: transform 0.15s ease;
      text-align: center;
    }
    .glow-pill:active { transform: scale(0.96); }

    .pill-gold {
      border: 1px solid var(--gold);
      color: var(--gold);
      box-shadow: inset 0 0 8px rgba(255, 215, 0, 0.15);
    }

    .pill-cyan {
      border: 1px solid var(--cyan);
      color: var(--cyan);
      box-shadow: inset 0 0 8px rgba(0, 229, 255, 0.15);
    }

    .pill-fill-gold {
      background: linear-gradient(90deg, #FFD700, #FFA000);
      color: #080B11;
      border: none;
      box-shadow: 0 0 14px rgba(255, 215, 0, 0.4);
    }

    .pill-fill-cyan {
      background: linear-gradient(90deg, #00E5FF, #0091EA);
      color: #05080F;
      border: none;
      box-shadow: 0 0 14px rgba(0, 229, 255, 0.4);
    }

    /* HORIZONTAL SWIPE CHIPS */
    .chip-scroller {
      display: flex;
      gap: 6px;
      overflow-x: auto;
      padding: 4px 0;
      scrollbar-width: none;
    }
    .chip-scroller::-webkit-scrollbar { display: none; }

    .style-chip {
      flex-shrink: 0;
      padding: 5px 11px;
      border-radius: 999px;
      font-size: 10.5px;
      font-weight: 700;
      background: #0B0F19;
      border: 1px solid rgba(255, 255, 255, 0.16);
      color: var(--text-main);
      cursor: pointer;
    }

    .style-chip.active {
      border-color: var(--gold);
      background: rgba(255, 215, 0, 0.18);
      color: var(--gold);
      box-shadow: 0 0 8px rgba(255, 215, 0, 0.3);
    }

    /* LYRICS TEXTAREA WITH CORNER CLEAR */
    .lyrics-box-wrap {
      position: relative;
      width: 100%;
      margin-bottom: 8px;
    }

    textarea#lyricsInput {
      width: 100%;
      height: 92px;
      background: #080B12;
      border: 1px solid rgba(0, 229, 255, 0.3);
      border-radius: 10px;
      padding: 8px 34px 24px 10px;
      color: #FFFFFF;
      font-family: 'Noto Sans Tamil', sans-serif;
      font-size: 12px;
      line-height: 1.5;
      resize: none;
      user-select: text;
    }

    textarea#lyricsInput:focus {
      outline: none;
      border-color: var(--gold);
    }

    .clear-corner-btn {
      position: absolute;
      right: 7px;
      bottom: 7px;
      background: rgba(255, 82, 82, 0.18);
      border: 1px solid rgba(255, 82, 82, 0.5);
      color: #FF8A80;
      font-size: 10px;
      font-weight: 700;
      padding: 2px 7px;
      border-radius: 6px;
      cursor: pointer;
    }

    /* PHOTO THUMBNAIL STRIP */
    .photo-strip {
      display: flex;
      gap: 6px;
      overflow-x: auto;
      padding: 6px 0;
    }

    .photo-thumb {
      width: 46px;
      height: 46px;
      border-radius: 8px;
      object-fit: cover;
      border: 1.5px solid var(--cyan);
      flex-shrink: 0;
    }

    .control-row {
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 8px;
      margin-top: 6px;
      font-size: 11px;
    }

    select.studio-select {
      background: #090D16;
      color: var(--text-main);
      border: 1px solid rgba(255, 215, 0, 0.35);
      border-radius: 8px;
      padding: 5px 8px;
      font-size: 11px;
      flex: 1;
    }

    .trimmer-box {
      background: #090D16;
      border: 1px solid rgba(0, 229, 255, 0.25);
      border-radius: 10px;
      padding: 7px;
      margin-top: 7px;
      font-size: 10.5px;
    }

    .progress-bar-bg {
      width: 100%;
      height: 8px;
      background: #080B12;
      border-radius: 999px;
      overflow: hidden;
      margin-top: 8px;
      border: 1px solid rgba(255, 215, 0, 0.25);
      display: none;
    }

    .progress-bar-fill {
      height: 100%;
      width: 0%;
      background: linear-gradient(90deg, var(--gold), var(--cyan));
      transition: width 0.15s linear;
    }

    /* BOTTOM NAVIGATION DOCK */
    .bottom-dock {
      display: grid;
      grid-template-columns: repeat(4, 1fr);
      background: #080B12;
      border-top: 1px solid rgba(255, 215, 0, 0.24);
      padding: 6px 4px;
      flex-shrink: 0;
    }

    .dock-item {
      background: transparent;
      border: none;
      color: var(--text-muted);
      display: flex;
      flex-direction: column;
      align-items: center;
      gap: 2px;
      font-size: 10px;
      font-weight: 700;
      cursor: pointer;
    }

    .dock-item svg {
      width: 19px;
      height: 19px;
      stroke: currentColor;
      fill: none;
      stroke-width: 1.8;
    }

    .dock-item.active {
      color: var(--gold);
      text-shadow: 0 0 8px rgba(255, 215, 0, 0.5);
    }

    .hidden-tab { display: none; }
  </style>
</head>
<body>
  <div class="app-shell">
    <!-- TOP HEADER -->
    <header class="studio-header">
      <div class="brand-left">
        <div class="mg-emblem">MG</div>
        <div class="brand-titles">
          <h1>MR. GOLDEN GALAXY STUDIO</h1>
          <p>ஹாய் முத்துராஜு! Ready to Create ✨</p>
        </div>
      </div>
      <div class="pro-badge">PRO v48.0</div>
    </header>

    <!-- YOUTUBE 16:9 vs INSTAGRAM 9:16 SWITCHER -->
    <div class="mode-bar">
      <div class="mode-pill-group">
        <button id="btnModeYT" class="mode-btn active-yt" onclick="setPlatform('youtube')">YouTube 16:9</button>
        <button id="btnModeIG" class="mode-btn" onclick="setPlatform('instagram')">Instagram 9:16</button>
      </div>
    </div>

    <!-- LIVE CINEMA MONITOR -->
    <section class="monitor-zone">
      <div class="monitor-frame">
        <div class="monitor-label">
          <span id="monitorModeLabel">Live Cinema Monitor • 16:9 Widescreen</span>
[x]           <span id="autoSaveBadge" style="color:#00E676;"> Auto-Saved</span>
        </div>
        <div class="canvas-wrapper">
          <canvas id="cinemaCanvas" width="1280" height="720"></canvas>
        </div>

        <!-- 40-BAR GOLD TO CYAN SPECTRUM -->
        <div class="spectrum-bar-wrap">
          <canvas id="spectrumCanvas" width="440" height="28"></canvas>
          <div class="seek-row">
            <span id="curTimeTxt">00:00</span>
            <input type="range" id="seekSlider" min="0" max="100" value="0" step="0.1" />
            <span id="durTimeTxt">00:00</span>
          </div>
          <div class="transport-row">
            <button class="t-btn" onclick="skipTime(-5)" title="Back 5s">⏮</button>
            <button class="t-btn play-main" id="playPauseBtn" onclick="togglePlay()">▶</button>
            <button class="t-btn" onclick="skipTime(5)" title="Forward 5s">⏭</button>
            <button class="t-btn" onclick="toggleLoop()" id="loopBtn" title="Repeat">🔁</button>
          </div>
        </div>
      </div>
    </section>

    <!-- SWIPEABLE PRO STUDIO DRAWER (4-STEP SEQUENTIAL PIPELINE) -->
    <main class="studio-drawer" id="drawerScroll">
      <div class="drawer-handle">▲ PRO STUDIO DRAWER • 4-STEP WORKSTATION ▲</div>

      <!-- TAB 1: MEDIA & AUDIO (STEP 1) -->
      <div id="tab-media" class="tab-pane">
        <div class="step-card" id="cardStep1">
          <div class="step-header">
            <span class="step-title">Step 1: 🎵 ஆடியோ & Cut Song Trimmer</span>
            <span class="status-pill" id="statusStep1">Pending</span>
          </div>
          <div class="pill-grid">
            <label class="glow-pill pill-gold">
              🎵 பாடல் சேர் (MP3/WAV)
              <input type="file" id="audioFileInput" accept="audio/*" hidden />
            </label>
            <button class="glow-pill pill-cyan" onclick="runStep1AudioAnalyzer()">
              ⚡ Step 1: ஆடியோ ரெடி செய்
            </button>
          </div>
          <div class="trimmer-box" id="trimmerBox">
            <div style="display:flex; justify-content:space-between; color:var(--cyan); font-weight:700; margin-bottom:4px;">
              <span>✂️ Instagram 30s Cut Song Trimmer</span>
              <span id="trimRangeLabel">00:00 - Full</span>
            </div>
            <div style="display:flex; gap:6px; align-items:center;">
              <span style="font-size:10px;">Start:</span>
              <input type="range" id="trimStart" min="0" max="100" value="0" style="flex:1; accent-color:var(--cyan);" oninput="updateTrimUI()" />
              <button class="style-chip" onclick="apply30SecCut()">30s Auto Cut</button>
            </div>
          </div>
        </div>

        <div class="step-card" id="cardStep3Media" style="margin-top:8px;">
          <div class="step-header">
            <span class="step-title">Step 3A: 🖼️ கேலரி போட்டோக்கள் (Multiple)</span>
            <span class="status-pill" id="photoCountPill">0 Photos</span>
          </div>
          <div class="pill-grid">
            <label class="glow-pill pill-cyan">
              🖼️ போட்டோக்கள் சேர்
              <input type="file" id="photoFilesInput" accept="image/*" multiple hidden />
            </label>
            <button class="glow-pill pill-gold" onclick="runStep3PhotoMatcher()">
              🤖 AI போட்டோ மேட்சர்
            </button>
          </div>
          <div class="photo-strip" id="photoStrip"></div>
        </div>
      </div>

      <!-- TAB 2: LYRICS AI (STEP 2) -->
      <div id="tab-lyrics" class="tab-pane hidden-tab">
        <div class="step-card" id="cardStep2">
          <div class="step-header">
            <span class="step-title">Step 2: 📝 தமிழ் வரிகள் & Vocal AI Sync</span>
            <span class="status-pill" id="statusStep2">Pending</span>
          </div>
          <div class="lyrics-box-wrap">
            <textarea id="lyricsInput" placeholder="உங்கள் தமிழ் பாடல் வரிகளை இங்கே பேஸ்ட் செய்யவும் அல்லது Voice AI மூலம் பேசவும்..."></textarea>
            <button class="clear-corner-btn" onclick="clearLyricsBox()">✕ Clear</button>
          </div>
          <div class="pill-grid">
            <button class="glow-pill pill-cyan" id="voiceDictateBtn" onclick="startTamilVoiceAI()">
              🎤 தமிழ் Voice AI
            </button>
            <button class="glow-pill pill-fill-gold" onclick="runStep2LyricsSync()">
              ⚡ Step 2: AI Auto-Sync
            </button>
          </div>
          <div class="control-row">
            <button class="style-chip" style="flex:1;" onclick="autoSplitLongLines()">✂️ நீள வரிகளை 2-ஆக பிரி</button>
            <button class="style-chip" style="flex:1;" onclick="tapSyncCurrentLine()">👆 Tap Sync (Live)</button>
          </div>
        </div>
      </div>

      <!-- TAB 3: DESIGN & 25+ FX (STEP 3B) -->
      <div id="tab-design" class="tab-pane hidden-tab">
        <div class="step-card" id="cardS