<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>SkillSwap — Tukar Keahlian, Tanpa Uang</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,500;0,600;0,700;0,800;0,900;1,600&family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,300..500,0..1,0">
<style>
  :root{
    --cream:#F6F0E4;
    --cream-2:#EFE6D4;
    --ink:#2B2117;
    --ink-soft:#6B5D4F;
    --clay:#E8794A;
    --clay-dark:#C8622F;
    --mint-bg:#D9F0E3;
    --mint-ink:#1F7A52;
    --coral-bg:#F7D9CE;
    --coral-ink:#B8503A;
    --maroon:#463029;
    --maroon-2:#5A4038;
    --maroon-card:#5C433C;
    --gold:#E8A248;
    --line:#E4D9C6;
    --white:#FFFDF9;
    --shadow: 0 20px 45px -25px rgba(43,33,23,.35);
    --radius-lg: 28px;
    --radius-md: 18px;
    --radius-sm: 12px;
  }
  *{box-sizing:border-box;}
  html{scroll-behavior:smooth;}
  @media (prefers-reduced-motion: reduce){
    html{scroll-behavior:auto;}
    *{animation-duration:.001ms !important; transition-duration:.001ms !important;}
  }
  body{
    margin:0;
    font-family:'Inter',sans-serif;
    color:var(--ink);
    background:var(--cream);
    -webkit-font-smoothing:antialiased;
  }
  h1,h2,h3,.serif{ font-family:'Playfair Display', serif; margin:0; }
  p{ margin:0; }
  a{ color:inherit; text-decoration:none; }
  img{ display:block; max-width:100%; }
  button{ font-family:inherit; cursor:pointer; }
  .material-symbols-outlined{
    font-variation-settings: 'FILL' 0, 'wght' 400, 'GRAD' 0, 'opsz' 24;
    line-height:1; display:inline-block; vertical-align:middle;
  }
  .filled{ font-variation-settings: 'FILL' 1, 'wght' 500, 'GRAD' 0, 'opsz' 24; }
  :focus-visible{ outline:2.5px solid var(--clay-dark); outline-offset:3px; border-radius:4px; }

  .wrap{ max-width:1160px; margin:0 auto; padding:0 22px; }
  .eyebrow{
    display:inline-flex; align-items:center; gap:8px;
    background:var(--coral-bg); color:var(--coral-ink);
    font-weight:700; font-size:12.5px; letter-spacing:.12em;
    padding:8px 18px; border-radius:999px; text-transform:uppercase;
    margin-bottom:18px;
  }
  .section{ padding:88px 0; }
  .section-head{ text-align:center; max-width:640px; margin:0 auto 52px; }
  .section-head h2{ font-size:clamp(30px,4vw,44px); font-weight:800; line-height:1.15; margin-bottom:16px; }
  .section-head p{ color:var(--ink-soft); font-size:16.5px; line-height:1.65; }

  /* ---------- HEADER ---------- */
  header{
    position:sticky; top:0; z-index:60;
    background:rgba(246,240,228,.9); backdrop-filter:blur(10px);
    border-bottom:1px solid var(--line);
  }
  .nav-row{ display:flex; align-items:center; justify-content:space-between; padding:16px 22px; max-width:1160px; margin:0 auto;}
  .brand{ display:flex; align-items:center; gap:11px; font-size:21px; font-weight:700; }
  .brand-mark{
    width:38px; height:38px; border-radius:11px; background:linear-gradient(140deg,var(--clay),var(--clay-dark));
    display:flex; align-items:center; justify-content:center; color:#fff; flex-shrink:0;
    box-shadow:0 8px 16px -6px rgba(200,98,47,.6);
  }
  .desktop-nav{ display:none; align-items:center; gap:34px; font-weight:600; font-size:15px; color:var(--ink); }
  .desktop-nav a{ opacity:.82; transition:opacity .15s; }
  .desktop-nav a:hover{ opacity:1; }
  .nav-actions{ display:none; align-items:center; gap:12px; }
  .menu-btn{
    background:none; border:1.5px solid var(--line); width:44px; height:44px; border-radius:12px;
    display:flex; align-items:center; justify-content:center; color:var(--ink);
  }
  .user-chip{ display:flex; align-items:center; gap:9px; background:var(--white); border:1px solid var(--line); padding:6px 14px 6px 6px; border-radius:999px; font-weight:600; font-size:14px; }
  .user-chip .avatar{ width:30px;height:30px;border-radius:50%; }

  @media(min-width:900px){
    .desktop-nav{ display:flex; }
    .nav-actions{ display:flex; }
    .menu-btn.mobile-only{ display:none; }
  }

  .btn{
    display:inline-flex; align-items:center; justify-content:center; gap:8px;
    padding:14px 26px; border-radius:999px; font-weight:700; font-size:15px;
    border:none; transition:transform .15s ease, box-shadow .15s ease, background .15s ease;
    white-space:nowrap;
  }
  .btn:active{ transform:scale(.97); }
  .btn-primary{ background:var(--clay); color:#fff; box-shadow:0 14px 26px -12px rgba(200,98,47,.65); }
  .btn-primary:hover{ background:var(--clay-dark); }
  .btn-ghost{ background:transparent; border:1.5px solid var(--line); color:var(--ink); }
  .btn-ghost:hover{ background:var(--white); }
  .btn-outline-light{ background:transparent; border:1.5px solid rgba(255,255,255,.45); color:#fff; }
  .btn-outline-light:hover{ background:rgba(255,255,255,.12); }
  .btn-sm{ padding:9px 16px; font-size:13.5px; }
  .btn-block{ width:100%; }

  /* ---------- MOBILE MENU PANEL ---------- */
  .menu-panel{
    position:fixed; inset:0; z-index:80; display:none;
  }
  .menu-panel.open{ display:block; }
  .menu-backdrop{ position:absolute; inset:0; background:rgba(43,33,23,.45); }
  .menu-card{
    position:relative; max-width:1160px; margin:14px auto 0; background:var(--white);
    border-radius:0 0 24px 24px; padding:26px 26px 30px; box-shadow:var(--shadow);
    animation:slideDown .22s ease;
  }
  @keyframes slideDown{ from{ transform:translateY(-14px); opacity:0;} to{ transform:translateY(0); opacity:1;} }
  .menu-card a{ display:block; padding:13px 4px; font-size:19px; font-weight:600; border-bottom:1px solid var(--line); }
  .menu-card a:last-of-type{ border-bottom:none; }
  .menu-card .menu-actions{ display:flex; gap:12px; margin-top:20px; }
  .menu-close{ position:absolute; top:22px; right:22px; background:none; border:none; color:var(--ink); }

  /* ---------- HERO ---------- */
  .hero{
    position:relative; overflow:hidden; color:#fff;
    background: radial-gradient(120% 90% at 15% -10%, #C98A4F 0%, transparent 55%),
                radial-gradient(90% 70% at 100% 0%, #A9672F 0%, transparent 60%),
                linear-gradient(155deg,#8A5A2E 0%, #6E4525 55%, #56331B 100%);
    padding:76px 0 60px;
  }
  .hero::before{
    content:""; position:absolute; width:520px; height:520px; border-radius:50%;
    background:radial-gradient(circle,rgba(255,255,255,.08),transparent 70%);
    top:-160px; right:-140px;
  }
  .hero-inner{ position:relative; max-width:760px; margin:0 auto; text-align:center; padding:0 22px; }
  .hero-badge{
    display:inline-flex; align-items:center; gap:9px; background:rgba(255,255,255,.14);
    border:1px solid rgba(255,255,255,.25); padding:9px 20px; border-radius:999px;
    font-size:13.5px; font-weight:600; margin-bottom:30px;
  }
  .hero-dot{ width:7px;height:7px;border-radius:50%; background:#7FE0A8; }
  .hero h1{ font-size:clamp(38px,6.4vw,60px); font-weight:800; line-height:1.12; letter-spacing:-.01em; }
  .hero h1 .u{ text-decoration:underline; text-decoration-color:var(--clay); text-decoration-thickness:5px; text-underline-offset:8px; }
  .hero p.desc{ margin:26px auto 0; max-width:600px; font-size:17px; line-height:1.75; color:rgba(255,255,255,.85); }
  .hero p.desc b{ color:#fff; }
  .hero-ctas{ display:flex; flex-wrap:wrap; gap:14px; justify-content:center; margin-top:36px; }
  .hero-stats{
    display:grid; grid-template-columns:repeat(2,1fr); gap:28px 18px;
    max-width:640px; margin:64px auto 0; text-align:center;
  }
  @media(min-width:640px){ .hero-stats{ grid-template-columns:repeat(4,1fr); } }
  .hero-stats .num{ font-family:'Playfair Display',serif; font-size:clamp(26px,3.6vw,34px); font-weight:800; }
  .hero-stats .lbl{ font-size:13px; color:rgba(255,255,255,.72); margin-top:4px; }
  .scroll-cue{
    display:flex; margin:52px auto 0; width:46px; height:46px; border-radius:50%;
    border:1px solid rgba(255,255,255,.35); align-items:center; justify-content:center; color:#fff;
    background:rgba(255,255,255,.06);
  }

  /* ---------- CARA KERJA ---------- */
  .steps{ display:grid; gap:22px; }
  @media(min-width:820px){ .steps{ grid-template-columns:repeat(3,1fr); } }
  .step-card{
    background:var(--white); border:1px solid var(--line); border-radius:var(--radius-lg);
    padding:34px 30px; transition:transform .18s ease, box-shadow .18s ease;
  }
  .step-card:hover{ transform:translateY(-5px); box-shadow:var(--shadow); }
  .step-icon{
    width:56px; height:56px; border-radius:16px; display:flex; align-items:center; justify-content:center;
    color:#fff; margin-bottom:26px; font-size:26px;
  }
  .step-num{ font-family:'Playfair Display',serif; font-size:38px; font-weight:700; color:var(--line); margin-bottom:6px; }
  .step-card h3{ font-size:21px; font-weight:700; margin-bottom:10px; }
  .step-card p{ color:var(--ink-soft); font-size:15px; line-height:1.65; }

  /* ---------- KATEGORI ---------- */
  .cat-grid{ display:grid; grid-template-columns:repeat(2,1fr); gap:16px; }
  @media(min-width:700px){ .cat-grid{ grid-template-columns:repeat(3,1fr); } }
  @media(min-width:1000px){ .cat-grid{ grid-template-columns:repeat(4,1fr); } }
  .cat-card{
    background:var(--white); border:1px solid var(--line); border-radius:var(--radius-md);
    padding:26px 20px; text-align:center; transition:transform .16s ease, border-color .16s ease, box-shadow .16s ease;
  }
  .cat-card:hover{ transform:translateY(-4px); border-color:var(--clay); box-shadow:var(--shadow); }
  .cat-card.active{ border-color:var(--clay); background:#FFF7EF; }
  .cat-icon{
    width:52px; height:52px; border-radius:14px; background:var(--mint-bg); color:var(--mint-ink);
    display:flex; align-items:center; justify-content:center; margin:0 auto 16px; font-size:24px;
  }
  .cat-card h4{ font-family:'Playfair Display',serif; font-size:16.5px; font-weight:700; margin-bottom:5px; }
  .cat-card span{ font-size:13px; color:var(--ink-soft); }

  /* ---------- KEAHLIAN ---------- */
  .skills-section{ background:var(--cream-2); }
  .skills-top{ display:flex; align-items:flex-end; justify-content:space-between; gap:20px; flex-wrap:wrap; margin-bottom:30px; }
  .filter-row{ display:flex; gap:10px; overflow-x:auto; padding-bottom:6px; margin-bottom:34px; }
  .filter-row::-webkit-scrollbar{ display:none; }
  .chip{
    flex:0 0 auto; padding:10px 18px; border-radius:999px; border:1.5px solid var(--line);
    background:var(--white); font-size:14px; font-weight:600; color:var(--ink-soft); white-space:nowrap;
  }
  .chip.active{ background:var(--ink); border-color:var(--ink); color:#fff; }
  .skills-grid{ display:grid; grid-template-columns:1fr; gap:24px; }
  @media(min-width:700px){ .skills-grid{ grid-template-columns:repeat(2,1fr); } }
  @media(min-width:1050px){ .skills-grid{ grid-template-columns:repeat(3,1fr); } }
  .skill-card{
    background:var(--white); border-radius:var(--radius-lg); overflow:hidden; border:1px solid var(--line);
    transition:transform .18s ease, box-shadow .18s ease; display:flex; flex-direction:column;
  }
  .skill-card:hover{ transform:translateY(-6px); box-shadow:var(--shadow); }
  .skill-media{ position:relative; height:190px; }
  .skill-media img{ width:100%; height:100%; object-fit:cover; }
  .badge{ position:absolute; top:14px; padding:7px 14px; border-radius:999px; font-size:12.5px; font-weight:700; }
  .badge-cat{ left:14px; background:rgba(255,255,255,.92); color:var(--ink); }
  .badge-dur{ right:14px; background:var(--clay); color:#fff; }
  .skill-body{ padding:22px 22px 24px; display:flex; flex-direction:column; gap:12px; flex:1; }
  .skill-body h3{ font-size:19px; font-weight:700; line-height:1.3; }
  .skill-body p.desc{ color:var(--ink-soft); font-size:14px; line-height:1.6; flex:1; }
  .skill-foot{ display:flex; align-items:center; justify-content:space-between; padding-top:10px; border-top:1px solid var(--line); margin-top:4px; }
  .provider{ display:flex; align-items:center; gap:10px; }
  .provider img{ width:36px; height:36px; border-radius:50%; }
  .provider .name{ font-size:13.5px; font-weight:700; }
  .provider .rating{ font-size:12.5px; color:var(--ink-soft); display:flex; align-items:center; gap:3px; }
  .provider .rating .material-symbols-outlined{ font-size:14px; color:var(--gold); }
  .bookmark-btn{
    width:38px; height:38px; border-radius:50%; border:1.5px solid var(--line); background:var(--white);
    display:flex; align-items:center; justify-content:center; color:var(--ink-soft); flex-shrink:0;
    transition:all .15s ease;
  }
  .bookmark-btn.saved{ color:var(--clay); border-color:var(--clay); background:#FFF3EA; }
  .skills-more{ text-align:center; margin-top:44px; }

  /* ---------- TESTIMONI ---------- */
  .testi-grid{ display:grid; gap:22px; }
  @media(min-width:820px){ .testi-grid{ grid-template-columns:repeat(3,1fr); } }
  .testi-card{ background:var(--white); border:1px solid var(--line); border-radius:var(--radius-lg); padding:30px 28px; display:flex; flex-direction:column; gap:18px; }
  .stars{ color:var(--gold); display:flex; gap:3px; font-size:17px; }
  .testi-card q{ font-style:italic; color:var(--ink); font-size:15.5px; line-height:1.7; }
  .testi-who{ display:flex; align-items:center; gap:12px; padding-top:14px; border-top:1px solid var(--line); }
  .testi-who img{ width:44px; height:44px; border-radius:50%; }
  .testi-who .name{ font-weight:700; font-size:14.5px; }
  .testi-who .role{ font-size:13px; color:var(--ink-soft); }

  /* ---------- NEWSLETTER ---------- */
  .newsletter{ text-align:center; max-width:520px; margin:0 auto; }
  .nl-icon{
    width:64px; height:64px; border-radius:18px; background:#F7E3B8; color:var(--clay-dark);
    display:flex; align-items:center; justify-content:center; margin:0 auto 26px; font-size:30px;
  }
  .nl-form{ display:flex; gap:10px; margin:30px 0 16px; flex-wrap:wrap; }
  .nl-form input{ flex:1; min-width:200px; padding:15px 22px; border-radius:999px; border:1.5px solid var(--line); font-size:15px; font-family:inherit; background:var(--white); }
  .nl-form input:focus{ outline:none; border-color:var(--clay); }
  .fine{ font-size:13px; color:var(--ink-soft); }
  .fine a{ text-decoration:underline; }

  /* ---------- PREMIUM ---------- */
  .premium{ background:linear-gradient(160deg,#4A332B,#3A2721); color:#fff; }
  .premium .section-head p{ color:rgba(255,255,255,.72); }
  .premium .eyebrow{ background:rgba(255,255,255,.12); color:var(--gold); }
  .premium .section-head h2{ color:#fff; }
  .perk-grid{ display:grid; gap:16px; margin-bottom:44px; }
  @media(min-width:700px){ .perk-grid{ grid-template-columns:repeat(2,1fr); } }
  .perk{
    display:flex; gap:16px; align-items:flex-start; background:var(--maroon-card); border:1px solid rgba(255,255,255,.08);
    border-radius:var(--radius-md); padding:22px;
  }
  .perk-icon{ width:44px; height:44px; border-radius:12px; background:rgba(232,162,72,.18); color:var(--gold); display:flex; align-items:center; justify-content:center; flex-shrink:0; }
  .perk h4{ font-size:16px; font-weight:700; margin-bottom:6px; }
  .perk p{ font-size:14px; color:rgba(255,255,255,.72); line-height:1.6; }
  .price-card{ background:var(--maroon-card); border:1px solid rgba(255,255,255,.1); border-radius:var(--radius-lg); padding:44px 30px; text-align:center; }
  .price-card .price{ font-family:'Playfair Display',serif; font-size:clamp(28px,4vw,38px); font-weight:800; }
  .price-card .price em{ font-style:normal; color:var(--gold); }
  .price-card .price small{ font-size:16px; font-weight:500; color:rgba(255,255,255,.7); }
  .price-card .note{ font-size:14px; color:rgba(255,255,255,.65); margin:12px 0 30px; }
  .price-actions{ display:flex; flex-direction:column; gap:12px; max-width:340px; margin:0 auto; }
  .compare-table{ max-width:560px; margin:34px auto 0; width:100%; border-collapse:collapse; display:none; }
  .compare-table.show{ display:table; }
  .compare-table th,.compare-table td{ padding:12px 10px; text-align:center; border-bottom:1px solid rgba(255,255,255,.12); font-size:14px; }
  .compare-table th:first-child, .compare-table td:first-child{ text-align:left; color:rgba(255,255,255,.75); }
  .compare-table th{ color:var(--gold); font-weight:700; }
  .compare-table .material-symbols-outlined{ font-size:19px; }

  /* ---------- FOOTER ---------- */
  footer{ background:var(--maroon); color:rgba(255,255,255,.82); padding:64px 0 30px; }
  .foot-grid{ display:grid; gap:40px; grid-template-columns:1fr; margin-bottom:48px; }
  @media(min-width:820px){ .foot-grid{ grid-template-columns:1.4fr .8fr .8fr; } }
  footer .brand{ color:#fff; }
  .foot-desc{ margin:18px 0 22px; font-size:14.5px; line-height:1.7; max-width:340px; color:rgba(255,255,255,.65); }
  .soc{ display:flex; gap:10px; }
  .soc a{ width:38px; height:38px; border-radius:50%; background:rgba(255,255,255,.08); display:flex; align-items:center; justify-content:center; font-size:14px; font-weight:700; }
  footer h5{ color:#fff; font-size:15.5px; font-weight:700; margin-bottom:18px; }
  footer .flinks{ display:flex; flex-direction:column; gap:12px; font-size:14.5px; }
  footer .flinks a{ color:rgba(255,255,255,.68); }
  footer .flinks a:hover{ color:#fff; }
  .foot-bottom{ border-top:1px solid rgba(255,255,255,.12); padding-top:26px; text-align:center; font-size:13.5px; color:rgba(255,255,255,.55); }

  /* ---------- MODALS ---------- */
  .modal-overlay{
    position:fixed; inset:0; background:rgba(43,33,23,.55); z-index:100;
    display:none; align-items:center; justify-content:center; padding:20px; overflow-y:auto;
  }
  .modal-overlay.open{ display:flex; }
  .modal-box{
    background:var(--white); border-radius:26px; max-width:440px; width:100%; padding:34px 30px 30px;
    position:relative; animation:pop .18s ease; max-height:92vh; overflow-y:auto;
  }
  @keyframes pop{ from{ transform:scale(.95); opacity:0;} to{ transform:scale(1); opacity:1;} }
  .modal-close{ position:absolute; top:18px; right:18px; background:none; border:none; color:var(--ink-soft); }
  .modal-tabs{ display:flex; gap:8px; background:var(--cream-2); padding:5px; border-radius:999px; margin-bottom:26px; }
  .modal-tabs button{ flex:1; border:none; background:transparent; padding:10px; border-radius:999px; font-weight:700; font-size:14px; color:var(--ink-soft); }
  .modal-tabs button.active{ background:var(--white); color:var(--ink); box-shadow:0 4px 10px -4px rgba(0,0,0,.15); }
  .modal-box h3{ font-size:24px; font-weight:700; margin-bottom:8px; }
  .modal-box .sub{ color:var(--ink-soft); font-size:14px; margin-bottom:24px; }
  .field{ margin-bottom:16px; }
  .field label{ display:block; font-size:13.5px; font-weight:600; margin-bottom:7px; }
  .field input, .field select, .field textarea{
    width:100%; padding:13px 16px; border-radius:12px; border:1.5px solid var(--line); font-family:inherit;
    font-size:14.5px; background:var(--cream); color:var(--ink);
  }
  .field input:focus, .field select:focus, .field textarea:focus{ outline:none; border-color:var(--clay); background:var(--white); }
  .field textarea{ resize:vertical; min-height:90px; }
  .form-hint{ text-align:center; font-size:13.5px; color:var(--ink-soft); margin-top:18px; }
  .form-hint button{ background:none; border:none; color:var(--clay-dark); font-weight:700; text-decoration:underline; }

  /* ---------- TOAST ---------- */
  #toast{
    position:fixed; bottom:26px; left:50%; transform:translate(-50%,20px); z-index:200;
    background:var(--ink); color:#fff; padding:14px 24px; border-radius:999px; font-size:14.5px; font-weight:600;
    display:flex; align-items:center; gap:10px; opacity:0; pointer-events:none; transition:all .25s ease;
    box-shadow:0 20px 40px -18px rgba(0,0,0,.5);
  }
  #toast.show{ opacity:1; transform:translate(-50%,0); }
  #toast .material-symbols-outlined{ color:#7FE0A8; }

  .hidden{ display:none !important; }
</style>
</head>
<body>

<!-- HEADER -->
<header>
  <div class="nav-row">
    <div class="brand">
      <span class="brand-mark"><span class="material-symbols-outlined" style="font-size:20px;">sync_alt</span></span>
      SkillSwap
    </div>
    <nav class="desktop-nav">
      <a href="#beranda">Jelajahi</a>
      <a href="#cara-kerja">Cara Kerja</a>
      <a href="#kategori">Kategori</a>
      <a href="#keahlian">Keahlian Populer</a>
      <a href="#premium">Premium</a>
    </nav>
    <div class="nav-actions" id="desktopAuth">
      <button class="btn btn-ghost btn-sm" onclick="openAuth('masuk')">Masuk</button>
      <button class="btn btn-primary btn-sm" onclick="openAuth('daftar')">Daftar Gratis</button>
    </div>
    <button class="menu-btn mobile-only" onclick="toggleMenu(true)" aria-label="Buka menu">
      <span class="material-symbols-outlined">menu</span>
    </button>
  </div>
</header>

<!-- MOBILE MENU -->
<div class="menu-panel" id="menuPanel">
  <div class="menu-backdrop" onclick="toggleMenu(false)"></div>
  <div class="menu-card">
    <button class="menu-close" onclick="toggleMenu(false)" aria-label="Tutup menu"><span class="material-symbols-outlined">close</span></button>
    <a href="#beranda" onclick="toggleMenu(false)">Jelajahi</a>
    <a href="#cara-kerja" onclick="toggleMenu(false)">Cara Kerja</a>
    <a href="#kategori" onclick="toggleMenu(false)">Kategori</a>
    <a href="#keahlian" onclick="toggleMenu(false)">Keahlian Populer</a>
    <a href="#premium" onclick="toggleMenu(false)">Premium</a>
    <div class="menu-actions" id="mobileAuth">
      <button class="btn btn-ghost btn-block" onclick="toggleMenu(false); openAuth('masuk')">Masuk</button>
      <button class="btn btn-primary btn-block" onclick="toggleMenu(false); openAuth('daftar')">Daftar Gratis</button>
    </div>
  </div>
</div>

<!-- HERO -->
<section class="hero" id="beranda">
  <div class="hero-inner">
    <span class="hero-badge"><span class="hero-dot"></span> Lebih dari 5.000+ barter berhasil</span>
    <h1>Tukar Keahlian,<br><span class="u">Tanpa Uang</span></h1>
    <p class="desc">Platform barter keahlian yang menghubungkan orang-orang dengan keterampilan berbeda. Desainer tukar logo dengan roti artisan. Programmer tukar kode dengan les gitar. <b>Keahlianmu adalah mata uangmu.</b></p>
    <div class="hero-ctas">
      <button class="btn btn-primary" onclick="openAuth('daftar')">Mulai Barter Sekarang <span class="material-symbols-outlined" style="font-size:18px;">arrow_forward</span></button>
      <a href="#cara-kerja" class="btn btn-outline-light"><span class="material-symbols-outlined" style="font-size:18px;">play_circle</span> Lihat Cara Kerja</a>
    </div>
    <div class="hero-stats">
      <div><div class="num">12K+</div><div class="lbl">Pengguna Aktif</div></div>
      <div><div class="num">5.2K+</div><div class="lbl">Barter Berhasil</div></div>
      <div><div class="num">98%</div><div class="lbl">Rating Positif</div></div>
      <div><div class="num">150+</div><div class="lbl">Kategori Keahlian</div></div>
    </div>
    <a href="#cara-kerja" class="scroll-cue" aria-label="Gulir ke bawah"><span class="material-symbols-outlined">arrow_downward</span></a>
  </div>
</section>

<!-- CARA KERJA -->
<section class="section" id="cara-kerja">
  <div class="wrap">
    <div class="section-head">
      <span class="eyebrow">Proses Sederhana</span>
      <h2>Cara Kerja SkillSwap</h2>
      <p>Hanya tiga langkah mudah untuk mulai menukarkan keahlianmu. Tidak perlu uang, hanya perlu kemauan.</p>
    </div>
    <div class="steps">
      <div class="step-card">
        <div class="step-icon" style="background:var(--clay);"><span class="material-symbols-outlined">person_add</span></div>
        <div class="step-num">01</div>
        <h3>Daftar & Buat Profil</h3>
        <p>Daftar gratis, lengkapi profilmu, dan ceritakan keahlian apa yang kamu punya serta apa yang kamu butuhkan.</p>
      </div>
      <div class="step-card">
        <div class="step-icon" style="background:var(--mint-ink);"><span class="material-symbols-outlined">sync_alt</span></div>
        <div class="step-num">02</div>
        <h3>Tawarkan & Temukan</h3>
        <p>Unggah keahlianmu, jelajahi keahlian orang lain, dan temukan pasangan barter yang paling cocok untukmu.</p>
      </div>
      <div class="step-card">
        <div class="step-icon" style="background:#D9544A;"><span class="material-symbols-outlined">star</span></div>
        <div class="step-num">03</div>
        <h3>Barter & Dapatkan Rating</h3>
        <p>Sepakati barter, selesaikan pertukaran, dan dapatkan rating untuk membangun reputasimu di komunitas.</p>
      </div>
    </div>
  </div>
</section>

<!-- KATEGORI -->
<section class="section" id="kategori" style="padding-top:20px;">
  <div class="wrap">
    <div class="section-head">
      <span class="eyebrow">Kategori</span>
      <h2>Jelajahi Berbagai Keahlian</h2>
      <p>Dari desain hingga kuliner, temukan kategori yang sesuai dengan apa yang kamu tawarkan atau butuhkan.</p>
    </div>
    <div class="cat-grid" id="catGrid"></div>
  </div>
</section>

<!-- KEAHLIAN POPULER -->
<section class="section skills-section" id="keahlian">
  <div class="wrap">
    <div class="skills-top">
      <div>
        <span class="eyebrow">Keahlian Populer</span>
        <h2 style="font-size:clamp(28px,3.6vw,38px); font-weight:800;">Keahlian yang Paling Diminati</h2>
      </div>
      <button class="btn btn-ghost btn-sm" onclick="openPostSkill()"><span class="material-symbols-outlined" style="font-size:18px;">add</span> Tawarkan Keahlianmu</button>
    </div>
    <div class="filter-row" id="filterRow"></div>
    <div class="skills-grid" id="skillsGrid"></div>
    <div class="skills-more">
      <button class="btn btn-ghost" id="loadMoreBtn" onclick="showAllSkills()">Lihat Semua Keahlian <span class="material-symbols-outlined" style="font-size:18px;">arrow_forward</span></button>
    </div>
  </div>
</section>

<!-- TESTIMONI -->
<section class="section" id="testimoni">
  <div class="wrap">
    <div class="section-head">
      <span class="eyebrow">Testimoni</span>
      <h2>Cerita dari Komunitas Kami</h2>
      <p>Dengarkan langsung dari pengguna yang telah merasakan manfaat SkillSwap dalam hidup mereka.</p>
    </div>
    <div class="testi-grid" id="testiGrid"></div>
  </div>
</section>

<!-- NEWSLETTER -->
<section class="section" style="padding-top:10px;">
  <div class="wrap">
    <div class="newsletter">
      <div class="nl-icon"><span class="material-symbols-outlined">mail</span></div>
      <h2 style="font-size:clamp(26px,3.4vw,34px); font-weight:800;">Dapatkan Update Terbaru</h2>
      <p style="color:var(--ink-soft); margin-top:14px; line-height:1.65;">Langganan newsletter kami untuk mendapatkan tips barter, keahlian trending, dan penawaran eksklusif langsung ke inbox kamu.</p>
      <form class="nl-form" id="nlForm" onsubmit="return handleNewsletter(event)">
        <input type="email" id="nlEmail" placeholder="Masukkan email kamu" required>
        <button type="submit" class="btn btn-primary">Berlangganan <span class="material-symbols-outlined" style="font-size:18px;">arrow_forward</span></button>
      </form>
      <p class="fine">Tidak ada spam, unsubscribe kapan saja. Lihat <a href="#">Kebijakan Privasi</a> kami.</p>
    </div>
  </div>
</section>

<!-- PREMIUM -->
<section class="section premium" id="premium">
  <div class="wrap">
    <div class="section-head">
      <span class="eyebrow">Premium</span>
      <h2>Tingkatkan Pengalaman SkillSwap-mu</h2>
      <p>Dapatkan akses ke fitur eksklusif yang akan membantumu berkembang lebih cepat di komunitas.</p>
    </div>
    <div class="perk-grid">
      <div class="perk"><div class="perk-icon"><span class="material-symbols-outlined">verified</span></div><div><h4>Profil Terverifikasi</h4><p>Dapatkan badge verifikasi biru di profilmu dan tingkatkan kepercayaan komunitas.</p></div></div>
      <div class="perk"><div class="perk-icon"><span class="material-symbols-outlined">bolt</span></div><div><h4>Prioritas Pencarian</h4><p>Keahlianmu tampil di posisi teratas hasil pencarian, 3x lebih banyak dilihat.</p></div></div>
      <div class="perk"><div class="perk-icon"><span class="material-symbols-outlined">shield</span></div><div><h4>Garansi Barter</h4><p>Dapatkan perlindungan ekstra dengan garansi pengembalian kredit jika barter gagal.</p></div></div>
      <div class="perk"><div class="perk-icon"><span class="material-symbols-outlined">bar_chart</span></div><div><h4>Analitik Performa</h4><p>Pantau performa keahlianmu dengan dashboard analitik yang lengkap dan mendetail.</p></div></div>
      <div class="perk"><div class="perk-icon"><span class="material-symbols-outlined">support_agent</span></div><div><h4>Support Prioritas</h4><p>Dapatkan bantuan customer service dalam waktu kurang dari 1 jam, 24/7.</p></div></div>
      <div class="perk"><div class="perk-icon"><span class="material-symbols-outlined">card_giftcard</span></div><div><h4>Bonus Kredit Bulanan</h4><p>Dapatkan 200 Time Credits gratis setiap bulan sebagai anggota premium.</p></div></div>
    </div>
    <div class="price-card">
      <div class="price">Mulai dari <em>Rp 49.000</em><small>/bulan</small></div>
      <p class="note">Batalkan kapan saja. Tidak ada kontrak jangka panjang.</p>
      <div class="price-actions">
        <button class="btn btn-primary btn-block" onclick="openAuth('daftar', true)">Coba Premium Gratis 7 Hari <span class="material-symbols-outlined" style="font-size:18px;">arrow_forward</span></button>
        <button class="btn btn-outline-light btn-block" onclick="toggleCompare()">Bandingkan Paket</button>
      </div>
      <table class="compare-table" id="compareTable">
        <tr><th>Fitur</th><th>Gratis</th><th>Premium</th></tr>
        <tr><td>Barter tanpa batas</td><td><span class="material-symbols-outlined">check</span></td><td><span class="material-symbols-outlined">check</span></td></tr>
        <tr><td>Badge terverifikasi</td><td>—</td><td><span class="material-symbols-outlined">check</span></td></tr>
        <tr><td>Prioritas pencarian</td><td>—</td><td><span class="material-symbols-outlined">check</span></td></tr>
        <tr><td>Analitik performa</td><td>—</td><td><span class="material-symbols-outlined">check</span></td></tr>
        <tr><td>200 Time Credits/bulan</td><td>—</td><td><span class="material-symbols-outlined">check</span></td></tr>
      </table>
    </div>
  </div>
</section>

<!-- FOOTER -->
<footer>
  <div class="wrap">
    <div class="foot-grid">
      <div>
        <div class="brand"><span class="brand-mark"><span class="material-symbols-outlined" style="font-size:20px;">sync_alt</span></span>SkillSwap</div>
        <p class="foot-desc">Platform barter keahlian pertama di Indonesia. Tukarkan jasamu, dapatkan yang kamu butuhkan — tanpa uang.</p>
        <div class="soc">
          <a href="#" aria-label="X">X</a>
          <a href="#" aria-label="Instagram"><span class="material-symbols-outlined" style="font-size:17px;">photo_camera</span></a>
          <a href="#" aria-label="LinkedIn">in</a>
        </div>
      </div>
      <div>
        <h5>Tautan Cepat</h5>
        <div class="flinks">
          <a href="#cara-kerja">Cara Kerja</a>
          <a href="#kategori">Kategori</a>
          <a href="#keahlian">Keahlian Populer</a>
          <a href="#premium">Premium</a>
        </div>
      </div>
      <div>
        <h5>Kategori Populer</h5>
        <div class="flinks" id="footCats"></div>
      </div>
    </div>
    <div class="foot-bottom">© 2026 SkillSwap. Seluruh hak cipta dilindungi.</div>
  </div>
</footer>

<!-- AUTH MODAL -->
<div class="modal-overlay" id="authModal">
  <div class="modal-box">
    <button class="modal-close" onclick="closeModal('authModal')"><span class="material-symbols-outlined">close</span></button>
    <div class="modal-tabs">
      <button id="tabMasuk" onclick="switchAuthTab('masuk')">Masuk</button>
      <button id="tabDaftar" onclick="switchAuthTab('daftar')">Daftar Gratis</button>
    </div>
    <div id="authHeadWrap">
      <h3 id="authTitle">Selamat Datang Kembali</h3>
      <p class="sub" id="authSub">Masuk untuk melanjutkan barter keahlianmu.</p>
    </div>
    <form id="authForm" onsubmit="return handleAuth(event)">
      <div class="field hidden" id="nameField">
        <label>Nama Lengkap</label>
        <input type="text" id="authName" placeholder="Nama kamu">
      </div>
      <div class="field">
        <label>Email</label>
        <input type="email" id="authEmail" placeholder="nama@email.com" required>
      </div>
      <div class="field">
        <label>Kata Sandi</label>
        <input type="password" id="authPass" placeholder="Minimal 8 karakter" required minlength="6">
      </div>
      <button type="submit" class="btn btn-primary btn-block" id="authSubmitBtn">Masuk</button>
    </form>
    <p class="form-hint" id="authHint">Belum punya akun? <button onclick="switchAuthTab('daftar')">Daftar gratis</button></p>
  </div>
</div>

<!-- POST SKILL MODAL -->
<div class="modal-overlay" id="postModal">
  <div class="modal-box">
    <button class="modal-close" onclick="closeModal('postModal')"><span class="material-symbols-outlined">close</span></button>
    <h3>Tawarkan Keahlianmu</h3>
    <p class="sub">Isi detail keahlian yang ingin kamu barter dengan orang lain.</p>
    <form onsubmit="return handlePostSkill(event)">
      <div class="field">
        <label>Judul Keahlian</label>
        <input type="text" id="skillTitle" placeholder="Contoh: Desain Logo Profesional" required>
      </div>
      <div class="field">
        <label>Kategori</label>
        <select id="skillCategory" required></select>
      </div>
      <div class="field">
        <label>Estimasi Durasi (menit)</label>
        <input type="number" id="skillDuration" placeholder="Contoh: 90" min="15" step="15" required>
      </div>
      <div class="field">
        <label>Deskripsi</label>
        <textarea id="skillDesc" placeholder="Ceritakan keahlianmu secara singkat..." required></textarea>
      </div>
      <button type="submit" class="btn btn-primary btn-block">Publikasikan Keahlian</button>
    </form>
  </div>
</div>

<!-- SKILL DETAIL MODAL -->
<div class="modal-overlay" id="detailModal">
  <div class="modal-box" style="max-width:480px;">
    <button class="modal-close" onclick="closeModal('detailModal')"><span class="material-symbols-outlined">close</span></button>
    <div id="detailContent"></div>
  </div>
</div>

<div id="toast"><span class="material-symbols-outlined">check_circle</span><span id="toastMsg"></span></div>

<script>
/* ---------------- DATA ---------------- */
const categories = [
  {id:'desain', name:'Desain & Kreatif', icon:'palette', count:210},
  {id:'teknologi', name:'Teknologi & Programming', icon:'code', count:189},
  {id:'bahasa', name:'Bahasa & Terjemahan', icon:'translate', count:156},
  {id:'musik', name:'Musik & Audio', icon:'music_note', count:142},
  {id:'menulis', name:'Menulis & Konten', icon:'edit_note', count:198},
  {id:'marketing', name:'Marketing & Branding', icon:'campaign', count:167},
  {id:'bisnis', name:'Bisnis & Konsultasi', icon:'business_center', count:145},
  {id:'kesehatan', name:'Kesehatan & Kebugaran', icon:'favorite', count:123},
  {id:'pendidikan', name:'Pendidikan & Mentoring', icon:'school', count:178},
  {id:'kuliner', name:'Kuliner & Masak', icon:'restaurant', count:98},
  {id:'foto', name:'Fotografi & Video', icon:'photo_camera', count:134},
  {id:'kerajinan', name:'Kerajinan & DIY', icon:'content_cut', count:87},
];

let skills = [
  {id:1, title:'Desain Logo Profesional', category:'desain', duration:120, desc:'Saya akan mendesain logo kustom untuk bisnis atau brand Anda dengan gaya modern dan minimalis, lengkap dengan 3 kali revisi.', provider:'Rina Kusuma', rating:4.9, reviews:87, img:'https://picsum.photos/seed/skillswap-logo/600/450'},
  {id:2, title:'Konsultasi Bisnis 1 Jam', category:'bisnis', duration:60, desc:'Konsultasi bisnis 1-on-1 untuk UKM dan startup. Saya akan bantu analisis model bisnis dan strategi pertumbuhan.', provider:'Budi Santoso', rating:4.7, reviews:53, img:'https://picsum.photos/seed/skillswap-bisnis/600/450'},
  {id:3, title:'Jasa Pembuatan Website', category:'teknologi', duration:240, desc:'Pembuatan website portofolio atau landing page profesional, responsif, dan cepat menggunakan teknologi modern.', provider:'Dimas Prayoga', rating:4.8, reviews:64, img:'https://picsum.photos/seed/skillswap-web/600/450'},
  {id:4, title:'Kelas Bahasa Inggris Percakapan', category:'bahasa', duration:180, desc:'Sesi latihan percakapan bahasa Inggris santai untuk meningkatkan kepercayaan diri berbicara sehari-hari.', provider:'Maya Anggraini', rating:4.9, reviews:41, img:'https://picsum.photos/seed/skillswap-bahasa/600/450'},
  {id:5, title:'Sesi Foto Produk UMKM', category:'foto', duration:90, desc:'Pemotretan produk untuk katalog online dengan pencahayaan studio, hasil siap pakai untuk marketplace.', provider:'Sari Wulandari', rating:4.8, reviews:36, img:'https://picsum.photos/seed/skillswap-foto/600/450'},
  {id:6, title:'Aransemen & Rekaman Lagu', category:'musik', duration:150, desc:'Bantu aransemen ulang dan rekaman demo lagu di home studio dengan kualitas siap rilis.', provider:'Fajar Nugraha', rating:4.6, reviews:22, img:'https://picsum.photos/seed/skillswap-musik/600/450'},
  {id:7, title:'Kelas Mentoring Karier', category:'pendidikan', duration:75, desc:'Sesi mentoring persiapan karier, review CV, dan simulasi wawancara kerja untuk fresh graduate.', provider:'Andi Firmansyah', rating:4.9, reviews:58, img:'https://picsum.photos/seed/skillswap-mentor/600/450'},
  {id:8, title:'Kelas Membuat Roti Artisan', category:'kuliner', duration:180, desc:'Belajar membuat roti artisan dari dasar, mulai dari fermentasi hingga teknik pemanggangan yang tepat.', provider:'Wulan Ramadhani', rating:5.0, reviews:29, img:'https://picsum.photos/seed/skillswap-roti/600/450'},
  {id:9, title:'Strategi Konten Media Sosial', category:'marketing', duration:100, desc:'Menyusun strategi konten dan kalender posting untuk meningkatkan engagement brand di media sosial.', provider:'Putri Ayudia', rating:4.7, reviews:47, img:'https://picsum.photos/seed/skillswap-marketing/600/450'},
];

const testimonials = [
  {name:'Andi Firmansyah', role:'Freelance Designer', quote:'SkillSwap bener-bener mengubah cara saya bekerja. Saya mendesain logo untuk seorang baker, dan sebagai gantinya saya dapat roti artisan setiap minggu selama 2 bulan. Konsepnya jenius!'},
  {name:'Sari Wulandari', role:'UMKM Owner', quote:'Awalnya ragu, tapi setelah coba ternyata luar biasa! Saya tukar jasa masak katering dengan jasa foto produk. Sekarang produk saya terlihat profesional dan penjualan naik 40%.'},
  {name:'Rangga Pratama', role:'Mahasiswa', quote:'Sebagai mahasiswa, uang terbatas tapi ilmu ingin terus berkembang. Saya tukar jasa desain poster dengan les gitar dari kakak tingkat. Sekarang jago dua-duanya!'},
];

let bookmarks = new Set();
let currentUser = null;
let activeFilter = 'Semua';
let showAll = false;

/* ---------------- HELPERS ---------------- */
function avatarUrl(name, bg, fg){
  return `https://ui-avatars.com/api/?name=${encodeURIComponent(name)}&background=${bg}&color=${fg}&font-size=0.42&bold=true`;
}
function catName(id){ const c = categories.find(c=>c.id===id); return c ? c.name : id; }

function showToast(msg){
  const t = document.getElementById('toast');
  document.getElementById('toastMsg').textContent = msg;
  t.classList.add('show');
  clearTimeout(window._toastTimer);
  window._toastTimer = setTimeout(()=> t.classList.remove('show'), 2600);
}

/* ---------------- RENDER: CATEGORIES ---------------- */
function renderCategories(){
  const grid = document.getElementById('catGrid');
  grid.innerHTML = categories.map(c => `
    <button class="cat-card" onclick="filterByCategory('${c.id}')">
      <div class="cat-icon"><span class="material-symbols-outlined">${c.icon}</span></div>
      <h4>${c.name}</h4>
      <span>${c.count} keahlian</span>
    </button>
  `).join('');

  const foot = document.getElementById('footCats');
  foot.innerHTML = categories.slice(0,4).map(c => `<a href="#kategori">${c.name}</a>`).join('');
}

/* ---------------- RENDER: FILTER CHIPS ---------------- */
function renderFilters(){
  const row = document.getElementById('filterRow');
  const usedCats = ['Semua', ...new Set(skills.map(s=>s.category))];
  row.innerHTML = usedCats.map(c => {
    const label = c === 'Semua' ? 'Semua' : catName(c);
    const active = activeFilter === c ? 'active' : '';
    return `<button class="chip ${active}" onclick="setFilter('${c}')">${label}</button>`;
  }).join('');
}
function setFilter(c){
  activeFilter = c;
  renderFilters();
  renderSkills();
}
function filterByCategory(catId){
  activeFilter = catId;
  document.getElementById('keahlian').scrollIntoView({behavior:'smooth'});
  renderFilters();
  renderSkills();
}

/* ---------------- RENDER: SKILLS ---------------- */
function renderSkills(){
  const grid = document.getElementById('skillsGrid');
  let list = activeFilter === 'Semua' ? skills : skills.filter(s => s.category === activeFilter);
  const limited = showAll ? list : list.slice(0,6);

  if(limited.length === 0){
    grid.innerHTML = `<p style="grid-column:1/-1; text-align:center; color:var(--ink-soft); padding:40px 0;">Belum ada keahlian di kategori ini. Jadilah yang pertama menawarkan!</p>`;
    document.getElementById('loadMoreBtn').classList.add('hidden');
    return;
  }

  grid.innerHTML = limited.map(s => {
    const saved = bookmarks.has(s.id);
    return `
    <div class="skill-card">
      <div class="skill-media">
        <img src="${s.img}" alt="${s.title}" loading="lazy">
        <span class="badge badge-cat">${catName(s.category)}</span>
        <span class="badge badge-dur">${s.duration} menit</span>
      </div>
      <div class="skill-body">
        <h3>${s.title}</h3>
        <p class="desc">${s.desc}</p>
        <div class="skill-foot">
          <div class="provider" style="cursor:pointer;" onclick="openDetail(${s.id})">
            <img src="${avatarUrl(s.provider,'E8794A','fff')}" alt="${s.provider}">
            <div>
              <div class="name">${s.provider}</div>
              <div class="rating"><span class="material-symbols-outlined filled">star</span> ${s.rating.toFixed(1)} (${s.reviews})</div>
            </div>
          </div>
          <button class="bookmark-btn ${saved?'saved':''}" onclick="toggleBookmark(${s.id})" aria-label="Simpan">
            <span class="material-symbols-outlined ${saved?'filled':''}">bookmark</span>
          </button>
        </div>
      </div>
    </div>`;
  }).join('');

  document.getElementById('loadMoreBtn').classList.toggle('hidden', showAll || list.length <= 6);
}
function showAllSkills(){ showAll = true; renderSkills(); }

function toggleBookmark(id){
  if(bookmarks.has(id)){ bookmarks.delete(id); showToast('Dihapus dari tersimpan'); }
  else { bookmarks.add(id); showToast('Keahlian disimpan'); }
  renderSkills();
}

function openDetail(id){
  const s = skills.find(x=>x.id===id);
  if(!s) return;
  document.getElementById('detailContent').innerHTML = `
    <img src="${s.img}" style="width:100%; height:200px; object-fit:cover; border-radius:16px; margin-bottom:20px;" alt="${s.title}">
    <span class="eyebrow" style="margin-bottom:12px;">${catName(s.category)} · ${s.duration} menit</span>
    <h3 style="margin-bottom:10px;">${s.title}</h3>
    <p style="color:var(--ink-soft); font-size:14.5px; line-height:1.7; margin-bottom:20px;">${s.desc}</p>
    <div style="display:flex; align-items:center; gap:12px; padding:16px; background:var(--cream); border-radius:14px; margin-bottom:22px;">
      <img src="${avatarUrl(s.provider,'E8794A','fff')}" style="width:44px;height:44px;border-radius:50%;" alt="${s.provider}">
      <div>
        <div style="font-weight:700; font-size:14.5px;">${s.provider}</div>
        <div style="font-size:13px; color:var(--ink-soft); display:flex; align-items:center; gap:4px;"><span class="material-symbols-outlined filled" style="font-size:15px; color:var(--gold);">star</span> ${s.rating.toFixed(1)} (${s.reviews} ulasan)</div>
      </div>
    </div>
    <button class="btn btn-primary btn-block" onclick="closeModal('detailModal'); requestBarter('${s.title.replace(/'/g,"\\'")}')">Ajukan Barter <span class="material-symbols-outlined" style="font-size:18px;">arrow_forward</span></button>
  `;
  openModal('detailModal');
}
function requestBarter(title){
  if(!currentUser){ openAuth('masuk'); showToast('Masuk dulu untuk mengajukan barter'); return; }
  showToast(`Permintaan barter untuk "${title}" terkirim!`);
}

/* ---------------- RENDER: TESTIMONIALS ---------------- */
function renderTestimonials(){
  const grid = document.getElementById('testiGrid');
  const colors = ['E8794A','1F7A52','B8503A'];
  grid.innerHTML = testimonials.map((t,i) => `
    <div class="testi-card">
      <div class="stars">${'★'.repeat(5)}</div>
      <q>${t.quote}</q>
      <div class="testi-who">
        <img src="${avatarUrl(t.name, colors[i%3], 'fff')}" alt="${t.name}">
        <div>
          <div class="name">${t.name}</div>
          <div class="role">${t.role}</div>
        </div>
      </div>
    </div>
  `).join('');
}

/* ---------------- MOBILE MENU ---------------- */
function toggleMenu(open){
  document.getElementById('menuPanel').classList.toggle('open', open);
  document.body.style.overflow = open ? 'hidden' : '';
}

/* ---------------- MODALS ---------------- */
function openModal(id){ document.getElementById(id).classList.add('open'); document.body.style.overflow='hidden'; }
function closeModal(id){ document.getElementById(id).classList.remove('open'); document.body.style.overflow=''; }
document.querySelectorAll('.modal-overlay').forEach(m => {
  m.addEventListener('click', e => { if(e.target === m) closeModal(m.id); });
});

let authMode = 'masuk';
let premiumIntent = false;
function openAuth(mode, premium){
  premiumIntent = !!premium;
  switchAuthTab(mode);
  openModal('authModal');
}
function switchAuthTab(mode){
  authMode = mode;
  document.getElementById('tabMasuk').classList.toggle('active', mode==='masuk');
  document.getElementById('tabDaftar').classList.toggle('active', mode==='daftar');
  document.getElementById('nameField').classList.toggle('hidden', mode!=='daftar');
  document.getElementById('authName').required = mode==='daftar';
  document.getElementById('authTitle').textContent = mode==='masuk' ? 'Selamat Datang Kembali' : 'Buat Akun Gratis';
  document.getElementById('authSub').textContent = mode==='masuk' ? 'Masuk untuk melanjutkan barter keahlianmu.' : (premiumIntent ? 'Daftar dulu, lalu nikmati 7 hari Premium gratis.' : 'Gabung dan mulai tukar keahlianmu hari ini.');
  document.getElementById('authSubmitBtn').textContent = mode==='masuk' ? 'Masuk' : 'Daftar Gratis';
  document.getElementById('authHint').innerHTML = mode==='masuk'
    ? `Belum punya akun? <button onclick="switchAuthTab('daftar')">Daftar gratis</button>`
    : `Sudah punya akun? <button onclick="switchAuthTab('masuk')">Masuk</button>`;
}

function handleAuth(e){
  e.preventDefault();
  const email = document.getElementById('authEmail').value.trim();
  const name = authMode === 'daftar' ? document.getElementById('authName').value.trim() : email.split('@')[0];
  currentUser = { name: name || 'Pengguna', email };
  renderAuthState();
  closeModal('authModal');
  e.target.reset();
  showToast(authMode === 'masuk' ? `Selamat datang kembali, ${currentUser.name}!` : (premiumIntent ? 'Akun dibuat! Trial Premium 7 hari aktif.' : `Akun berhasil dibuat, halo ${currentUser.name}!`));
  premiumIntent = false;
  return false;
}

function renderAuthState(){
  const av = avatarUrl(currentUser.name, '463029', 'fff');
  const chip = `<div class="user-chip"><img class="avatar" src="${av}" alt="${currentUser.name}"><span>${currentUser.name.split(' ')[0]}</span><button onclick="logout()" style="background:none;border:none;color:var(--ink-soft);display:flex;align-items:center;" aria-label="Keluar"><span class="material-symbols-outlined" style="font-size:18px;">logout</span></button></div>`;
  document.getElementById('desktopAuth').innerHTML = chip;
  document.getElementById('mobileAuth').innerHTML = `<div style="display:flex;align-items:center;gap:10px;padding:8px 4px;"><img src="${av}" style="width:36px;height:36px;border-radius:50%;" alt="${currentUser.name}"><div><div style="font-weight:700;font-size:14.5px;">${currentUser.name}</div><button onclick="logout()" style="background:none;border:none;color:var(--ink-soft);font-size:13px;padding:0;">Keluar</button></div></div>`;
}
function logout(){
  currentUser = null;
  document.getElementById('desktopAuth').innerHTML = `<button class="btn btn-ghost btn-sm" onclick="openAuth('masuk')">Masuk</button><button class="btn btn-primary btn-sm" onclick="openAuth('daftar')">Daftar Gratis</button>`;
  document.getElementById('mobileAuth').innerHTML = `<button class="btn btn-ghost btn-block" onclick="toggleMenu(false); openAuth('masuk')">Masuk</button><button class="btn btn-primary btn-block" onclick="toggleMenu(false); openAuth('daftar')">Daftar Gratis</button>`;
  showToast('Kamu telah keluar');
}

/* ---------------- POST SKILL ---------------- */
function openPostSkill(){
  if(!currentUser){ openAuth('daftar'); showToast('Daftar dulu untuk menawarkan keahlian'); return; }
  const sel = document.getElementById('skillCategory');
  sel.innerHTML = categories.map(c => `<option value="${c.id}">${c.name}</option>`).join('');
  openModal('postModal');
}
function handlePostSkill(e){
  e.preventDefault();
  const newSkill = {
    id: Date.now(),
    title: document.getElementById('skillTitle').value.trim(),
    category: document.getElementById('skillCategory').value,
    duration: parseInt(document.getElementById('skillDuration').value,10) || 60,
    desc: document.getElementById('skillDesc').value.trim(),
    provider: currentUser ? currentUser.name : 'Kamu',
    rating: 5.0, reviews: 0,
    img: `https://picsum.photos/seed/skillswap-${Date.now()}/600/450`
  };
  skills.unshift(newSkill);
  activeFilter = 'Semua';
  showAll = true;
  renderFilters();
  renderSkills();
  closeModal('postModal');
  e.target.reset();
  document.getElementById('keahlian').scrollIntoView({behavior:'smooth'});
  showToast('Keahlian berhasil dipublikasikan!');
  return false;
}

/* ---------------- NEWSLETTER ---------------- */
function handleNewsletter(e){
  e.preventDefault();
  showToast('Berhasil berlangganan newsletter!');
  e.target.reset();
  return false;
}

/* ---------------- PREMIUM COMPARE ---------------- */
function toggleCompare(){
  document.getElementById('compareTable').classList.toggle('show');
}

/* ---------------- INIT ---------------- */
renderCategories();
renderFilters();
renderSkills();
renderTestimonials();
</script>
</body>
</html>
