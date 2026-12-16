<!DOCTYPE html>
<html lang="it">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<title>Ritmo · diario allenamento</title>
<link rel="manifest" href="manifest.webmanifest">
<link rel="icon" type="image/png" href="icon-192.png">
<link rel="apple-touch-icon" href="icon-192.png">
<meta name="theme-color" content="#23262b">
<meta name="mobile-web-app-capable" content="yes">
<meta name="claude:search" content="Diario di allenamento per la palestra e la casa: si sceglie la seduta del giorno, si segnano serie, ripetizioni e carichi, e parte da solo il recupero con voce guida e bip. Ha figure animate degli esercizi, storico delle sedute, progressi e record, in stile app di tracciamento allenamenti come un diario serie e pesi.">
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Barlow+Condensed:wght@600;700;800&family=Inter:wght@400;500;600;700&display=swap">
<style>
:root{color-scheme:light dark;
--bg:light-dark(#f4f2ee,#141517);--card:light-dark(#ffffff,#1e2023);--ink:light-dark(#1b1c1f,#f1efea);--mut:light-dark(#62656b,#a3a7ad);
--line:light-dark(#e2dfd8,#2e3135);--hot:#ff5a36;--hotink:#1b1c1f;--rub:light-dark(#23262b,#0b0c0d);--ok:light-dark(#1f8a5b,#4cc98d);
--fig:light-dark(#23262b,#f1efea);--far:light-dark(#b9bcc1,#5a5e64);--prop:light-dark(#c9cbcf,#3b3f45);--warn:light-dark(#b3261e,#ff8a80);
--d:"Barlow Condensed","Arial Narrow",system-ui,sans-serif;--b:"Inter",system-ui,-apple-system,"Segoe UI",sans-serif}
:root[data-theme=light]{color-scheme:light}:root[data-theme=dark]{color-scheme:dark}
*{box-sizing:border-box;min-width:0}
body{margin:0;background:var(--bg);color:var(--ink);font:16px/1.5 var(--b);overflow-x:clip;padding-bottom:calc(76px + env(safe-area-inset-bottom,0px))}
button,input,select,textarea{font:inherit;color:inherit}
button{cursor:pointer}
:focus-visible{outline:3px solid var(--hot);outline-offset:2px}
h1,h2,h3{font-family:var(--d);line-height:1.05;margin:0}
.wrap{max-width:860px;margin:0 auto;padding:0 max(16px,env(safe-area-inset-left)) 0 max(16px,env(safe-area-inset-right))}
header.top{background:var(--rub);color:#f1efea;padding-top:max(14px,env(safe-area-inset-top))}
header.top .wrap{display:flex;align-items:center;gap:12px;padding-block:10px 12px}
.logo{font-family:var(--d);font-weight:800;font-size:30px;letter-spacing:.01em}
.logo i{font-style:normal;color:var(--hot)}
.who{margin-left:auto;font-size:14px;opacity:.8;text-align:right}
.pill{display:inline-block;font-size:13px;font-weight:600;padding:2px 10px;border-radius:99px;background:var(--hot);color:var(--hotink)}
.hero{background:var(--hot);color:var(--hotink)}
.hero .wrap{padding-block:22px 26px;display:grid;grid-template-columns:minmax(0,1.3fr) minmax(0,1fr);gap:18px;align-items:center}
.hero h1{font-size:clamp(40px,9vw,64px);font-weight:800}
.hero p{margin:6px 0 0;font-weight:500;max-width:46ch}
.hero .fig svg{width:100%;height:auto;display:block}
.hero .fig .lim{stroke:var(--hotink)}.hero .fig .head{fill:var(--hotink)}.hero .fig .far{stroke:#8a2d18}.hero .fig .floor{stroke:#8a2d18}.hero .fig .furn{stroke:#c9431f}
.big{font:inherit;font-weight:700;font-size:18px;border:0;border-radius:12px;padding:14px 22px;background:var(--rub);color:#f1efea;min-height:52px}
.big.alt{background:transparent;border:2px solid currentColor;color:inherit}
.row{display:flex;gap:10px;flex-wrap:wrap;align-items:center}
.sec{padding-block:22px 6px}
.sec h2{font-size:28px;font-weight:700;margin-bottom:10px}
.card{background:var(--card);border:1px solid var(--line);border-radius:14px;padding:14px 16px}
.grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(min(250px,100%),1fr));gap:12px}
.mut{color:var(--mut)}.small{font-size:14px}
.week{display:grid;grid-template-columns:repeat(7,minmax(0,1fr));gap:6px;margin-top:8px}
.week div{text-align:center;font-size:13px;color:var(--mut)}
.week b{display:grid;place-items:center;height:40px;border-radius:10px;border:1px solid var(--line);background:var(--card);font-family:var(--d);font-size:18px;color:var(--ink)}
.week b.on{background:var(--hot);border-color:var(--hot);color:var(--hotink)}
.week b.walk{border:3px solid var(--hot)}
.week b.today{outline:2px solid var(--ink);outline-offset:1px}
.rt{display:grid;gap:6px;text-align:left;border:1px solid var(--line);background:var(--card);border-radius:14px;padding:14px 16px;width:100%}
.rt h3{font-size:24px}.rt.next{border:2px solid var(--hot)}
.rt ul{margin:2px 0 0;padding-left:18px;font-size:14px;color:var(--mut)}
nav.tabs{position:fixed;left:0;right:0;bottom:0;z-index:30;background:var(--rub);display:flex;justify-content:center;padding-bottom:env(safe-area-inset-bottom,0px)}
nav.tabs button{flex:1;max-width:170px;border:0;background:none;color:#c9ccd1;padding:10px 4px 12px;font-weight:600;font-size:14px;min-height:56px}
nav.tabs button[aria-current=page]{color:var(--hot);box-shadow:inset 0 3px 0 var(--hot)}
/* allenamento */
#wo{position:fixed;inset:0;z-index:40;background:var(--bg);overflow-y:auto;padding-bottom:140px}
#wo[hidden]{display:none}
.wohead{position:sticky;top:0;z-index:5;background:var(--rub);color:#f1efea;padding-top:max(8px,env(safe-area-inset-top))}
.wohead .wrap{display:flex;gap:10px;align-items:center;padding-block:8px}
.wohead h2{font-size:22px}
.clock{font-family:var(--d);font-size:26px;font-variant-numeric:tabular-nums;color:var(--hot)}
.hbtn{border:1px solid #5a5e64;background:none;color:#f1efea;border-radius:10px;padding:8px 12px;font-weight:600;min-height:44px}
.hbtn.go{background:var(--hot);border-color:var(--hot);color:var(--hotink)}
.blk{margin-top:22px}
.blk>h3{font-size:24px;display:flex;gap:10px;align-items:baseline}
.blk>h3 small{font-family:var(--b);font-size:14px;color:var(--mut);font-weight:500}
.exc{background:var(--card);border:1px solid var(--line);border-radius:14px;margin-top:10px;overflow:hidden}
.exh{display:grid;grid-template-columns:96px minmax(0,1fr);gap:12px;padding:12px 14px;align-items:center}
.exh .f{background:var(--bg);border-radius:10px;cursor:pointer}
.exh .f svg{display:block;width:100%;height:auto}
.exh h4{margin:0;font-family:var(--d);font-size:21px;line-height:1.1}
.exh h4 .tag{font-family:var(--b);font-size:12px;font-weight:700;background:var(--rub);color:#f1efea;border-radius:6px;padding:1px 6px;margin-right:6px;vertical-align:3px}
.exh p{margin:3px 0 0;font-size:14px;color:var(--mut)}
.exh a{color:var(--hot);font-weight:600;font-size:14px;text-decoration:none}
table{border-collapse:collapse;width:100%;font-size:15px}
th{font-size:12px;font-weight:600;color:var(--mut);text-align:center;padding:4px 4px;border-top:1px solid var(--line)}
td{text-align:center;padding:5px 4px;border-top:1px solid var(--line);font-variant-numeric:tabular-nums}
tr.done td{background:light-dark(#e9f6ef,#16271e)}
td.prev{color:var(--mut);font-size:13px}
td input{width:62px;text-align:center;border:1px solid var(--line);background:var(--bg);border-radius:8px;padding:8px 4px;font-size:16px}
td select{border:1px solid var(--line);background:var(--bg);border-radius:8px;padding:8px 2px;font-size:15px;max-width:100px}
.chk{width:44px;height:40px;border-radius:10px;border:2px solid var(--line);background:var(--bg);font-weight:800;font-size:18px;color:var(--mut)}
tr.done .chk{background:var(--ok);border-color:var(--ok);color:#fff}
.play{border:0;border-radius:10px;background:var(--hot);color:var(--hotink);font-weight:700;padding:8px 12px;min-height:40px;white-space:nowrap}
.addset{display:block;width:100%;border:0;border-top:1px solid var(--line);background:none;padding:10px;font-weight:600;color:var(--mut);min-height:44px}
.coach{background:var(--rub);color:#f1efea;border-radius:14px;padding:14px 16px;margin-top:10px;display:grid;gap:8px}
.coach .cue{font-family:var(--d);font-size:34px;font-weight:800;line-height:1;min-height:34px}
.coach .cue.on{color:var(--hot)}
.coach .cnt{font-family:var(--d);font-size:46px;font-variant-numeric:tabular-nums;line-height:1}
.coach ol{margin:0;padding-left:20px;font-size:14px;color:#c9ccd1}
.coach li.cur{color:var(--hot);font-weight:700}.coach li.ok{text-decoration:line-through;opacity:.6}
.restbar{position:fixed;left:0;right:0;bottom:0;z-index:45;background:var(--rub);color:#f1efea;padding:10px max(16px,env(safe-area-inset-left)) calc(12px + env(safe-area-inset-bottom,0px))}
.restbar[hidden]{display:none}
.restbar .mut{color:#c9ccd1}.restbar .in{max-width:860px;margin:0 auto;display:grid;gap:8px}
.restbar .t{display:flex;align-items:baseline;gap:12px;flex-wrap:wrap}
.restbar .n{font-family:var(--d);font-size:40px;font-weight:800;color:var(--hot);font-variant-numeric:tabular-nums;line-height:1}
.bar{height:6px;border-radius:3px;background:#3b3f45;overflow:hidden}.bar i{display:block;height:100%;background:var(--hot);width:0}
.dlg{position:fixed;inset:0;z-index:60;background:rgb(0 0 0/.55);display:grid;place-items:end center}
.dlg[hidden]{display:none}
.dlg .box{background:var(--card);width:min(560px,100%);border-radius:18px 18px 0 0;padding:20px 18px calc(20px + env(safe-area-inset-bottom,0px));max-height:90vh;overflow-y:auto;display:grid;gap:12px}
.dlg h3{font-size:28px}
.scale{display:grid;grid-template-columns:repeat(11,minmax(0,1fr));gap:4px}
.scale button{border:1px solid var(--line);background:var(--bg);border-radius:8px;min-height:44px;font-weight:700;padding:0}
.scale button[aria-pressed=true]{background:var(--hot);border-color:var(--hot);color:var(--hotink)}
.seg{display:flex;gap:6px;flex-wrap:wrap}
.seg button{border:1px solid var(--line);background:var(--bg);border-radius:10px;padding:10px 14px;font-weight:600;min-height:44px}
.seg button[aria-pressed=true]{background:var(--ink);color:var(--bg)}
textarea{width:100%;border:1px solid var(--line);background:var(--bg);border-radius:10px;padding:10px;font-size:16px;min-height:70px}
.alert{border:2px solid var(--warn);border-radius:12px;padding:12px 14px}
.alert b{color:var(--warn)}
.alert ul{margin:6px 0 0;padding-left:18px}
.hist{display:grid;gap:10px}
.hist details{background:var(--card);border:1px solid var(--line);border-radius:14px;padding:12px 16px}
.hist summary{cursor:pointer;list-style:none;display:grid;grid-template-columns:minmax(0,1fr) auto;gap:4px 12px}
.hist summary b{font-family:var(--d);font-size:22px}
.stats{display:grid;grid-template-columns:repeat(auto-fit,minmax(min(140px,45%),1fr));gap:10px}
.stat{background:var(--card);border:1px solid var(--line);border-radius:14px;padding:12px 14px}
.stat b{display:block;font-family:var(--d);font-size:38px;line-height:1}
.bars{display:grid;gap:6px}
.bars .r{display:grid;grid-template-columns:84px minmax(0,1fr) 76px;gap:8px;align-items:center;font-size:14px}
.bars .r i{display:block;height:16px;border-radius:4px;background:var(--hot)}
.bars .r i.pain{background:var(--warn)}
.lib{display:grid;grid-template-columns:repeat(auto-fill,minmax(min(170px,46%),1fr));gap:10px}
.lib .card{padding:0;overflow:hidden}
.lib .f{background:var(--bg);cursor:pointer}.lib svg{display:block;width:100%;height:auto}
.lib .c{padding:8px 12px 10px}
.lib b{font-family:var(--d);font-size:19px;line-height:1.1;display:block}
.lib .lock{opacity:.55}
.lockt{font-size:13px;color:var(--warn);font-weight:600}
.sw{display:flex;gap:12px;align-items:center;justify-content:space-between;padding:12px 0;border-top:1px solid var(--line)}
.sw input{width:26px;height:26px;accent-color:var(--hot)}
.ed{border:1px solid var(--line);border-radius:12px;padding:10px 12px;display:grid;gap:8px;background:var(--bg)}
.ed b{font-family:var(--d);font-size:19px}
.ed label{display:grid;gap:2px;font-size:12px;color:var(--mut)}
.ed input,.ed select{width:76px;border:1px solid var(--line);background:var(--card);border-radius:8px;padding:8px 6px;font-size:16px;color:var(--ink)}
.ed .tg{width:56px}
.ib{border:1px solid var(--line);background:var(--card);border-radius:8px;min-width:44px;min-height:40px;font-weight:700}
.dlg h4{font-family:var(--d);font-size:22px;margin:6px 0 0}
.lvl{display:grid;gap:8px}
.lvl button{text-align:left;border:1px solid var(--line);background:var(--bg);border-radius:12px;padding:10px 14px;min-height:44px}
.lvl button[aria-pressed=true]{border:2px solid var(--hot);background:var(--card)}
.lvl b{font-family:var(--d);font-size:20px;display:block}
.toast{position:fixed;left:50%;transform:translateX(-50%);top:max(14px,env(safe-area-inset-top));z-index:70;background:var(--ok);color:#fff;font-weight:700;border-radius:12px;padding:10px 16px;max-width:90vw}
.toast[hidden]{display:none}
.fig svg line{stroke-linecap:round;fill:none}.fig svg path{stroke-linecap:round;fill:none}
.floor{stroke:var(--line);stroke-width:2}.furn{stroke:var(--prop);stroke-width:4}.far{stroke:var(--far);stroke-width:5}
.lim{stroke:var(--fig);stroke-width:5.5}.head{fill:var(--fig)}.band{stroke:var(--hot);stroke-width:3}.db rect{fill:var(--hot)}.glow{fill:var(--hot);opacity:.6}.furn-c{fill:var(--prop)}
.musicbtn[aria-pressed=true]{background:var(--hot);color:var(--hotink);border-color:var(--hot)}
@media(max-width:600px){.hero .wrap{grid-template-columns:minmax(0,1fr) 120px}.exh{grid-template-columns:72px minmax(0,1fr)}td input{width:52px}.who{display:none}}
@media(prefers-reduced-motion:reduce){*{scroll-behavior:auto}}
</style>
</head>
<body>
<header class="top"><div class="wrap"><div class="logo">Rit<i>mo</i></div><span class="pill" id="statoPill">In ripresa</span><div class="who" id="who">Diario allenamento</div></div></header>
<main id="main"><p class="wrap sec mut">Carico la tua scheda…</p></main>

<section id="wo" hidden aria-label="Allenamento in corso"></section>
<div class="restbar" id="rest" hidden><div class="in">
  <div class="t"><span class="mut small" id="restLbl">Recupero</span><span class="n" id="restN">0:00</span><span class="small" id="restNext"></span></div>
  <div class="bar"><i id="restBar"></i></div>
  <div class="row"><button class="hbtn" id="rM">−15 s</button><button class="hbtn" id="rP">+15 s</button><button class="hbtn go" id="rS">Salta</button></div>
</div></div>
<div class="dlg" id="dlg" hidden><div class="box" id="dlgBox" role="dialog" aria-modal="true"></div></div>
<div class="toast" id="toast" hidden></div>
<nav class="tabs" id="tabs" aria-label="Sezioni">
  <button data-v="oggi">Oggi</button><button data-v="schede">Schede</button><button data-v="storico">Storico</button><button data-v="progressi">Progressi</button><button data-v="profilo">Profilo</button>
</nav>

<script>
{
const EX=[{"id": "marcia", "n": "Marcia sul posto", "t": "time", "sec": 120, "q": "marcia sul posto camminata in casa", "note": "Passo tranquillo, braccia che oscillano, appoggia tutto il piede."}, {"id": "marcialenta", "n": "Marcia lenta", "t": "time", "sec": 180, "q": "marcia sul posto camminata in casa", "note": "Piccoli passi. Se cammini meglio fuori, fallo in corridoio."}, {"id": "respiro", "n": "Respirazione diaframmatica", "t": "time", "sec": 120, "q": "respirazione diaframmatica supino", "note": "Supino, ginocchia piegate, mano sulla pancia. Inspira dal naso in 4, espira in 6."}, {"id": "gattomucca", "n": "Gatto-mucca", "t": "time", "sec": 60, "f": "catcow", "q": "esercizio gatto cammello schiena", "note": "In quadrupedia, piccolo: solo dove non fa male."}, {"id": "ginocchia", "n": "Ginocchia al petto", "t": "time", "sec": 60, "q": "ginocchia al petto stretching lombare", "note": "Supino, un ginocchio per volta verso il petto con le mani. Morbido, senza tirare."}, {"id": "pontep", "n": "Ponte gluteo piccolo", "t": "time", "sec": 60, "f": "ponte", "q": "ponte gluteo esecuzione corretta", "note": "Sali poco, chiudi i glutei, scendi lento. Non inarcare."}, {"id": "pushinc", "n": "Piegamenti inclinati alla panca", "t": "reps", "load": "bw", "f": "pushInc", "q": "piegamenti inclinati corpo libero", "note": "Mani sul bordo della panca. Corpo dritto, addome stretto."}, {"id": "sitstand", "n": "Alzarsi dalla panca", "t": "reps", "load": "bw", "f": "squat", "q": "sit to stand esercizio sedia", "note": "Piedi larghi come le anche, petto alto, siediti piano in 3 secondi. Senza pesi."}, {"id": "remel", "n": "Rematore con elastico", "t": "reps", "load": "band", "f": "remEl", "q": "rematore con elastico in piedi ancoraggio porta", "note": "Elastico alla porta. Tira i gomiti indietro, busto fermo e dritto."}, {"id": "ponte", "n": "Ponte gluteo", "t": "reps", "load": "bw", "f": "ponte", "q": "ponte gluteo esecuzione corretta", "note": "Sali fin dove la schiena è tranquilla, pausa 2 secondi in alto."}, {"id": "pontepausa", "n": "Ponte gluteo con pausa", "t": "reps", "load": "bw", "f": "ponte", "q": "ponte gluteo con pausa", "note": "Pausa 3 secondi in alto, chiudi con i glutei, non inarcare."}, {"id": "pontemarcia", "n": "Ponte gluteo con marcia", "t": "reps", "load": "bw", "side": 1, "f": "ponte", "q": "ponte gluteo con marcia", "note": "In ponte basso stacca un piede di pochi centimetri, poi l'altro. Se il bacino ondeggia, fai il ponte normale."}, {"id": "laterali", "n": "Alzate laterali da seduto", "t": "reps", "load": "kg", "f": "laterali", "q": "alzate laterali manubri seduto", "note": "Schiena appoggiata, manubrietti da 1 kg, fino all'altezza delle spalle."}, {"id": "aperture", "n": "Aperture con elastico", "t": "reps", "load": "band", "f": "aperture", "q": "band pull apart elastico", "note": "In piedi, ginocchia morbide, costole basse."}, {"id": "deadbug", "n": "Dead bug facile", "t": "reps", "load": "bw", "side": 1, "f": "deadbug", "q": "dead bug principianti", "note": "Lombare appoggiata a terra. Muovi solo le braccia o un tallone che scivola. Espira mentre allunghi."}, {"id": "bracing", "n": "Tenuta addominale da supino", "t": "hold", "hold": 8, "f": "deadbug", "q": "addominal bracing supino McGill", "note": "Stringi l'addome come per ricevere un colpetto, respira normalmente. La schiena non si muove."}, {"id": "birddog", "n": "Bird-dog", "t": "hold", "hold": 5, "side": 1, "f": "birddog", "q": "bird dog esercizio McGill", "note": "Inizia allungando solo la gamba. Bacino fermo, nessuna rotazione."}, {"id": "flessori", "n": "Allungamento flessori dell'anca", "t": "hold", "hold": 30, "side": 1, "f": "flessori", "q": "stretching flessori anca in ginocchio", "note": "In ginocchio su un cuscino, gluteo contratto, bacino avanti piano. Se tira nella schiena, saltalo."}, {"id": "kegellente", "n": "Kegel lente", "t": "kegel", "on": 5, "off": 5, "f": "kegel", "q": "esercizi di Kegel uomo", "note": "Espira e stringi salendo, tieni 5 secondi respirando, rilascia del tutto 5 secondi."}, {"id": "kegelrapide", "n": "Kegel rapide", "t": "kegel", "on": 1, "off": 2, "f": "kegel", "q": "esercizi di Kegel contrazioni rapide uomo", "note": "Stretta forte e breve, poi rilascio completo."}, {"id": "rilassamento", "n": "Rilassamento del perineo", "t": "time", "sec": 50, "q": "respirazione diaframmatica pavimento pelvico uomo", "note": "Cinque respiri lunghi: lascia ammorbidire il perineo. Non saltarlo."}, {"id": "camminata", "n": "Camminata", "t": "time", "sec": 1500, "q": "camminata postura corretta", "note": "Passo naturale, scarpe con il plantare. Devi riuscire a parlare a frasi corte."}, {"id": "squatbil", "n": "Squat con bilanciere", "t": "reps", "load": "kg", "f": "goblet", "lock": "carico sulla schiena", "q": "squat bilanciere"}, {"id": "stacco", "n": "Stacco da terra", "t": "reps", "load": "kg", "f": "hinge", "lock": "peso da terra e piegamento in avanti", "q": "stacco da terra"}, {"id": "trazioni", "n": "Trazioni alla sbarra", "t": "reps", "load": "bw", "f": "trazioni", "lock": "trazioni", "q": "trazioni alla sbarra"}, {"id": "latmachine", "n": "Lat machine", "t": "reps", "load": "kg", "f": "latmach", "lock": "tirata pesante dall'alto", "q": "lat machine"}, {"id": "rematoremb", "n": "Rematore con manubrio pesante", "t": "reps", "load": "kg", "f": "rematore", "lock": "carico con busto piegato", "q": "rematore manubrio"}, {"id": "affondi", "n": "Affondi con manubri", "t": "reps", "load": "kg", "side": 1, "f": "affondo", "lock": "carico", "q": "affondi manubri"}, {"id": "openbook", "n": "Rotazioni del busto (open book)", "t": "reps", "load": "bw", "side": 1, "f": "openbook", "lock": "torsione", "q": "open book stretching"}];
const VOX={"tre": [0.0, 0.307], "due": [0.607, 0.444], "uno": [1.351, 0.482], "via": [2.133, 0.442], "stop": [2.875, 0.337], "dieci": [3.512, 1.036], "lato": [4.847, 0.783], "tieni": [5.931, 0.489], "giu": [6.72, 1.371], "stringi": [8.391, 0.674], "rilascia": [9.364, 0.738], "pronto": [10.402, 0.72], "fatta": [11.422, 0.869], "fine": [12.591, 2.442], "riscfine": [15.333, 3.005], "meta": [18.638, 0.754], "recfine": [19.691, 1.036], "fermo": [21.028, 0.986], "rec15": [22.314, 2.472], "rec30": [25.086, 1.947], "rec45": [27.333, 2.284], "rec60": [29.917, 2.158], "rec90": [32.375, 2.024], "rec120": [34.699, 2.076], "via:marcia": [37.076, 2.55], "pros:marcia": [39.925, 2.019], "via:marcialenta": [42.244, 2.272], "pros:marcialenta": [44.816, 1.776], "via:respiro": [46.893, 3.067], "pros:respiro": [50.26, 2.465], "via:gattomucca": [53.025, 2.258], "pros:gattomucca": [55.582, 1.712], "via:ginocchia": [57.594, 2.404], "pros:ginocchia": [60.298, 1.814], "via:pontep": [62.412, 2.646], "pros:pontep": [65.358, 2.17], "via:pushinc": [67.829, 3.098], "pros:pushinc": [71.226, 2.577], "via:sitstand": [74.103, 2.688], "pros:sitstand": [77.091, 2.169], "via:remel": [79.56, 2.77], "pros:remel": [82.63, 2.264], "via:ponte": [85.193, 2.246], "pros:ponte": [87.739, 1.803], "via:pontepausa": [89.843, 2.739], "pros:pontepausa": [92.882, 2.219], "via:pontemarcia": [95.401, 2.767], "pros:pontemarcia": [98.468, 2.219], "via:laterali": [100.987, 3.025], "pros:laterali": [104.312, 2.414], "via:aperture": [107.026, 2.784], "pros:aperture": [110.11, 2.273], "via:deadbug": [112.683, 2.475], "pros:deadbug": [115.459, 1.989], "via:bracing": [117.748, 2.929], "pros:bracing": [120.977, 2.439], "via:birddog": [123.716, 1.989], "pros:birddog": [126.005, 1.497], "via:flessori": [127.801, 3.13], "pros:flessori": [131.232, 2.672], "via:kegellente": [134.204, 2.233], "pros:kegellente": [136.737, 1.783], "via:kegelrapide": [138.819, 2.275], "pros:kegelrapide": [141.394, 1.842], "via:rilassamento": [143.536, 2.831], "pros:rilassamento": [146.667, 2.273], "via:camminata": [149.239, 2.127], "pros:camminata": [151.666, 1.678]};
const VOX_B64="<B64>";
const XB=Object.fromEntries(EX.map(e=>[e.id,e]));
// ---------- figure animate (pose A/B) ----------
const F={
 catcow:{A:{h:[146,98],s:[130,84],m:[100,66],p:[70,84],e:[130,104],w:[130,124],k:[70,124],f:[40,124]},B:{h:[148,76],s:[130,84],m:[100,92],p:[70,84],e:[130,104],w:[130,124],k:[70,124],f:[40,124]}},
 hinge:{A:{h:[100,20],s:[100,32],p:[100,72],e:[94,52],w:[94,76],k:[102,100],f:[100,128],L:[[93,82,93,10]]},B:{h:[126,38],s:[116,46],p:[86,74],e:[106,62],w:[90,76],k:[106,102],f:[100,128],L:[[76,80,130,30]]}},
 ponte:{A:{h:[30,116],s:[44,120],p:[90,122],e:[66,124],w:[86,126],k:[116,96],f:[130,126]},B:{h:[30,116],s:[44,120],p:[92,98],e:[66,124],w:[86,126],k:[120,90],f:[130,126]}},
 laterali:{props:[[68,96,132,96],[72,96,72,128],[128,96,128,128]],A:{h:[100,40],s:[100,52],p:[100,92],e:[90,72],w:[88,92],e2:[110,72],w2:[112,92],k:[88,100],f:[86,128],k2:[112,100],f2:[114,128],db:1,db2:1},B:{h:[100,40],s:[100,52],p:[100,92],e:[80,54],w:[60,56],e2:[120,54],w2:[140,56],k:[88,100],f:[86,128],k2:[112,100],f2:[114,128],db:1,db2:1}},
 trazioni:{floor:false,props:[[56,18,144,18]],A:{h:[100,42],s:[100,54],p:[100,92],e:[84,36],w:[86,18],e2:[116,36],w2:[114,18],k:[98,114],f:[97,134]},B:{h:[100,16],s:[100,30],p:[100,68],e:[76,34],w:[86,18],e2:[124,34],w2:[114,18],k:[98,90],f:[97,110]}},
 goblet:{props:[[58,98,86,98],[60,98,60,128],[84,98,84,128],[58,98,58,62]],A:{h:[108,20],s:[106,32],p:[104,72],e:[114,58],w:[116,44],k:[106,100],f:[104,128],db:1},B:{h:[104,46],s:[100,58],p:[84,94],e:[108,82],w:[112,68],k:[112,96],f:[106,128],db:1}},
 rematore:{props:[[88,96,162,96],[92,96,92,128],[158,96,158,128]],A:{h:[160,64],s:[146,70],p:[104,70],e:[146,88],w:[146,108],e2:[150,84],w2:[150,96],k:[96,100],f:[90,128],k2:[106,96],f2:[92,94],db:1},B:{h:[160,64],s:[146,70],p:[104,70],e:[128,58],w:[138,78],e2:[150,84],w2:[150,96],k:[96,100],f:[90,128],k2:[106,96],f2:[92,94],db:1}},
 affondo:{A:{h:[110,20],s:[110,32],p:[110,72],e:[114,52],w:[116,74],k:[110,100],f:[110,128],k2:[108,100],f2:[106,128],db:1},B:{h:[100,42],s:[100,54],p:[100,94],e:[104,74],w:[106,96],k:[124,96],f:[124,128],k2:[84,124],f2:[60,126],db:1}},
 aperture:{A:{h:[100,20],s:[100,32],p:[100,72],e:[86,40],w:[94,42],e2:[114,40],w2:[106,42],k:[94,100],f:[92,128],k2:[106,100],f2:[108,128],L:[[94,42,106,42]]},B:{h:[100,20],s:[100,32],p:[100,72],e:[78,36],w:[58,36],e2:[122,36],w2:[142,36],k:[94,100],f:[92,128],k2:[106,100],f2:[108,128],L:[[58,36,142,36]]}},
 remEl:{props:[[14,8,14,128]],A:{h:[110,20],s:[110,32],p:[110,72],e:[96,46],w:[80,50],k:[106,100],f:[104,128],k2:[112,100],f2:[114,128],L:[[80,50,16,56]]},B:{h:[110,20],s:[110,32],p:[110,72],e:[124,50],w:[104,50],k:[106,100],f:[104,128],k2:[112,100],f2:[114,128],L:[[104,50,16,56]]}},
 birddog:{A:{h:[144,80],s:[130,84],p:[70,84],e:[130,104],w:[130,124],e2:[132,104],w2:[132,124],k:[70,124],f:[40,124],k2:[72,124],f2:[42,124]},B:{h:[144,80],s:[130,84],p:[70,84],e:[130,104],w:[130,124],e2:[152,82],w2:[174,80],k:[44,84],f:[18,82],k2:[72,124],f2:[42,124]}},
 deadbug:{A:{h:[30,116],s:[44,120],p:[90,122],e:[46,104],w:[48,86],e2:[48,104],w2:[50,86],k:[96,98],f:[118,98],k2:[98,98],f2:[120,98]},B:{h:[30,116],s:[44,120],p:[90,122],e:[30,108],w:[14,112],e2:[48,104],w2:[50,86],k:[96,98],f:[118,98],k2:[116,114],f2:[142,120]}},
 kegel:{A:{h:[30,116],s:[44,120],m:[67,112],p:[90,122],e:[66,124],w:[86,126],k:[116,96],f:[130,126],g:3},B:{h:[30,116],s:[44,120],m:[67,121],p:[90,122],e:[66,124],w:[86,126],k:[116,96],f:[130,126],g:9}},
 flessori:{A:{h:[94,44],s:[94,56],p:[94,96],e:[104,76],w:[98,92],k:[124,98],f:[124,128],k2:[84,126],f2:[58,126]},B:{h:[102,48],s:[102,60],p:[102,100],e:[112,80],w:[106,96],k:[124,98],f:[124,128],k2:[84,126],f2:[58,126]}},
 openbook:{floor:false,A:{h:[30,90],s:[46,92],p:[96,92],e:[47,110],w:[48,126],e2:[49,110],w2:[50,126],k:[118,112],f:[98,124]},B:{h:[30,88],s:[46,92],p:[96,92],e:[47,74],w:[48,56],e2:[49,110],w2:[50,126],k:[118,112],f:[98,124]}},
 squat:{props:[[58,98,86,98],[60,98,60,128],[84,98,84,128],[58,98,58,62]],A:{h:[108,20],s:[106,32],p:[104,72],e:[116,48],w:[130,48],k:[106,100],f:[104,128]},B:{h:[104,46],s:[100,58],p:[84,94],e:[116,66],w:[132,66],k:[112,96],f:[106,128]}},
 pushInc:{props:[[140,86,192,86],[144,86,144,128],[188,86,188,128]],A:{h:[146,42],s:[136,52],p:[102,84],e:[142,70],w:[148,86],k:[79,106],f:[56,128]},B:{h:[140,66],s:[128,74],p:[98,97],e:[116,84],w:[148,86],k:[77,112],f:[56,128]}},
 latmach:{props:[[70,98,108,98],[88,98,88,128]],A:{h:[88,42],s:[88,54],p:[90,94],e:[94,32],w:[98,12],e2:[96,32],w2:[100,12],k:[120,94],f:[122,128],L:[[76,12,124,12]]},B:{h:[88,42],s:[88,54],p:[90,94],e:[82,76],w:[96,58],e2:[84,76],w2:[98,58],k:[120,94],f:[122,128],L:[[76,58,124,58]]}},
 walk:{A:{h:[100,20],s:[100,32],p:[100,72],e:[112,52],w:[118,70],e2:[88,52],w2:[84,70],k:[112,100],f:[118,128],k2:[90,100],f2:[82,128]},B:{h:[100,20],s:[100,32],p:[100,72],e:[88,52],w:[84,70],e2:[112,52],w2:[118,70],k:[90,100],f:[82,128],k2:[112,100],f2:[118,128]}}
};
const lerp=(a,b,t)=>Array.isArray(a)?a.map((v,i)=>lerp(v,b[i],t)):a+(b-a)*t;
const mix=(A,B,t)=>{const o={};for(const k in A)o[k]=B[k]===undefined?A[k]:lerp(A[k],B[k],t);return o};
const n1=v=>(+v).toFixed(1);
const L=(a,b,c)=>`<line class="${c}" x1="${n1(a[0])}" y1="${n1(a[1])}" x2="${n1(b[0])}" y2="${n1(b[1])}"/>`;
const dbl=w=>`<g class="db"><rect x="${n1(w[0]-6)}" y="${n1(w[1]-1.5)}" width="12" height="3" rx="1"/><rect x="${n1(w[0]-8)}" y="${n1(w[1]-4)}" width="3.5" height="8" rx="1"/><rect x="${n1(w[0]+4.5)}" y="${n1(w[1]-4)}" width="3.5" height="8" rx="1"/></g>`;
function pose(fg,P){let s="";
 if(fg.floor!==false)s+=`<line class="floor" x1="6" y1="129" x2="194" y2="129"/>`;
 (fg.props||[]).forEach(l=>s+=l.length===3?`<circle class="furn-c" cx="${l[0]}" cy="${l[1]}" r="${l[2]}"/>`:L([l[0],l[1]],[l[2],l[3]],"furn"));
 if(P.e2)s+=L(P.s,P.e2,"far")+L(P.e2,P.w2,"far");
 if(P.k2)s+=L(P.p,P.k2,"far")+L(P.k2,P.f2,"far");
 if(P.g)s+=`<circle class="glow" cx="${n1(P.p[0])}" cy="${n1(P.p[1]-2)}" r="${n1(P.g)}"/>`;
 if(P.m){const c=[2*P.m[0]-(P.s[0]+P.p[0])/2,2*P.m[1]-(P.s[1]+P.p[1])/2];s+=`<path class="lim" d="M${n1(P.s[0])} ${n1(P.s[1])} Q${n1(c[0])} ${n1(c[1])} ${n1(P.p[0])} ${n1(P.p[1])}"/>`;}
 else s+=L(P.s,P.p,"lim");
 s+=L(P.p,P.k,"lim")+L(P.k,P.f,"lim")+L(P.s,P.e,"lim")+L(P.e,P.w,"lim");
 s+=`<circle class="head" cx="${n1(P.h[0])}" cy="${n1(P.h[1])}" r="9"/>`;
 (P.L||[]).forEach(l=>s+=L([l[0],l[1]],[l[2],l[3]],"band"));
 if(P.db)s+=dbl(P.w);if(P.db2&&P.w2)s+=dbl(P.w2);return s}
const figOf=id=>F[(XB[id]||{}).f]||F.walk;
const reduce=matchMedia("(prefers-reduced-motion: reduce)").matches;
const figSvg=id=>`<svg viewBox="0 0 200 140" data-fig="${id}" aria-hidden="true">${pose(figOf(id),figOf(id).A)}</svg>`;
const paused=new WeakSet();
function anim(now){const c=(now%3200)/1000;let t=c<1.1?c/1.1:c<1.6?1:c<2.7?1-(c-1.6)/1.1:0;const ez=t<.5?2*t*t:1-((-2*t+2)**2)/2;
 document.querySelectorAll("svg[data-fig]").forEach(s=>{if(paused.has(s))return;const fg=figOf(s.dataset.fig);s.innerHTML=pose(fg,mix(fg.A,fg.B,ez))});requestAnimationFrame(anim)}
if(!reduce)requestAnimationFrame(anim);
document.addEventListener("click",e=>{const s=e.target.closest(".f")?.querySelector("svg[data-fig]");if(s){paused.has(s)?paused.delete(s):paused.add(s)}});

// ---------- schede (rotazione A-B) ----------
const WARM={t:"Riscaldamento",time:"4 min",guided:[["marcia",120],["gattomucca",60],["pontep",60]]};
const PELV={t:"Pavimento pelvico",time:"3 min",note:"Supino, ginocchia piegate. Espira mentre contrai.",items:[{x:"kegellente",sets:1,reps:8},{x:"kegelrapide",sets:1,reps:10},{x:"rilassamento",sets:1}]};
const COOL={t:"Defaticamento",time:"2 min",items:[{x:"ginocchia",sets:1},{x:"flessori",sets:1,reps:1}]};
const R={
 A:{id:"A",n:"Ripresa A",sub:"Spinta e gambe, senza carichi",min:28,blocks:[WARM,
   {t:"Forza leggera",time:"15 min",note:"2 serie, lascia 3-4 ripetizioni di margine. A1 e A2 alternati, poi recupero.",items:[
    {x:"pushinc",tag:"A1",sets:2,reps:10,rest:60},{x:"sitstand",tag:"A2",sets:2,reps:10,rest:60},
    {x:"remel",tag:"B1",sets:2,reps:12,rest:60,band:"leggero"},{x:"ponte",tag:"B2",sets:2,reps:10,rest:60},
    {x:"laterali",tag:"C1",sets:2,reps:12,rest:45,kg:1},{x:"aperture",tag:"C2",sets:2,reps:12,rest:45,band:"leggero"}]},
   {t:"Core",time:"3 min",items:[{x:"deadbug",sets:2,reps:5,rest:30},{x:"bracing",sets:2,reps:5,rest:30}]},PELV,COOL]},
 B:{id:"B",n:"Ripresa B",sub:"Tirata e glutei, senza carichi",min:28,blocks:[WARM,
   {t:"Forza leggera",time:"15 min",note:"2 serie, nessun peso. Le trazioni restano sospese.",items:[
    {x:"remel",tag:"A1",sets:2,reps:12,rest:60,band:"medio"},{x:"sitstand",tag:"A2",sets:2,reps:10,rest:60},
    {x:"pushinc",tag:"B1",sets:2,reps:10,rest:60},{x:"pontepausa",tag:"B2",sets:2,reps:10,rest:60},
    {x:"pontemarcia",tag:"C",sets:2,reps:6,rest:45}]},
   {t:"Core",time:"3 min",items:[{x:"deadbug",sets:2,reps:5,rest:30},{x:"birddog",sets:2,reps:4,rest:30}]},PELV,COOL]},
 D:{id:"D",n:"Ripresa dolce",sub:"Per i giorni in cui la schiena è delicata",min:20,blocks:[
   {t:"Mobilità guidata",time:"11 min",guided:[["marcialenta",180],["respiro",120],["gattomucca",60],["ginocchia",60],["pontep",60],["respiro",30],["pontep",60],["gattomucca",60]]},PELV,
   {t:"Camminata",time:"10-15 min",items:[{x:"camminata",sets:1,sec:720}]}]},
 C:{id:"C",n:"Camminata",sub:"2 a settimana, 20-30 minuti",min:25,blocks:[{t:"Camminata",time:"25 min",items:[{x:"camminata",sets:1,sec:1500}]},PELV]}
};
const BANDS=["leggero","medio","forte"];
const LV={facile:{n:"Più leggera",d:"Circa un quinto di ripetizioni in meno e 15 secondi di recupero in più, in forza e core."},uguale:{n:"Uguale",d:"La scheda come l'hai impostata."},spinta:{n:"Un po' di più",d:"2 ripetizioni in più (o 2 secondi in più di tenuta) in forza e core. Stessi esercizi, niente carichi."},dolce:{n:"Settimana dolce",d:"Al posto di A e B fai la Ripresa dolce, più le camminate."}};
const EDIT={"Forza leggera":"forza","Core":"core"};
const clone=o=>JSON.parse(JSON.stringify(o));
const wkKey=(d=new Date())=>dkey(weekStart(d));
function curLevel(){const w=S.settings.week;return w&&w.key===wkKey()?w.level:"uguale"}
function baseItems(rid){const cu=(S.settings.custom||{})[rid];const o={};R[rid].blocks.forEach(b=>{const k=EDIT[b.t];if(k)o[k]=clone(cu&&cu[k]?cu[k]:b.items)});return o}
function RR(rid){const r=clone(R[rid]);if(rid!=="A"&&rid!=="B")return r;const bi=baseItems(rid),lv=curLevel();
 r.blocks.forEach(b=>{const k=EDIT[b.t];if(!k)return;b.items=bi[k];b.items.forEach(it=>{const ex=XB[it.x];if(ex.t==="time")return;
  if(lv==="facile"){it.reps=Math.max(3,Math.round((it.reps||(ex.t==="hold"?5:10))*.8));it.rest=(it.rest||0)+15}
  if(lv==="spinta"){if(ex.t==="hold")it.holdPlus=2;else it.reps=(it.reps||10)+2}})});return r}
function lastWeekStats(){const a=weekStart(new Date(Date.now()-7*864e5)).getTime(),b=a+7*864e5;const ss=S.sessions.filter(s=>s.start>=a&&s.start<b&&s.routine!=="C");
 const p=ss.map(s=>s.painAfter).filter(v=>v!=null);return{n:ss.length,max:p.length?Math.max(...p):null,avg:p.length?Math.round(p.reduce((x,y)=>x+y,0)/p.length*10)/10:null,hard:ss.some(s=>s.feel==="Dura")}}
function propose(pain,en,l){if(pain>=4)return["dolce","Con la schiena a "+pain+" la forza aspetta: settimana dolce."];
 if(pain>=3||en==="Stanco")return["facile",pain>=3?"Schiena a "+pain+": meglio alleggerire.":"Sei stanco: meglio alleggerire."];
 if(l.max!=null&&l.max>=4)return["facile","La settimana scorsa la schiena è arrivata a "+l.max+" dopo una seduta."];
 if(en==="Carico"&&pain<=1&&l.n>=2&&!l.hard&&(l.max==null||l.max<=2))return["spinta","Settimana scorsa "+l.n+" sedute senza dolore e mai dure: puoi salire un po'."];
 return["uguale",l.n?"Settimana scorsa "+l.n+" sedute"+(l.avg!=null?", schiena in media "+l.avg:"")+": tieni la stessa scheda.":"Tieni la stessa scheda."]}

// ---------- dati ----------
let S={sessions:[],settings:{ripresa:true,voce:true,bip:true,nome:""}};
let db=null,uid=null;
const LS={get(k){try{return JSON.parse(localStorage.getItem(k))}catch(e){return null}},set(k,v){try{localStorage.setItem(k,JSON.stringify(v))}catch(e){}}};
const cache=LS.get("ritmo-cache");if(cache){S.sessions=cache.sessions||[];Object.assign(S.settings,cache.settings||{})}
const saveCache=()=>LS.set("ritmo-cache",S);
const col=()=>db&&uid?db.collection("data/users/"+uid):null;
async function dbSet(id,data){const c=col();if(!c)return;try{await c.doc(id).set(data)}catch(e){}}
async function dbDel(id){const c=col();if(!c)return;try{await c.doc(id).delete()}catch(e){}}
(async()=>{try{if(!window.claude)return;db=await claude.use("db");const u=await claude.use("user");if(!db||!u){db=null;return}uid=await u.id();
 const snap=await col().get();const ses=[];let draft=null;
 snap.docs.forEach(d=>{const v=d.data();if(v.kind==="session")ses.push(JSON.parse(JSON.stringify(v)));else if(d.id==="settings")Object.assign(S.settings,v);else if(d.id==="draft")draft=v});
 // unisce con quelle salvate solo qui (offline)
 const ids=new Set(ses.map(s=>s.id));S.sessions.filter(s=>!ids.has(s.id)).forEach(s=>{ses.push(s);dbSet(s.id,s)});
 S.sessions=ses.sort((a,b)=>a.start-b.start);saveCache();
 if(draft&&draft.w&&!W){const loc=LS.get("ritmo-draft");W=loc&&loc.saved>=draft.saved?loc:JSON.parse(draft.w)}
 if(!W)render();else{openWO()}
}catch(e){db=null}})();

// ---------- utilità ----------
const $=s=>document.querySelector(s);
const esc=s=>String(s??"").replace(/[&<>"']/g,c=>({"&":"&amp;","<":"&lt;",">":"&gt;",'"':"&quot;","'":"&#39;"}[c]));
const yt=q=>"https://www.youtube.com/results?search_query="+encodeURIComponent(q);
const dkey=d=>{d=new Date(d);return d.getFullYear()+"-"+String(d.getMonth()+1).padStart(2,"0")+"-"+String(d.getDate()).padStart(2,"0")};
const GG=["dom","lun","mar","mer","gio","ven","sab"],MM=["gen","feb","mar","apr","mag","giu","lug","ago","set","ott","nov","dic"];
const dlabel=t=>{const d=new Date(t);return GG[d.getDay()]+" "+d.getDate()+" "+MM[d.getMonth()]};
const mmss=s=>{s=Math.max(0,Math.round(s));return Math.floor(s/60)+":"+String(s%60).padStart(2,"0")};
const fmtSec=s=>s>=60?(s%60?mmss(s):s/60+" min"):s+" s";
function toast(t){const e=$("#toast");e.textContent=t;e.hidden=false;clearTimeout(toast.t);toast.t=setTimeout(()=>e.hidden=true,3200)}
const lastAB=()=>{for(let i=S.sessions.length-1;i>=0;i--){const r=S.sessions[i].routine;if(r==="A"||r==="B")return S.sessions[i]}return null};
const nextAB=()=>{const l=lastAB();return l&&l.routine==="A"?"B":"A"};
function weekStart(d=new Date()){d=new Date(d);d.setHours(0,0,0,0);d.setDate(d.getDate()-((d.getDay()+6)%7));return d}
function prevOf(x){for(let i=S.sessions.length-1;i>=0;i--){const e=(S.sessions[i].items||[]).find(it=>it.x===x&&it.sets.some(s=>s.done));if(e)return e.sets.filter(s=>s.done)}return null}
function setTxt(ex,s){if(!s)return"–";if(ex.t==="reps")return s.reps+(ex.side?"/lato":"")+(ex.load==="kg"?" × "+(s.kg||0)+" kg":ex.load==="band"?" · "+(s.band||""):"");if(ex.t==="hold")return s.reps+(ex.side?"/lato":"")+" × "+s.hold+" s";if(ex.t==="kegel")return s.reps+" ×";return fmtSec(s.sec)}

// ---------- audio: voce registrata, bip, musica, schermo acceso ----------
let ac=null,voxBuf=null,music=null;
function initAudio(){try{ac=ac||new (window.AudioContext||window.webkitAudioContext)();if(ac.state==="suspended")ac.resume();
 if(!voxBuf&&!initAudio.p){const bin=atob(VOX_B64),u=new Uint8Array(bin.length);for(let i=0;i<bin.length;i++)u[i]=bin.charCodeAt(i);
  initAudio.p=ac.decodeAudioData(u.buffer).then(b=>voxBuf=b).catch(()=>{})}}catch(e){ac=null}}
function beep(f,d=.15){if(!S.settings.bip||!ac)return;try{const o=ac.createOscillator(),g=ac.createGain(),t=ac.currentTime;o.frequency.value=f;g.gain.setValueAtTime(.0001,t);g.gain.exponentialRampToValueAtTime(.35,t+.02);g.gain.exponentialRampToValueAtTime(.0001,t+d);o.connect(g).connect(ac.destination);o.start(t);o.stop(t+d+.05)}catch(e){}}
let voxSrc=null;
function say(k,fallback){if(!S.settings.voce)return;const v=VOX[k];
 if(v&&voxBuf&&ac){try{voxSrc?.stop()}catch(e){}const s=ac.createBufferSource(),g=ac.createGain();g.gain.value=1.4;s.buffer=voxBuf;s.connect(g).connect(ac.destination);s.start(0,v[0],v[1]+.05);voxSrc=s;return}
 try{const u=new SpeechSynthesisUtterance(fallback||k);u.lang="it-IT";speechSynthesis.cancel();speechSynthesis.speak(u)}catch(e){}}
const NUM={3:"tre",2:"due",1:"uno"};
function count(n){beep(660,.1);say(NUM[n])}
function sayRest(s){const k=[15,30,45,60,90,120].includes(s)?"rec"+s:null;k?say(k):say("x","recupero, "+s+" secondi")}
function startMusic(){initAudio();if(!ac||music)return;const bpm=122,beat=60/bpm;let t=ac.currentTime+.1,n=0;const g=ac.createGain();g.gain.value=.35;g.connect(ac.destination);
 const notes=[55,55,65.4,49];
 const kick=t=>{const o=ac.createOscillator(),e=ac.createGain();o.frequency.setValueAtTime(140,t);o.frequency.exponentialRampToValueAtTime(40,t+.12);e.gain.setValueAtTime(.9,t);e.gain.exponentialRampToValueAtTime(.001,t+.18);o.connect(e).connect(g);o.start(t);o.stop(t+.2)};
 const hat=t=>{const b=ac.createBuffer(1,2205,44100),d=b.getChannelData(0);for(let i=0;i<d.length;i++)d[i]=(Math.random()*2-1)*(1-i/d.length);const s=ac.createBufferSource(),f=ac.createBiquadFilter(),e=ac.createGain();f.type="highpass";f.frequency.value=7000;e.gain.value=.25;s.buffer=b;s.connect(f).connect(e).connect(g);s.start(t)};
 const bass=(t,fr)=>{const o=ac.createOscillator(),e=ac.createGain();o.type="sawtooth";o.frequency.value=fr;e.gain.setValueAtTime(.0001,t);e.gain.exponentialRampToValueAtTime(.18,t+.02);e.gain.exponentialRampToValueAtTime(.0001,t+beat*.45);const f=ac.createBiquadFilter();f.type="lowpass";f.frequency.value=500;o.connect(f).connect(e).connect(g);o.start(t);o.stop(t+beat*.5)};
 const sched=()=>{while(t<ac.currentTime+.6){kick(t);hat(t+beat/2);bass(t+beat/2,notes[Math.floor(n/4)%4]);t+=beat;n++}};
 music={g,id:setInterval(sched,150)};sched();keepAlive()}
function stopMusic(){if(!music)return;clearInterval(music.id);music.g.disconnect();music=null;keepAlive()}
let kaEl=null,lock=null;
function kaSrc(){const sr=8000,n=sr*2,b=new ArrayBuffer(44+n*2),v=new DataView(b);const w=(o,s)=>[...s].forEach((c,i)=>v.setUint8(o+i,c.charCodeAt(0)));w(0,"RIFF");v.setUint32(4,36+n*2,true);w(8,"WAVEfmt ");v.setUint32(16,16,true);v.setUint16(20,1,true);v.setUint16(22,1,true);v.setUint32(24,sr,true);v.setUint32(28,sr*2,true);v.setUint16(32,2,true);v.setUint16(34,16,true);w(36,"data");v.setUint32(40,n*2,true);for(let i=0;i<n;i++)v.setInt16(44+i*2,Math.round((Math.random()*2-1)*50),true);return URL.createObjectURL(new Blob([b],{type:"audio/wav"}))}
async function keepAlive(){const on=!!W;if(on){if(!kaEl){kaEl=new Audio(kaSrc());kaEl.loop=true}kaEl.play().catch(()=>{});if(!lock){try{lock=await navigator.wakeLock?.request("screen")}catch(e){lock=null}}}else{kaEl?.pause();try{lock?.release()}catch(e){}lock=null}}
document.addEventListener("visibilitychange",()=>{if(document.visibilityState==="visible"){lock=null;if(W)keepAlive()}});

// ---------- timer unico (orologio vero, regge lo schermo spento) ----------
let T=null; // {end,total,onTick,onEnd,last}
setInterval(()=>{if(W){const c=$("#woClock");if(c)c.textContent=mmss((Date.now()-W.start)/1000)}
 if(!T)return;const left=Math.ceil((T.end-Date.now())/1000);if(left!==T.last){T.last=left;if(left<=0){const f=T.onEnd;T=null;f&&f();return}T.onTick&&T.onTick(left)}},200);
function runTimer(sec,onTick,onEnd){T={end:Date.now()+sec*1000,total:sec,onTick,onEnd,last:null}}
function stopTimer(){T=null}

// ---------- allenamento ----------
let W=LS.get("ritmo-draft");
function buildW(rid,pain){const r=RR(rid);return{routine:rid,title:r.n,start:Date.now(),painBefore:pain,saved:Date.now(),
 blocks:r.blocks.map(b=>({t:b.t,time:b.time,note:b.note||"",guided:b.guided||null,gdone:0,items:(b.items||[]).map(it=>mkItem(it))}))}}
function mkItem(it){const ex=XB[it.x],p=prevOf(it.x);const n=it.sets||1;const sets=[];
 for(let i=0;i<n;i++){const ps=p&&(p[i]||p[p.length-1]);const s={done:false};
  if(ex.t==="reps"){s.reps=it.reps||10;if(ex.load==="kg")s.kg=ps?.kg??it.kg??0;if(ex.load==="band")s.band=ps?.band||it.band||"leggero"}
  else if(ex.t==="hold"){s.reps=it.reps||(ex.side?1:5);s.hold=ex.hold+(it.holdPlus||0)}
  else if(ex.t==="kegel"){s.reps=it.reps||8}
  else s.sec=it.sec||ex.sec;
  sets.push(s)}
 return{x:it.x,tag:it.tag||"",rest:it.rest||(ex.t==="reps"||ex.t==="hold"?45:0),sets}}
let saveT=null;
function persist(){if(!W)return;W.saved=Date.now();LS.set("ritmo-draft",W);clearTimeout(saveT);saveT=setTimeout(()=>W&&dbSet("draft",{saved:W.saved,w:JSON.stringify(W)}),1500)}

function askStart(rid){const r=R[rid];let pain=null;
 dlg(`<h3>${esc(r.n)}</h3><p class="mut" style="margin:0">Prima di partire: come sta la schiena adesso? 0 = niente, 10 = fortissimo.</p>
 <div class="scale" id="pS">${[...Array(11)].map((_,i)=>`<button aria-pressed="false" data-v="${i}">${i}</button>`).join("")}</div>
 <div id="pW"></div><div class="row"><button class="big" id="go" disabled>Inizia</button><button class="big alt" id="no">Annulla</button></div>`,box=>{
  box.querySelector("#pS").onclick=e=>{const b=e.target.closest("button");if(!b)return;pain=+b.dataset.v;box.querySelectorAll("#pS button").forEach(x=>x.setAttribute("aria-pressed",x===b));box.querySelector("#go").disabled=false;
   box.querySelector("#pW").innerHTML=pain>=4&&rid!=="D"?`<div class="alert"><b>Oggi meglio la Ripresa dolce.</b> Con dolore da 4 in su la forza aspetta: fai mobilità, pavimento pelvico e una camminata. <button class="big" style="margin-top:8px" id="toD">Passa alla Ripresa dolce</button></div>`:"";
   const td=box.querySelector("#toD");if(td)td.onclick=()=>{closeDlg();startWO("D",pain)}};
  box.querySelector("#go").onclick=()=>{closeDlg();startWO(rid,pain)};box.querySelector("#no").onclick=closeDlg})}
function startWO(rid,pain){initAudio();W=buildW(rid,pain);persist();openWO();say("pronto")}
function openWO(){$("#wo").hidden=false;document.body.style.overflow="hidden";drawWO();keepAlive()}

function playOrder(b){const groups=[];b.items.forEach((it,i)=>{const k=(it.tag||"#"+i)[0]+(it.tag?"":i);let g=groups.find(x=>x.k===k);if(!g){g={k,ix:[]};groups.push(g)}g.ix.push(i)});
 const o=[];groups.forEach(g=>{const n=Math.max(...g.ix.map(i=>b.items[i].sets.length));for(let s=0;s<n;s++)g.ix.forEach(i=>{if(s<b.items[i].sets.length)o.push([i,s,g.k])})});return o}
function nextAfter(bi,ii,si){for(let B=bi;B<W.blocks.length;B++){const b=W.blocks[B];if(b.guided){if(B>bi&&b.gdone<b.guided.length)return{b:B,guided:1};continue}
  const o=playOrder(b);let start=0;if(B===bi){start=o.findIndex(([i,s])=>i===ii&&s===si)+1}
  for(let k=start;k<o.length;k++){const [i,s,g]=o[k];if(!b.items[i].sets[s].done)return{b:B,i,s,g}}
  if(B===bi)for(let k=0;k<start;k++){const [i,s,g]=o[k];if(!b.items[i].sets[s].done)return{b:B,i,s,g}}}
 return null}
function nextName(n){if(!n)return"";if(n.guided)return W.blocks[n.b].t;return XB[W.blocks[n.b].items[n.i].x].n}

function drawWO(){if(!W)return;const el=$("#wo");const y=el.scrollTop;
 el.innerHTML=`<div class="wohead"><div class="wrap"><div><h2>${esc(W.title)}</h2><span class="clock" id="woClock">${mmss((Date.now()-W.start)/1000)}</span></div>
  <div class="row" style="margin-left:auto"><button class="hbtn musicbtn" id="mus" aria-pressed="${!!music}">Musica</button><button class="hbtn go" id="fin">Termina</button></div></div></div>
 <div class="wrap">${W.blocks.map((b,bi)=>`<section class="blk"><h3>${esc(b.t)} <small>${esc(b.time)}</small></h3>${b.note?`<p class="mut small" style="margin:4px 0 0">${esc(b.note)}</p>`:""}
  ${b.guided?guidedHTML(b,bi):b.items.map((it,ii)=>itemHTML(it,bi,ii)).join("")}
  ${bi===1&&W.routine!=="C"&&W.routine!=="D"?"":""}</section>`).join("")}
  <div class="row" style="margin:22px 0"><button class="big alt" id="addEx">+ Aggiungi esercizio</button><button class="big alt" id="discard">Annulla seduta</button></div>
  <p class="mut small">Fermati se il dolore aumenta, scende nella gamba o senti una fitta. Formicolii tra le gambe o problemi a urinare: subito dal medico.</p></div>`;
 el.scrollTop=y}
function guidedHTML(b,bi){return`<div class="coach" data-g="${bi}"><div class="cue" id="gc${bi}">${b.gdone>=b.guided.length?"Fatto":"Pronto?"}</div><div class="cnt" id="gn${bi}"></div>
 <ol>${b.guided.map(([x,s],k)=>`<li class="${k<b.gdone?"ok":""}" id="gl${bi}-${k}">${esc(XB[x].n)} · ${fmtSec(s)}</li>`).join("")}</ol>
 <div class="row"><button class="play" data-act="gstart" data-b="${bi}">${b.gdone>=b.guided.length?"Rifai":b.gdone?"▶ Riprendi":"▶ Avvia con la voce"}</button><button class="hbtn" data-act="gstop">Stop</button></div></div>`}
function itemHTML(it,bi,ii){const ex=XB[it.x];const prev=prevOf(it.x);
 const head=ex.t==="reps"?`<th>Serie</th><th>Prima</th>${ex.load==="kg"?"<th>kg</th>":ex.load==="band"?"<th>Elastico</th>":""}<th>Rip${ex.side?"/lato":""}</th><th>✓</th>`:
  ex.t==="hold"?`<th>Serie</th><th>Prima</th><th>Rip${ex.side?"/lato":""}</th><th>Tenuta</th><th></th><th>✓</th>`:
  ex.t==="kegel"?`<th>Serie</th><th>Prima</th><th>Rip</th><th></th><th>✓</th>`:`<th>Serie</th><th>Prima</th><th>Tempo</th><th></th><th>✓</th>`;
 const rows=it.sets.map((s,si)=>{const p=prev&&(prev[si]||null);const a=`data-b="${bi}" data-i="${ii}" data-s="${si}"`;
  const num=(f,v,st=1)=>`<input type="number" inputmode="decimal" step="${st}" min="0" value="${v??""}" data-f="${f}" ${a} aria-label="${f}">`;
  let mid="";if(ex.t==="reps"){mid=(ex.load==="kg"?`<td>${num("kg",s.kg,.5)}</td>`:ex.load==="band"?`<td><select data-f="band" ${a}>${BANDS.map(x=>`<option${x===s.band?" selected":""}>${x}</option>`).join("")}</select></td>`:"")+`<td>${num("reps",s.reps)}</td>`}
  else if(ex.t==="hold")mid=`<td>${num("reps",s.reps)}</td><td>${s.hold} s</td><td><button class="play" data-act="hold" ${a}>▶</button></td>`;
  else if(ex.t==="kegel")mid=`<td>${num("reps",s.reps)}</td><td><button class="play" data-act="kegel" ${a}>▶ Guida</button></td>`;
  else mid=`<td>${fmtSec(s.sec)}</td><td><button class="play" data-act="time" ${a}>▶</button></td>`;
  return`<tr class="${s.done?"done":""}"><td>${si+1}</td><td class="prev">${esc(setTxt(ex,p))}</td>${mid}<td><button class="chk" data-act="chk" ${a} aria-label="Serie ${si+1} fatta" aria-pressed="${s.done}">✓</button></td></tr>`}).join("");
 return`<article class="exc"><div class="exh"><div class="f">${figSvg(it.x)}</div><div><h4>${it.tag?`<span class="tag">${esc(it.tag)}</span>`:""}${esc(ex.n)}</h4><p>${esc(ex.note||"")}</p>
  <a href="${yt(ex.q)}" target="_blank" rel="noopener">Video di esempio</a>${it.rest?` <span class="mut small">· recupero ${it.rest} s</span>`:""}</div></div>
  <table><thead><tr>${head}</tr></thead><tbody>${rows}</tbody></table><button class="addset" data-act="add" data-b="${bi}" data-i="${ii}">+ Serie</button></article>`}

$("#wo").addEventListener("input",e=>{const t=e.target;if(!t.dataset.f)return;const s=W.blocks[t.dataset.b].items[t.dataset.i].sets[t.dataset.s];s[t.dataset.f]=t.dataset.f==="band"?t.value:(t.value===""?0:+t.value);persist()});
$("#wo").addEventListener("click",e=>{const b=e.target.closest("button");if(!b)return;initAudio();
 if(b.id==="fin")return finishDlg();if(b.id==="mus"){music?stopMusic():startMusic();b.setAttribute("aria-pressed",!!music);return}
 if(b.id==="addEx")return pickEx();if(b.id==="discard")return discardDlg();
 const act=b.dataset.act,bi=+b.dataset.b,ii=+b.dataset.i,si=+b.dataset.s;
 if(act==="chk"){const s=W.blocks[bi].items[ii].sets[si];s.done=!s.done;persist();drawWO();if(s.done)afterSet(bi,ii,si);else hideRest()}
 else if(act==="add"){const it=W.blocks[bi].items[ii];const l=it.sets[it.sets.length-1];it.sets.push({...l,done:false});persist();drawWO()}
 else if(act==="hold"||act==="time"||act==="kegel")runGuide(act,bi,ii,si);
 else if(act==="gstart")runCircuit(+b.dataset.b);
 else if(act==="gstop"){stopTimer();setCue(null);say("fermo");drawWO()}});

let cueEl=null;
function setCue(c){cueEl=c}
function afterSet(bi,ii,si){const it=W.blocks[bi].items[ii];const nx=nextAfter(bi,ii,si);
 if(!nx){say("fine");toast("Tutte le serie fatte. Premi Termina.");return}
 let rest=it.rest;if(nx.b===bi&&!nx.guided&&nx.i!==ii&&nx.g===playOrder(W.blocks[bi]).find(o=>o[0]===ii)[2])rest=15;
 if(nx.b!==bi)rest=Math.max(rest,30);
 if(!rest){return}
 showRest(rest,nx)}
function showRest(sec,nx){const bar=$("#rest");bar.hidden=false;$("#restLbl").textContent=sec===15?"Cambio esercizio":"Recupero";$("#restNext").textContent=nx?"Poi: "+nextName(nx):"";
 sayRest(sec);const upd=l=>{$("#restN").textContent=mmss(l);$("#restBar").style.width=(100*(1-l/T.total))+"%";if(l===10)say("dieci");if(l<=3)count(l)};
 runTimer(sec,upd,()=>{$("#rest").hidden=true;beep(880,.35);if(nx&&!nx.guided)say("via:"+W.blocks[nx.b].items[nx.i].x);else say("recfine")});T.rest=true;upd(sec);showRest.nx=nx}
function hideRest(){$("#rest").hidden=true;if(T&&T.rest)stopTimer()}
$("#rM").onclick=()=>{if(T){T.end-=15000;T.total=Math.max(1,T.total-15)}};
$("#rP").onclick=()=>{if(T){T.end+=15000;T.total+=15}};
$("#rS").onclick=()=>{stopTimer();hideRest();const nx=showRest.nx;if(nx&&!nx.guided)say("via:"+W.blocks[nx.b].items[nx.i].x)};

// guida per tenute, tempi e Kegel: sequenza di fasi con voce
function runSeq(phases,sel,onDone){hideRest();let k=0;const cell=()=>document.querySelector(sel)||{};
 const go=()=>{if(k>=phases.length){onDone();return}const p=phases[k++];p.say&&say(p.say);p.beep&&beep(p.beep,.3);
  runTimer(p.s,l=>{cell().textContent=(p.lbl?p.lbl+" ":"")+mmss(l);if(p.count&&l<=3)count(l)},go);cell().textContent=(p.lbl?p.lbl+" ":"")+mmss(p.s)};
 go()}
function runGuide(kind,bi,ii,si){const it=W.blocks[bi].items[ii],ex=XB[it.x],s=it.sets[si];const btn=`[data-act="${kind}"][data-b="${bi}"][data-i="${ii}"][data-s="${si}"]`;
 const ph=[{s:5,say:"pronto",lbl:"Pronti"}];
 if(kind==="hold"){const sides=ex.side?2:1;for(let sd=0;sd<sides;sd++){for(let r=0;r<s.reps;r++){ph.push({s:s.hold,say:r===0&&sd===0?"via:"+it.x:"tieni",beep:880,lbl:"Tieni",count:true});ph.push({s:3,say:"giu",beep:440,lbl:"Giù"})}if(sd<sides-1)ph.push({s:5,say:"lato",lbl:"Lato"})}}
 else if(kind==="time"){const sides=ex.side?2:1;for(let sd=0;sd<sides;sd++){ph.push({s:s.sec,say:sd?"lato":"via:"+it.x,beep:880,lbl:"",count:true,half:s.sec>=600})}}
 else{for(let r=0;r<s.reps;r++){ph.push({s:ex.on,say:ex.on>=3?"stringi":null,beep:880,lbl:"Stringi"});ph.push({s:ex.off,say:ex.off>=3?"rilascia":null,beep:440,lbl:"Rilascia"})}}
 if(kind==="time"&&s.sec>=600){const h=Math.floor(s.sec/2);ph.splice(1,1,{s:h,say:"via:"+it.x,beep:880,lbl:""},{s:s.sec-h,say:"meta",lbl:"",count:true})}
 runSeq(ph,btn,()=>{beep(660,.15);setTimeout(()=>beep(880,.4),180);s.done=true;persist();drawWO();afterSet(bi,ii,si)})}
function runCircuit(bi){const b=W.blocks[bi];if(b.gdone>=b.guided.length)b.gdone=0;hideRest();
 const go=()=>{const k=b.gdone;document.querySelectorAll(`[id^="gl${bi}-"]`).forEach((li,j)=>li.className=j<k?"ok":j===k?"cur":"");
  const cue=$("#gc"+bi),cnt=$("#gn"+bi);if(!cue)return;
  if(k>=b.guided.length){cue.textContent="Fatto!";cnt.textContent="";say("riscfine");beep(880,.4);persist();drawWO();return}
  const [x,sec]=b.guided[k];cue.textContent=XB[x].n;cue.className="cue on";beep(880,.35);say("via:"+x);
  runTimer(sec,l=>{const c=$("#gn"+bi);if(c)c.textContent=mmss(l);if(l===10)say("dieci");if(l<=3)count(l)},()=>{b.gdone++;persist();const nx=b.guided[b.gdone];
   if(nx){const c=$("#gc"+bi);if(c){c.textContent="Cambio";c.className="cue"}say("pros:"+nx[0]);runTimer(5,l=>{const g=$("#gn"+bi);if(g)g.textContent=mmss(l)},go)}else go()});cnt.textContent=mmss(sec)};
 const cue=$("#gc"+bi);cue.textContent="Preparati";say("pros:"+b.guided[b.gdone][0]);runTimer(8,l=>{$("#gn"+bi).textContent=mmss(l);if(l<=3)count(l)},go)}

function pickEx(){const rip=S.settings.ripresa;
 dlg(`<h3>Aggiungi esercizio</h3>${rip?`<p class="small mut" style="margin:0">Sei in ripresa: carichi, trazioni e torsioni sono sospesi.</p>`:""}
 <div class="lib">${EX.filter(e=>e.t!=="kegel").map(e=>{const lk=rip&&e.lock;return`<button class="card${lk?" lock":""}" data-x="${e.id}" ${lk?"disabled":""} style="text-align:left;padding:0"><div class="f">${figSvg(e.id)}</div><div class="c"><b>${esc(e.n)}</b>${lk?`<span class="lockt">Sospeso: ${esc(e.lock)}</span>`:""}</div></button>`}).join("")}</div>
 <button class="big alt" id="no">Chiudi</button>`,box=>{box.querySelector("#no").onclick=closeDlg;
  box.querySelector(".lib").onclick=e=>{const c=e.target.closest("[data-x]");if(!c||c.disabled)return;const x=c.dataset.x;
   let bk=W.blocks.find(b=>b.t==="Aggiunti");if(!bk){bk={t:"Aggiunti",time:"",note:"",guided:null,gdone:0,items:[]};W.blocks.push(bk)}
   bk.items.push(mkItem({x,sets:XB[x].t==="reps"?2:1,rest:XB[x].t==="reps"?60:0}));persist();closeDlg();drawWO();$("#wo").scrollTop=$("#wo").scrollHeight}})}
function discardDlg(){dlg(`<h3>Annullare la seduta?</h3><p style="margin:0">Le serie segnate oggi non vengono salvate.</p><div class="row"><button class="big" id="y">Sì, annulla</button><button class="big alt" id="no">Continua ad allenarti</button></div>`,box=>{
 box.querySelector("#no").onclick=closeDlg;box.querySelector("#y").onclick=()=>{closeDlg();endWO()}})}
function endWO(){stopTimer();hideRest();stopMusic();W=null;try{localStorage.removeItem("ritmo-draft")}catch(e){}dbDel("draft");$("#wo").hidden=true;document.body.style.overflow="";keepAlive();render()}
function finishDlg(){let pain=null,feel="";const done=W.blocks.reduce((a,b)=>a+b.items.reduce((c,it)=>c+it.sets.filter(s=>s.done).length,0)+(b.guided?b.gdone:0),0);
 dlg(`<h3>Fine seduta</h3><p style="margin:0"><b>${mmss((Date.now()-W.start)/1000)}</b> di allenamento, <b>${done}</b> tra serie e fasi completate.</p>
 <p class="mut" style="margin:0">Schiena adesso, da 0 a 10:</p><div class="scale" id="pS">${[...Array(11)].map((_,i)=>`<button aria-pressed="false" data-v="${i}">${i}</button>`).join("")}</div>
 <p class="mut" style="margin:0">Com'è andata?</p><div class="seg" id="fS">${["Facile","Giusta","Dura"].map(x=>`<button aria-pressed="false">${x}</button>`).join("")}</div>
 <textarea id="nt" placeholder="Note (facoltative): sensazioni, cosa cambiare la prossima volta"></textarea><div id="pW"></div>
 <div class="row"><button class="big" id="sv">Salva seduta</button><button class="big alt" id="no">Torna all'allenamento</button></div>`,box=>{
  box.querySelector("#pS").onclick=e=>{const b=e.target.closest("button");if(!b)return;pain=+b.dataset.v;box.querySelectorAll("#pS button").forEach(x=>x.setAttribute("aria-pressed",x===b));
   box.querySelector("#pW").innerHTML=pain>=4||(W.painBefore!=null&&pain>W.painBefore+1)?`<div class="alert"><b>Il dolore è salito.</b> La prossima volta fai la Ripresa dolce e, se resta così domani, senti chi ti segue. Se scende nella gamba o compaiono formicolii, vai dal medico.</div>`:""};
  box.querySelector("#fS").onclick=e=>{const b=e.target.closest("button");if(!b)return;feel=b.textContent;box.querySelectorAll("#fS button").forEach(x=>x.setAttribute("aria-pressed",x===b))};
  box.querySelector("#no").onclick=closeDlg;
  box.querySelector("#sv").onclick=()=>{const items=[];W.blocks.forEach(b=>{if(b.guided)b.guided.slice(0,b.gdone).forEach(([x,sec])=>items.push({x,sets:[{sec,done:true}]}));b.items.forEach(it=>items.push({x:it.x,tag:it.tag,sets:it.sets}))});
   const ses={kind:"session",id:"s"+W.start,routine:W.routine,title:W.title,start:W.start,end:Date.now(),painBefore:W.painBefore,painAfter:pain,feel,note:box.querySelector("#nt").value.trim(),items};
   const recs=newRecords(ses);S.sessions.push(ses);saveCache();dbSet(ses.id,ses);closeDlg();say("fine");endWO();
   toast(recs.length?"Nuovo record: "+recs.join(", "):"Seduta salvata. Prossima: Ripresa "+nextAB())}})}
function bestOf(x,list){let b=0;list.forEach(s=>(s.items||[]).filter(i=>i.x===x).forEach(i=>i.sets.filter(t=>t.done).forEach(t=>{const v=XB[x].load==="kg"?(t.kg||0)*100+(t.reps||0):(t.reps||0);if(v>b)b=v})));return b}
function newRecords(ses){const out=[];(ses.items||[]).forEach(i=>{const ex=XB[i.x];if(!ex||ex.t!=="reps")return;const old=bestOf(i.x,S.sessions);const nw=bestOf(i.x,[ses]);if(old>0&&nw>old&&!out.includes(ex.n))out.push(ex.n)});return out}

// ---------- dialoghi ----------
function dlg(html,bind){const d=$("#dlg");$("#dlgBox").innerHTML=html;d.hidden=false;bind&&bind($("#dlgBox"));$("#dlgBox").querySelector("button")?.focus()}
function closeDlg(){$("#dlg").hidden=true}
$("#dlg").addEventListener("click",e=>{if(e.target.id==="dlg")closeDlg()});
document.addEventListener("keydown",e=>{if(e.key==="Escape"&&!$("#dlg").hidden)closeDlg()});

// ---------- viste ----------
const VIEWS=["oggi","schede","storico","progressi","profilo"];
let view=VIEWS.includes(location.hash.slice(1))?location.hash.slice(1):"oggi";
$("#tabs").onclick=e=>{const b=e.target.closest("button");if(!b)return;view=b.dataset.v;try{history.replaceState(null,"","#"+view)}catch(x){}render();scrollTo(0,0)};
addEventListener("hashchange",()=>{const v=location.hash.slice(1);if(VIEWS.includes(v)){view=v;render()}});
function rtCard(rid,isNext){const r=RR(rid);const ex=[];r.blocks.forEach(b=>{if(b.guided)ex.push(b.t);else if(b.items.length>1||b.t!==XB[b.items[0].x].n)ex.push(b.t+": "+b.items.map(i=>XB[i.x].n.toLowerCase()).join(", "))});
 return`<button class="rt${isNext?" next":""}" data-start="${rid}"><span class="row"><h3>${esc(r.n)}</h3>${isNext?`<span class="pill">Oggi tocca a te</span>`:""}<span class="mut small" style="margin-left:auto">~${r.min} min</span></span><span class="mut small">${esc(r.sub)}</span><ul>${ex.slice(0,5).map(x=>`<li>${esc(x)}</li>`).join("")}</ul></button>`}
function render(){$("#statoPill").textContent=S.settings.ripresa?"In ripresa":"Scheda piena";$("#statoPill").hidden=false;
 document.querySelectorAll("#tabs button").forEach(b=>b.setAttribute("aria-current",b.dataset.v===view?"page":"false"));
 const m=$("#main");m.innerHTML=({oggi:vOggi,schede:vSchede,storico:vStorico,progressi:vProg,profilo:vProfilo})[view]();
 m.querySelectorAll("[data-start]").forEach(b=>b.onclick=()=>{if(W){openWO();return}askStart(b.dataset.start)});
 (bindV[view]||(()=>{}))(m)}
function vOggi(){const ws=weekStart();const wkS=S.sessions.filter(s=>s.start>=ws.getTime());const inWeek=wkS.filter(s=>s.routine!=="C").length,walks=wkS.filter(s=>s.routine==="C").length;const todayDone=S.sessions.some(s=>dkey(s.start)===dkey(Date.now()));
 let nx=curLevel()==="dolce"?"D":nextAB();if(inWeek>=3&&walks<2)nx="C";const last=S.sessions[S.sessions.length-1];const days=[...Array(7)].map((_,i)=>{const d=new Date(ws);d.setDate(d.getDate()+i);return d});
 const doneDays=new Set(S.sessions.filter(s=>s.routine!=="C").map(s=>dkey(s.start))),walkDays=new Set(S.sessions.filter(s=>s.routine==="C").map(s=>dkey(s.start)));const today=dkey(Date.now());
 return`<section class="hero"><div class="wrap"><div><span class="mut" style="color:inherit;opacity:.8;font-weight:600">${dlabel(Date.now())}</span>
  <h1>${W?"Seduta in corso":inWeek>=3&&walks>=2?"Settimana completa":"Oggi: "+esc(R[nx].n)}</h1><p>${W?"Hai una seduta aperta: riprendila da dove eri.":inWeek>=3&&walks>=2?"3 allenamenti e 2 camminate fatti. Riposo, o una passeggiata in più se ti va.":nx==="C"?"I 3 allenamenti della settimana sono fatti: ora le camminate. 20-30 minuti, poi pavimento pelvico.":esc(R[nx].sub)+". Prima il riscaldamento, alla fine pavimento pelvico. Voce e recuperi partono da soli."+(todayDone?" Oggi hai già fatto una seduta: se vuoi, oggi solo camminata.":"")}</p>
  <div class="row" style="margin-top:14px"><button class="big" data-start="${W?W.routine:nx}">${W?"Riprendi":"Inizia "+esc(R[nx].n)}</button>${W?"":`<button class="big alt" data-start="D">Schiena delicata: Ripresa dolce</button>`}</div></div>
  <div class="fig">${figSvg(nx==="A"?"pushinc":nx==="C"?"camminata":"remel")}</div></div></section>
 <div class="wrap">${W?"":checkinHTML()}<section class="sec"><h2>Questa settimana · ${inWeek} di 3 allenamenti · ${walks} di 2 camminate</h2>
  <div class="week">${days.map(d=>`<div>${GG[d.getDay()]}<b class="${doneDays.has(dkey(d))?"on":walkDays.has(dkey(d))?"walk":""}${dkey(d)===today?" today":""}">${d.getDate()}</b></div>`).join("")}</div>
  <p class="mut small">Ogni settimana 3 allenamenti a rotazione A-B (A-B-A, poi B-A-B) e 2 camminate. Pieno = allenamento, bordo arancione = camminata.${last?" Ultima seduta: "+esc(last.title)+", "+dlabel(last.start)+".":""}</p></section>
 <section class="sec"><h2>Altre sedute</h2><div class="grid">${(nx==="D"?["A","B","C"]:["A","B","D","C"]).filter(r=>r!==nx).map(r=>rtCard(r,false)).join("")}</div></section>
 <section class="sec"><div class="card alert" style="background:var(--card)"><b>Fermati subito se</b><ul><li>il dolore aumenta durante l'esercizio o la sera è peggio del mattino;</li><li>il dolore scende nel gluteo o nella gamba, o senti formicolio o debolezza;</li><li>senti una fitta forte e improvvisa.</li></ul><p class="small" style="margin:8px 0 0">Formicolio tra le gambe, problemi a urinare o febbre: subito dal medico. Un fastidio fino a 2-3 su 10 che non peggiora va bene.</p></div></section></div>`}
function vSchede(){const rip=S.settings.ripresa;
 return`<div class="wrap"><section class="sec"><h2>Le tue sedute</h2><p class="mut small" style="margin-top:-4px">Scheda di questa settimana: <b>${LV[curLevel()].n}</b>. A e B le puoi cambiare quando vuoi: esercizi, serie, ripetizioni, recuperi.</p><div class="grid">${["A","B","D","C"].map(r=>rtCard(r,r===nextAB())+(r==="A"||r==="B"?`<button class="big alt" data-edit="${r}" style="margin-top:-4px">Modifica ${R[r].n}${(S.settings.custom||{})[r]?" (personalizzata)":""}</button>`:"")).join("")}</div></section>
 <section class="sec"><h2>Esercizi</h2><p class="mut small" style="margin-top:-4px">Tocca una figura per fermarla. ${rip?"Quelli in grigio sono sospesi finché sei in ripresa.":""}</p>
 <div class="lib">${EX.map(e=>{const lk=rip&&e.lock;return`<div class="card${lk?" lock":""}"><div class="f">${figSvg(e.id)}</div><div class="c"><b>${esc(e.n)}</b>${lk?`<span class="lockt">Sospeso: ${esc(e.lock)}</span>`:`<a class="small" style="color:var(--hot);font-weight:600;text-decoration:none" href="${yt(e.q)}" target="_blank" rel="noopener">Video</a>`}</div></div>`}).join("")}</div></section></div>`}
function sesSummary(s){const n=(s.items||[]).reduce((a,i)=>a+i.sets.filter(t=>t.done).length,0);return`${mmss((s.end-s.start)/1000)} · ${n} serie${s.painAfter!=null?" · schiena "+s.painBefore+"→"+s.painAfter:""}${s.feel?" · "+s.feel:""}`}
function vStorico(){const L=[...S.sessions].reverse();
 return`<div class="wrap"><section class="sec"><h2>Storico</h2>${L.length?`<div class="hist">${L.map(s=>`<details><summary><b>${esc(s.title)}</b><span class="mut small">${dlabel(s.start)}</span><span class="mut small" style="grid-column:1/-1">${esc(sesSummary(s))}</span></summary>
  <table style="margin-top:8px"><tbody>${(s.items||[]).filter(i=>XB[i.x]&&i.sets.some(t=>t.done)).map(i=>`<tr><td style="text-align:left">${esc(XB[i.x].n)}</td><td style="text-align:right">${i.sets.filter(t=>t.done).map(t=>esc(setTxt(XB[i.x],t))).join(" · ")}</td></tr>`).join("")}</tbody></table>
  ${s.note?`<p class="small" style="margin:8px 0 0">${esc(s.note)}</p>`:""}<button class="hbtn" style="margin-top:8px;color:var(--ink);border-color:var(--line)" data-del="${esc(s.id)}">Elimina</button></details>`).join("")}</div>`:`<p class="mut">Ancora nessuna seduta salvata. Parti da Oggi: dopo la prima la trovi qui, con serie, ripetizioni e come stava la schiena.</p>`}</section></div>`}
const bindV={storico:m=>m.querySelectorAll("[data-del]").forEach(b=>b.onclick=()=>{const id=b.dataset.del;dlg(`<h3>Eliminare questa seduta?</h3><div class="row"><button class="big" id="y">Elimina</button><button class="big alt" id="no">No</button></div>`,box=>{box.querySelector("#no").onclick=closeDlg;box.querySelector("#y").onclick=()=>{S.sessions=S.sessions.filter(s=>s.id!==id);saveCache();dbDel(id);closeDlg();render()}})}),
 profilo:m=>{m.querySelectorAll("[data-set]").forEach(c=>c.onchange=()=>{const k=c.dataset.set;
   if(k==="ripresa"&&!c.checked){c.checked=true;dlg(`<h3>Togliere la modalità ripresa?</h3><p style="margin:0">Fallo solo quando chi ti segue ti dice che puoi tornare a carichi, trazioni e torsioni. Si sbloccano gli esercizi sospesi, le sedute restano quelle di ripresa finché non le cambiamo insieme.</p><div class="row"><button class="big" id="y">Sì, ho avuto l'ok</button><button class="big alt" id="no">Resto in ripresa</button></div>`,box=>{box.querySelector("#no").onclick=closeDlg;box.querySelector("#y").onclick=()=>{S.settings.ripresa=false;saveSet();closeDlg();render()}});return}
   S.settings[k]=c.checked;saveSet();render()});
  m.querySelector("#tv").onclick=()=>{initAudio();setTimeout(()=>{say("via:pushinc","via! piegamenti inclinati alla panca");beep(880,.3)},initAudio.p?0:300);initAudio.p?.then(()=>say("via:pushinc"))}},
 progressi:m=>{},
 schede:m=>m.querySelectorAll("[data-edit]").forEach(b=>b.onclick=()=>editDlg(b.dataset.edit)),
 oggi:m=>bindCheckin(m)};
function checkinHTML(){const w=S.settings.week;
 if(w&&w.key===wkKey())return`<section class="sec" style="padding-bottom:0"><p class="small" style="margin:0">Scheda di questa settimana: <b>${LV[w.level].n}</b> · <button class="hbtn" id="ciRedo" style="color:var(--ink);border-color:var(--line);min-height:36px;padding:4px 10px">Cambia</button></p></section>`;
 const l=lastWeekStats();
 return`<section class="sec"><div class="card" id="ci" style="border:2px solid var(--hot);display:grid;gap:10px"><h2 style="margin:0">Nuova settimana: come ti senti?</h2>
 <p class="small mut" style="margin:0">${l.n?`Settimana scorsa: ${l.n} sedute${l.avg!=null?`, schiena dopo la seduta in media ${l.avg}/10 (massimo ${l.max})`:""}${l.hard?", almeno una dura":""}.`:"Nessuna seduta la settimana scorsa."}</p>
 <span class="small">Schiena oggi, da 0 a 10</span><div class="scale" id="ciP">${[...Array(11)].map((_,i)=>`<button aria-pressed="false" data-v="${i}">${i}</button>`).join("")}</div>
 <span class="small">Energia</span><div class="seg" id="ciE">${["Stanco","Normale","Carico"].map(x=>`<button aria-pressed="${x==="Normale"}">${x}</button>`).join("")}</div>
 <div id="ciOut" hidden><p class="small" id="ciWhy" style="margin:0 0 8px;font-weight:600"></p><div class="lvl" id="ciL">${Object.entries(LV).map(([k,v])=>`<button data-l="${k}" aria-pressed="false"><b>${v.n}</b><span class="small mut">${v.d}</span></button>`).join("")}</div>
 <button class="big" id="ciGo" style="margin-top:10px">Usa questa scheda</button></div></div></section>`}
function bindCheckin(m){const r=m.querySelector("#ciRedo");if(r)r.onclick=()=>{S.settings.week=null;saveSet();render()};
 const c=m.querySelector("#ci");if(!c)return;let pain=null,en="Normale",lv=null;const l=lastWeekStats();
 const upd=()=>{if(pain==null)return;const [p,why]=propose(pain,en,l);lv=p;c.querySelector("#ciOut").hidden=false;c.querySelector("#ciWhy").textContent="Ti propongo: "+LV[p].n+". "+why;c.querySelectorAll("#ciL button").forEach(b=>b.setAttribute("aria-pressed",b.dataset.l===lv))};
 c.querySelector("#ciP").onclick=e=>{const b=e.target.closest("button");if(!b)return;pain=+b.dataset.v;c.querySelectorAll("#ciP button").forEach(x=>x.setAttribute("aria-pressed",x===b));upd()};
 c.querySelector("#ciE").onclick=e=>{const b=e.target.closest("button");if(!b)return;en=b.textContent;c.querySelectorAll("#ciE button").forEach(x=>x.setAttribute("aria-pressed",x===b));upd()};
 c.querySelector("#ciL").onclick=e=>{const b=e.target.closest("button");if(!b)return;lv=b.dataset.l;c.querySelectorAll("#ciL button").forEach(x=>x.setAttribute("aria-pressed",x===b))};
 c.querySelector("#ciGo").onclick=()=>{if(!lv)return;S.settings.week={key:wkKey(),level:lv,pain,en,at:Date.now()};S.settings.weeks=(S.settings.weeks||[]).filter(w=>w.key!==wkKey()).concat([S.settings.week]).slice(-40);saveSet();toast("Scheda della settimana: "+LV[lv].n);render()}}
const RESTS=[0,15,30,45,60,90,120];
function editDlg(rid){const d=baseItems(rid);let picking=null;
 dlg("",box=>{const draw=()=>{if(picking){const rip=S.settings.ripresa;
    box.innerHTML=`<h3>Scegli l'esercizio</h3>${rip?`<p class="small mut" style="margin:0">Sei in ripresa: carichi, trazioni e torsioni restano sospesi.</p>`:""}<div class="lib">${EX.filter(e=>e.t!=="kegel"&&e.id!=="camminata").map(e=>{const lk=rip&&e.lock;return`<button class="card${lk?" lock":""}" data-x="${e.id}" ${lk?"disabled":""} style="text-align:left;padding:0"><div class="f">${figSvg(e.id)}</div><div class="c"><b>${esc(e.n)}</b>${lk?`<span class="lockt">Sospeso: ${esc(e.lock)}</span>`:""}</div></button>`}).join("")}</div><button class="big alt" id="back">Indietro</button>`;return}
   box.innerHTML=`<h3>Modifica ${esc(R[rid].n)}</h3><p class="small mut" style="margin:0">Questi sono i valori di base. La scelta del lunedì (più leggera, uguale, un po' di più) li adatta da sola. Riscaldamento, pavimento pelvico e defaticamento restano sempre.</p>
   ${[["forza","Forza leggera"],["core","Core"]].map(([k,t])=>`<h4>${t}</h4>${d[k].map((it,i)=>{const ex=XB[it.x];const a=`data-k="${k}" data-i="${i}"`;
    return`<div class="ed"><b>${esc(ex.n)}</b><div class="row">
    <label>Sigla<input class="tg" data-f="tag" ${a} value="${esc(it.tag||"")}" maxlength="3"></label>
    <label>Serie<input type="number" min="1" max="6" data-f="sets" ${a} value="${it.sets||1}"></label>
    ${ex.t==="time"?`<label>Secondi<input type="number" min="10" step="5" data-f="sec" ${a} value="${it.sec||ex.sec}"></label>`:`<label>${ex.t==="hold"?"Tenute":"Rip"}${ex.side?"/lato":""}<input type="number" min="1" max="40" data-f="reps" ${a} value="${it.reps||(ex.t==="hold"?5:10)}"></label>`}
    <label>Recupero<select data-f="rest" ${a}>${RESTS.map(r=>`<option value="${r}"${r===(it.rest||0)?" selected":""}>${r?r+" s":"nessuno"}</option>`).join("")}</select></label></div>
    <div class="row"><button class="ib" data-mv="-1" ${a} aria-label="Sposta su">↑</button><button class="ib" data-mv="1" ${a} aria-label="Sposta giù">↓</button><button class="ib" data-sw ${a}>Cambia esercizio</button><button class="ib" data-rm ${a}>Togli</button></div></div>`}).join("")}<button class="addset" data-add="${k}">+ Aggiungi esercizio a ${t.toLowerCase()}</button>`).join("")}
   <div class="row"><button class="big" id="sv">Salva</button><button class="big alt" id="no">Annulla</button>${(S.settings.custom||{})[rid]?`<button class="big alt" id="rs">Torna all'originale</button>`:""}</div>`};
  box.oninput=e=>{const t=e.target;if(!t.dataset.f)return;const it=d[t.dataset.k][t.dataset.i];it[t.dataset.f]=t.dataset.f==="tag"?t.value.toUpperCase().trim():Math.max(0,+t.value||0)};
  box.onchange=box.oninput;
  box.onclick=e=>{const b=e.target.closest("button");if(!b)return;const k=b.dataset.k,i=+b.dataset.i;
   if(b.id==="no")return closeDlg();if(b.id==="back"){picking=null;return draw()}
   if(b.id==="rs"){delete S.settings.custom[rid];saveSet();closeDlg();toast(R[rid].n+": tornata all'originale");return render()}
   if(b.id==="sv"){if(!d.forza.length&&!d.core.length)return;S.settings.custom={...(S.settings.custom||{}),[rid]:d};saveSet();closeDlg();toast(R[rid].n+" salvata");return render()}
   if(b.dataset.x&&picking){const x=b.dataset.x,ex=XB[x];const nw={x,sets:ex.t==="time"?1:2,reps:ex.t==="hold"?5:10,rest:ex.t==="time"?0:45};if(ex.t==="time")nw.sec=ex.sec;
    if(picking.i!=null){const old=d[picking.k][picking.i];d[picking.k][picking.i]={...nw,tag:old.tag||"",sets:old.sets||nw.sets,rest:old.rest??nw.rest}}else d[picking.k].push(nw);picking=null;return draw()}
   if(b.dataset.add){picking={k:b.dataset.add};return draw()}
   if(b.dataset.sw!==undefined){picking={k,i};return draw()}
   if(b.dataset.rm!==undefined){d[k].splice(i,1);return draw()}
   if(b.dataset.mv){const j=i+ +b.dataset.mv;if(j<0||j>=d[k].length)return;[d[k][i],d[k][j]]=[d[k][j],d[k][i]];return draw()}};
  draw()})}
function saveSet(){saveCache();dbSet("settings",{...S.settings})}
function vProg(){const ss=S.sessions;const now=Date.now();
 const wk=[...Array(8)].map((_,i)=>{const a=weekStart(new Date(now-(7-i)*7*864e5)).getTime(),b=a+7*864e5;return{l:new Date(a).getDate()+" "+MM[new Date(a).getMonth()],n:ss.filter(s=>s.start>=a&&s.start<b&&s.routine!=="C").length,c:ss.filter(s=>s.start>=a&&s.start<b&&s.routine==="C").length}});
 const last10=ss.filter(s=>s.painAfter!=null).slice(-10);
 const exIds=[...new Set(ss.flatMap(s=>(s.items||[]).filter(i=>XB[i.x]&&XB[i.x].t==="reps"&&i.sets.some(t=>t.done)).map(i=>i.x)))];
 const tot=ss.reduce((a,s)=>a+(s.end-s.start),0)/60000;let streak=0;for(let i=0;i<20;i++){const a=weekStart(new Date(now-i*7*864e5)).getTime();if(ss.some(s=>s.start>=a&&s.start<a+7*864e5))streak++;else if(i>0)break}
 return`<div class="wrap"><section class="sec"><h2>Progressi</h2>${ss.length?"":`<p class="mut">I grafici si riempiono dopo le prime sedute salvate.</p>`}
 <div class="stats"><div class="stat"><b>${ss.length}</b><span class="mut small">sedute</span></div><div class="stat"><b>${Math.round(tot)}</b><span class="mut small">minuti in totale</span></div><div class="stat"><b>${streak}</b><span class="mut small">settimane di fila</span></div><div class="stat"><b>${last10.length?last10[last10.length-1].painAfter:"–"}</b><span class="mut small">schiena all'ultima seduta</span></div></div></section>
 <section class="sec"><h2>Allenamenti e camminate a settimana</h2><div class="bars">${wk.map(w=>`<div class="r"><span class="mut">${w.l}</span><i style="width:${Math.min(100,w.n/3*100)}%"></i><span>${w.n}/3 · ${w.c}/2</span></div>`).join("")}</div></section>
 ${last10.length?`<section class="sec"><h2>Schiena dopo la seduta</h2><div class="bars">${last10.map(s=>`<div class="r"><span class="mut">${dlabel(s.start)}</span><i class="pain" style="width:${s.painAfter*10}%"></i><span>${s.painAfter}/10</span></div>`).join("")}</div></section>`:""}
 ${exIds.length?`<section class="sec"><h2>Record per esercizio</h2><div class="grid">${exIds.map(x=>{const ex=XB[x];const hist=ss.map(s=>{const i=(s.items||[]).find(i=>i.x===x);if(!i)return null;const d=i.sets.filter(t=>t.done);if(!d.length)return null;return{t:s.start,v:d.reduce((a,t)=>a+(t.reps||0),0),kg:Math.max(...d.map(t=>t.kg||0))}}).filter(Boolean).slice(-6);const mx=Math.max(...hist.map(h=>h.v),1);
  return`<div class="card"><b style="font-family:var(--d);font-size:20px">${esc(ex.n)}</b><div class="mut small">Miglior serie: ${esc(setTxt(ex,bestSet(x)))}</div><div class="bars" style="margin-top:8px">${hist.map(h=>`<div class="r"><span class="mut">${dlabel(h.t)}</span><i style="width:${h.v/mx*100}%"></i><span>${h.v}</span></div>`).join("")}</div><div class="mut small">ripetizioni totali per seduta</div></div>`}).join("")}</div></section>`:""}</div>`}
function bestSet(x){let b=null,bv=-1;S.sessions.forEach(s=>(s.items||[]).filter(i=>i.x===x).forEach(i=>i.sets.filter(t=>t.done).forEach(t=>{const v=(t.kg||0)*100+(t.reps||0);if(v>bv){bv=v;b=t}})));return b}
function vProfilo(){const st=S.settings;
 return`<div class="wrap"><section class="sec"><h2>Impostazioni</h2><div class="card"><ul style="margin:0;padding-left:18px"><li>3 allenamenti a settimana a rotazione A-B (A-B-A, poi B-A-B) e 2 camminate.</li><li>Modalità ripresa: niente bilanciere, pesi da terra, trazioni, torsioni del busto, piegamenti in avanti a gambe tese.</li><li>Ogni seduta: riscaldamento all'inizio e pavimento pelvico alla fine.</li></ul></div>
 <div class="sw"><label for="s1"><b>Sono in ripresa dalla schiena</b><br><span class="mut small">Blocca carichi, trazioni e torsioni</span></label><input type="checkbox" id="s1" data-set="ripresa" ${st.ripresa?"checked":""}></div>
 <div class="sw"><label for="s2"><b>Voce guida</b><br><span class="mut small">Dice esercizio, recupero, 3-2-1. Funziona anche a schermo spento se lasci la pagina aperta</span></label><input type="checkbox" id="s2" data-set="voce" ${st.voce?"checked":""}></div>
 <div class="sw"><label for="s3"><b>Bip</b><br><span class="mut small">Acuto = via, grave = stop o rilascia</span></label><input type="checkbox" id="s3" data-set="bip" ${st.bip?"checked":""}></div>
 <button class="big alt" id="tv" style="margin-top:10px">Prova la voce</button>
 <p class="mut small">${db?"Le sedute sono salvate nel tuo account e le ritrovi da telefono e computer.":"Le sedute restano su questo dispositivo."}</p></section></div>`}
render();if(W)openWO();
}
</script>
</body>
</html>
