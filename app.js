"use strict";

const {proofs, inventory, groups, masters} = globalThis.CRYPTO_LEAN;
const byId = new Map(proofs.map(p => [p.id, p]));
const groupIds = Object.keys(groups).sort((a,b) => Number(a)-Number(b));
const byGroup = new Map(groupIds.map(id => [id, proofs.filter(p => p.group === id)]));
const statusKeys = ["verified", "partial", "open", "assumption"];
const strings = {
  tr: {
    library:"Kütüphane", inventory:"Envanter", chapters:"Ders klasörleri", advanced:"Terminal", close:"Kapat",
    search:"İspat, konu veya teorem ara…", nothing:"Eşleşme bulunamadı.", allResults:"Tüm sonuçlar",
    intro:"Kriptografi ispatları, ", introAccent:"Lean ile.", description:"COMP 443 sonuçlarını kaynakları, matematiksel açıklamaları ve Lean hedefleriyle birlikte keşfet.",
    start:"İlk ispatı aç", collected:"Toplu PDF", proofs:"ispat modülü", records:"envanter kaydı", traces:"Lean adım görünümü",
    featured:"Öne çıkan ispatlar", module:"modül", proof:"İspat", skip:"İçeriğe geç", nav:"Ana gezinme",
    course:"Modern Kriptografi",
    steps:"Lean adımları", sourceCode:"Kaynak kod", sources:"Kaynaklar", files:"Dosyalar",
    run:"Çalıştır",
    verifiedModule:"Lean ile doğrulandı", dependencies:"Bağımlılıklar", axioms:"Aksiyomlar", axiomNone:"Aksiyom yok",
    previous:"Önceki", next:"Sonraki", before:"Önceki hedefler", after:"Sonraki hedefler",
    line:"satır", noGoals:"Açık hedef yok.", chooseTheorem:"Bildirim seç", copy:"Kodu kopyala", copied:"Kopyalandı",
    inventoryDesc:"Ders kaynaklarındaki iddialar, Lean kapsamı ve açık işler.",
    inventoryNote:"«Kısmi» kayıt en az bir doğrulanmış alt sonuç içerir. Kaynak işaretleri: K kitap, S slayt/çözüm, Ö özet, Y kaynakta ispat yok, H alıştırma, A varsayım.",
    verified:"Doğrulandı", partial:"Kısmi", open:"Açık", assumption:"Varsayım",
    all:"Tüm durumlar", allGroups:"Tüm dersler", id:"Kod", claim:"İddia", source:"Kaynak", state:"Lean durumu",
    searchInventory:"Envanterde filtrele…", sourceCoverage:"Kaynak kapsamı",
    missingDecks:"Lecture 05, 07, 08, 10, 11, 12 ve 14 için ayrı slayt dosyası bulunamadı. Envanter, ilişkili haftalık föyleri ve kitap referanslarını kullanır. Week14’ün önerdiği MC kitabı yerel arşivde yok.", results:"sonuç", missing:"Bu sayfa bulunamadı.",
    footer:"Bağımsız çalışma materyali • COMP 443", filtered:"Filtrelenen envanter",
    keyCount:"Teorem ve açıklamaları incele", proofLinks:"İlgili ispatlar",
  },
  en: {
    library:"Library", inventory:"Inventory", chapters:"Lecture folders", advanced:"Terminal", close:"Close",
    search:"Search proofs, topics, or theorem names…", nothing:"No matches.", allResults:"All results",
    intro:"Cryptography proofs, ", introAccent:"in Lean.", description:"Explore COMP 443 results alongside their sources, mathematical explanations, and Lean goals.",
    start:"Open the first proof", collected:"Collected PDF", proofs:"proof modules", records:"inventory entries", traces:"Lean step views",
    featured:"Featured proofs", module:"modules", proof:"Proof", skip:"Skip to content", nav:"Main navigation",
    course:"Modern Cryptography",
    steps:"Lean steps", sourceCode:"Source code", sources:"Sources", files:"Files",
    run:"Run",
    verifiedModule:"Verified with Lean", dependencies:"Dependencies", axioms:"Axioms", axiomNone:"No axioms",
    previous:"Previous", next:"Next", before:"Goals before", after:"Goals after",
    line:"line", noGoals:"No open goals.", chooseTheorem:"Select a declaration", copy:"Copy code", copied:"Copied",
    inventoryDesc:"Course claims, Lean coverage, and outstanding work.",
    inventoryNote:"A partial entry has at least one verified sub-result. Source markers: K book, S slides/solutions, Ö sketch, Y no source proof found, H exercise, A assumption.",
    verified:"Verified", partial:"Partial", open:"Open", assumption:"Assumption",
    all:"All statuses", allGroups:"All lectures", id:"ID", claim:"Claim", source:"Source", state:"Lean status",
    searchInventory:"Filter the inventory…", sourceCoverage:"Source coverage",
    missingDecks:"Separate slide decks for Lectures 05, 07, 08, 10, 11, 12 and 14 were unavailable. This inventory uses the relevant worksheets and book references. The MC book cited in Week 14 is unavailable in the local archive.", results:"results", missing:"This page could not be found.",
    footer:"Independent study material • COMP 443", filtered:"Filtered inventory",
    keyCount:"Browse theorems and explanations", proofLinks:"Related proofs",
  },
};

const state = { lang:"tr", page:"home", id:"", tab:"explanation", theorem:0, step:0, status:"all", groupFilter:"all", filter:"" };
const $ = selector => document.querySelector(selector);
const t = key => strings[state.lang][key];
const esc = value => String(value).replace(/[&<>"']/g, c => ({"&":"&amp;","<":"&lt;",">":"&gt;",'"':"&quot;","'":"&#39;"})[c]);
const groupTitle = (group, lang=state.lang) => groups[group][lang === "tr" ? 0 : 1];
const title = proof => proof.locale[state.lang].title.replaceAll("--", "–");
const route = (page="home", id="", lang=state.lang) =>
  `#${lang}${page === "home" ? "" : "/" + page}${id ? "/" + id.split("/").map(encodeURIComponent).join("/") : ""}`;
const folder = id => `Lecture${id}`;
const fileLink = (proof, file) => `library/${proof.id}/${file}`;
const badge = key => `<span class="status ${key}"><i></i>${esc(t(key))}</span>`;
const localizedName = (type,lang=state.lang) => `${type === "lean" ? "Proof" : "Report"}_${lang}.${type}`;

function normalize(value) {
  return String(value).toLocaleLowerCase("tr").normalize("NFD").replace(/\p{M}/gu, "").replaceAll("ı","i");
}
function includes(value, query) {
  const text = normalize(value);
  return normalize(query).trim().split(/\s+/).every(word => text.includes(word));
}
function search(query) {
  if (!query.trim()) return [];
  const matchingProofs = proofs.filter(p => includes([
    p.id, p.key, p.locale.tr.title, p.locale.en.title,
    p.theorems.map(th => th.name).join(" "), p.locale[state.lang].sections[0],
  ].join(" "), query)).map(p => ({label:title(p), key:p.key, url:route("proof",p.id)}));
  const matchingInventory = inventory.filter(row => includes([row.id,row.tr,row.en,row.source].join(" "), query))
    .map(row => ({label:row[state.lang],key:row.id,url:route("inventory",row.id)}));
  const matchingTopics = Object.entries(weeks).flatMap(([id,week])=>week.topics.filter(topic=>
    includes(Object.values(topic.title).join(" "),query)).map(topic=>({label:topic.title[state.lang],key:studyWeekLabel(id),url:route("topics",id)})));
  return [...matchingProofs, ...matchingInventory, ...matchingTopics];
}

function parseLocation() {
  let segments;
  try { segments = location.hash.slice(1).split("/").map(decodeURIComponent); }
  catch { segments = ["tr","missing"]; }
  const [lang, page, ...id] = segments;
  state.lang = lang === "en" ? "en" : "tr";
  state.page = page || "home";
  state.id = id.join("/");
}
function showMath(root) {
  if (!globalThis.renderMathInElement) return;
  globalThis.renderMathInElement(root, {delimiters:[{left:"\\(",right:"\\)",display:false},{left:"\\[",right:"\\]",display:true}], throwOnError:false});
}
function prose(text) {
  return esc(text).replace(/\\(?:lean|texttt)\{([^{}]+)\}/g, "<code>$1</code>")
    .replaceAll("--","–").replaceAll("~"," ");
}

function renderFrame() {
  document.documentElement.lang = state.lang;
  $("#brand-link").href = route();
  $("#skip").textContent = t("skip");
  $("#top-nav").setAttribute("aria-label", t("nav"));
  $("#top-nav").innerHTML = ["library","topics","inventory","guide"].map(key => {
    const on = key === (["topics","inventory","guide"].includes(state.page) ? state.page : "library");
    const text = key === "guide" ? learn("guide") : key === "topics" ? studyWord("nav") : t(key);
    return `<a href="${route(key === "library" ? "home" : key)}" ${on ? 'class="active" aria-current="page"' : ""}>${text}</a>`;
  }).join("");
  $("#languages").innerHTML = ["tr","en"].map(lang =>
    `<a href="${route(state.page,state.id,lang)}" lang="${lang}" aria-label="${lang === "tr" ? "Türkçe" : "English"}" ${state.lang===lang?'aria-current="true"':""}>${lang.toUpperCase()}</a>`
  ).join("");
  const openGroup = state.page === "group" ? state.id : byId.get(state.id)?.group;
  $("#sidebar").innerHTML = `<p class="side-heading">${t("chapters")}</p><ul class="side-list">${
    groupIds.map(group => {
      const active = openGroup === group;
      const children = active ? byGroup.get(group).map(p =>
        `<li><a class="side-sub ${state.id===p.id?"active":""}" href="${route("proof",p.id)}">${esc(title(p))}</a></li>`).join("") : "";
      return `<li><a class="side-link ${active?"active":""}" href="${route("group",group)}"><span class="folder-no">[${group}]</span><span>${esc(groupTitle(group))}</span></a></li>${children}`;
    }).join("")
  }</ul><div class="side-foot">${t("footer")}<br><a href="${masters[state.lang]}" target="_blank" rel="noopener">${t("collected")}</a></div>`;
}

function bindSearch() {
  $("#search-shell").innerHTML = `<form class="search-form" id="search-form" role="search">
    <span class="search-prompt" aria-hidden="true">›_</span>
    <input type="search" id="site-search" aria-label="${t("search")}" placeholder="${t("search")}" autocomplete="off">
    <kbd aria-hidden="true">/</kbd>
    <button type="button" id="advanced" class="terminal-toggle" aria-expanded="${terminalState.open}" aria-controls="terminal">${t("advanced")} <span aria-hidden="true">›_</span></button>
    </form><div id="search-results" class="search-results" hidden></div>`;
  const input = $("#site-search");
  input.addEventListener("input", () => {
    const matches = search(input.value);
    const pane = $("#search-results");
    pane.hidden = !input.value.trim();
    pane.innerHTML = matches.length ? matches.slice(0,12).map(match =>
      `<a href="${match.url}"><code>${esc(match.key)}</code>${esc(match.label)}</a>`).join("") +
      `<a href="${route("search",input.value.trim())}">${t("allResults")} · ${matches.length}</a>` : `<p>${t("nothing")}</p>`;
  });
  $("#search-form").addEventListener("submit", event => {
    event.preventDefault();
    const first = $("#search-results a");
    if (first) { location.hash = first.hash; $("#search-results").hidden = true; }
  });
  $("#advanced").addEventListener("click", () => setTerminal(!terminalState.open));
}

function proofCard(p) {
  return `<a class="proof-card" href="${route("proof",p.id)}"><code>${esc(p.key)}</code><h3>${esc(title(p))}</h3><p>${esc(p.theorems.slice(0,2).map(th=>th.name).join(" · "))}</p></a>`;
}
function home() {
  const traceCount = proofs.filter(p=>p.theorems.some(th=>th.steps.length)).length;
  const cards = groupIds.map(id =>
    `<a class="directory-card" href="${route("group",id)}"><span class="folder-marker">${esc(groups[id][2])}</span><h3>${esc(groupTitle(id))}</h3><p>${byGroup.get(id).length} ${t("module")}</p></a>`).join("");
  return `<section class="hero"><div class="hero-body">
    <p class="eyebrow">COMP 443 / ${t("course")}</p>
    <h1>${t("intro")}<span>${t("introAccent")}</span></h1>
    <p class="desc">${t("description")}</p>
    <div class="actions"><a class="button-primary" href="${route("proof",proofs[0].id)}">${t("start")}</a><a class="button-secondary" href="${masters[state.lang]}" target="_blank" rel="noopener">${t("collected")}</a></div>
    </div><div class="hero-art" aria-hidden="true"><span class="rings"></span><span class="lock"></span><span class="art-eq">m ⊕ k = c</span><span class="art-eq bottom">⊢ Dₖ(Eₖ(m)) = m</span></div></section>
    <div class="summary"><div><strong>${proofs.length}</strong><span>${t("proofs")}</span></div><div><strong>${inventory.length}</strong><span>${t("records")}</span></div><div><strong>${traceCount}</strong><span>${t("traces")}</span></div></div>
    <section><div class="section-top"><h2>${t("chapters")}</h2><a href="${route("inventory")}">${t("inventory")}</a></div><div class="directory">${cards}</div></section>
    <section class="recent"><div class="section-top"><h2>${t("featured")}</h2></div><div class="directory proof-grid">${
      ["Lecture02/Shannon","Lecture04/MerkleDamgard","Lecture09/ElGamalIndirgeme","Lecture13/OracleTabloSayimi"].map(id=>proofCard(byId.get(id))).join("")
    }</div></section>`;
}
function breadcrumbs(group) {
  return `<div class="crumbs"><a href="${route()}">${t("library")}</a><span>/</span>${group ? `<a href="${route("group",group)}">${state.lang==="tr"?"Ders"+group:folder(group)}</a>` : ""}</div>`;
}
function groupView() {
  if (!byGroup.has(state.id)) return missing();
  const modules = byGroup.get(state.id);
  return `<header class="page-head">${breadcrumbs(state.id)}<h1>${esc(groupTitle(state.id))}</h1><p>${modules.length} ${t("proofs")} · ${t("keyCount")}</p></header>
    <div class="directory proof-grid">${modules.map(proofCard).join("")}</div>`;
}
function missing() {
  return `<h1>${t("missing")}</h1><a class="button-secondary" href="${route()}">${t("library")}</a>`;
}

function reader(proof) {
  const tabs = [["explanation","proof"],["steps","steps"],["code","sourceCode"]];
  const i = proofs.indexOf(proof);
  const page = proof.locale[state.lang];
  return `<header class="page-head proof-head">${breadcrumbs(proof.group)}<h1>${esc(title(proof))}</h1>
    <div class="crumbs"><span>${esc(proof.key)}</span><span>/</span><span>${esc(proof.aliases[state.lang])}</span></div></header>
    <div class="proof-layout"><article class="reading">
      <div class="tabs" role="tablist" aria-label="${t("proof")}">${tabs.map(([id,key]) =>
        `<button id="tab-${id}" role="tab" type="button" data-tab="${id}" aria-controls="reading-body" aria-selected="${state.tab===id}" tabindex="${state.tab===id?0:-1}">${t(key)}</button>`
      ).join("")}</div>
      <div class="reading-body" id="reading-body" role="tabpanel" aria-labelledby="tab-${state.tab}"></div>
    </article><aside class="proof-meta">
      <span class="status verified"><i></i>${t("verifiedModule")}</span>
      <section><h2>${t("files")}</h2><ul>${["pdf","tex","lean"].map(type=>{
        const name = localizedName(type);
        return `<li><a href="${fileLink(proof,name)}" ${type === "pdf" ? 'target="_blank" rel="noopener"' : "download"}>${name}</a></li>`;
      }).join("")}</ul></section>
      <section><h2>${t("sources")}</h2><p>${prose(page.source)}</p></section>
      <section><h2>${t("dependencies")}</h2><ul>${proof.imports.map(module=>{
        const linked = module.match(/^CryptoLean\.(Lecture\d+)\.([^.]+)\.Proof$/);
        return `<li>${linked ? `<a href="${route("proof",linked[1]+"/"+linked[2])}"><code>${esc(module)}</code></a>` : `<code>${esc(module)}</code>`}</li>`;
      }).join("")}</ul></section>
      <section><h2>${t("axioms")}</h2><ul class="axiom-list">${Object.entries(proof.axioms).map(([name,ax])=>
        `<li><code>${esc(name)}</code>${esc(ax.length ? ax.join(", ") : t("axiomNone"))}</li>`).join("")}</ul></section>
    </aside></div><nav class="pager">
    ${i > 0 ? `<a href="${route("proof",proofs[i-1].id)}">${t("previous")} · ${esc(title(proofs[i-1]))}</a>` : "<span></span>"}
    ${i+1 < proofs.length ? `<a href="${route("proof",proofs[i+1].id)}">${t("next")} · ${esc(title(proofs[i+1]))}</a>` : ""}
    </nav>`;
}

function codePanel(source, selected=0, firstLine=1) {
  let comment = false;
  const color = line => {
    const tokens = /\/-|-\/|--.*$|#[a-z]+|[\p{L}_][\p{L}\p{N}_']*|\d[\d_]*/gu;
    let result = "", offset = 0;
    const span = (value, className) => `<span class="${className}">${esc(value)}</span>`;
    for (const match of line.matchAll(tokens)) {
      const token = match[0];
      const between = line.slice(offset, match.index);
      result += comment ? span(between,"lean-comment") : esc(between);
      if (token === "/-") comment = true;
      if (comment || token.startsWith("--")) result += span(token,"lean-comment");
      else if (/^(?:import|namespace|section|end|variable|private|theorem|lemma|def|example|by|with|match|where|fun|let|have|show|in)$/.test(token) || token.startsWith("#")) {
        result += span(token,"lean-keyword");
      } else if (Object.hasOwn(tacticExplanations,token)) result += span(token,"lean-tactic");
      else if (/^\d/.test(token)) result += span(token,"lean-number");
      else result += esc(token);
      if (token === "-/") comment = false;
      offset = match.index + token.length;
    }
    const tail = line.slice(offset);
    return result + (comment ? span(tail,"lean-comment") : esc(tail));
  };
  return `<pre class="code-panel" tabindex="0"><code>${source.trimEnd().split("\n").map((line,i) =>
    `<span class="code-row${i+firstLine===selected?" selected":""}"><span class="line-no" aria-hidden="true">${i+firstLine}</span><span class="code-text">${color(line)}</span></span>`
  ).join("")}</code></pre>`;
}
function renderReading(proof) {
  const body = $("#reading-body");
  body.setAttribute("aria-labelledby", "tab-" + state.tab);
  for (const tab of document.querySelectorAll("[data-tab]")) {
    tab.setAttribute("aria-selected", tab.dataset.tab === state.tab);
    tab.tabIndex = tab.dataset.tab === state.tab ? 0 : -1;
  }
  if (state.tab === "explanation") {
    body.innerHTML = proofExplanation(proof);
    showMath(body);
    $("#read-lean").addEventListener("click",()=>$("#tab-steps").click());
    return;
  }
  if (state.tab === "code") {
    body.innerHTML = '<div class="step-controls"><button class="button-primary" type="button" data-run-lean="module">'+
      learn("checkModule")+'</button><button class="small-button" id="copy-source">'+t("copy")+
      '</button></div><div class="lean-output" aria-live="polite" hidden></div>'+codePanel(proof.source[state.lang]);
    $("#copy-source").addEventListener("click", async event => {
      try { await navigator.clipboard.writeText(proof.source[state.lang]); event.target.textContent = t("copied"); }
      catch { window.getSelection()?.selectAllChildren(body.querySelector(".code-panel code")); }
    });
    proofRunner(body,proof);
    return;
  }
  renderLeanSteps(body,proof);
}

function bindReader(proof) {
  for (const tab of document.querySelectorAll("[data-tab]")) {
    tab.addEventListener("click", () => {
      state.tab = tab.dataset.tab;
      renderReading(proof);
      tab.focus({preventScroll:true});
      if (terminalState.open && terminalState.pinned && matchMedia("(max-width: 560px)").matches) {
        $("#reading-body").scrollIntoView({block:"start",behavior:"instant"});
      }
    });
    tab.addEventListener("keydown", event => {
      if (!["ArrowLeft","ArrowRight"].includes(event.key)) return;
      const tabs = Array.from(document.querySelectorAll("[data-tab]"));
      const offset = event.key === "ArrowLeft" ? -1 : 1;
      event.preventDefault();
      tabs[(tabs.indexOf(tab)+offset+tabs.length)%tabs.length].click();
    });
  }
  renderReading(proof);
}

function searchView() {
  const matches=search(state.id);
  return '<header class="page-head">' + breadcrumbs() + '<h1>' + t("allResults") + '</h1><p>' +
    esc(state.id) + ' · ' + matches.length + ' ' + t("results") + '</p></header>' +
    '<div class="directory proof-grid">' + (matches.length
      ? matches.map(match => '<a class="proof-card" href="' + match.url + '"><code>' +
          esc(match.key) + '</code><h3>' + esc(match.label) + '</h3></a>').join("")
      : '<p class="empty">' + t("nothing") + '</p>') + '</div>';
}
function inventoryView() {
  return `<header class="page-head"><p class="eyebrow">COMP 443</p><h1>${t("inventory")}</h1><p>${t("inventoryDesc")}</p></header>
    <p class="inventory-notes">${t("inventoryNote")}</p><details class="source-coverage"><summary>${t("sourceCoverage")}</summary><p>${t("missingDecks")}</p></details>
    <div class="inventory-tools"><input id="inventory-search" type="search" placeholder="${t("searchInventory")}" aria-label="${t("searchInventory")}" value="${esc(state.filter)}">
    <select id="inventory-group" class="select" aria-label="${t("chapters")}"><option value="all">${t("allGroups")}</option>${groupIds.map(id=>'<option value="'+id+'" '+(state.groupFilter===id?'selected':'')+'>'+folder(id)+'</option>').join("")}</select>
    <select id="inventory-status" class="select" aria-label="${t("state")}">${["all",...statusKeys].map(key=>`<option value="${key}" ${state.status===key?"selected":""}>${t(key)}</option>`).join("")}</select></div>
    <p id="inventory-count" class="inventory-notes" aria-live="polite"></p>
    <div class="table-wrap"><table class="inventory-table"><thead><tr>${["id","claim","source","state"].map(k=>`<th scope="col">${t(k)}</th>`).join("")}</tr></thead><tbody id="inventory-rows"></tbody></table></div>`;
}
function bindInventory() {
  const redraw = () => {
    const selected = inventory.filter(row => (state.status==="all" || row.status===state.status)
      && (state.groupFilter==="all" || row.id.slice(1,3)===state.groupFilter)
      && includes([row.id,row.tr,row.en,row.source,row.sourceEn].join(" "),state.filter));
    $("#inventory-count").textContent = `${selected.length} / ${inventory.length} ${t("results")}`;
    $("#inventory-rows").innerHTML = selected.length ? selected.map(row=>
      `<tr id="inventory-${row.id}"><td>${esc(row.id)}</td><td>${esc(row[state.lang])}</td>
      <td>${esc(state.lang==="tr"?row.source:row.sourceEn)}</td><td>${badge(row.status)}${row.proofs.map(id=>
        `<a href="${route("proof",id)}">${esc(title(byId.get(id)))}</a>`).join("")}</td></tr>`).join("")
      : `<tr><td colspan="4" class="empty">${t("nothing")}</td></tr>`;
  };
  $("#inventory-search").addEventListener("input", event=>{state.filter=event.target.value;redraw();});
  $("#inventory-group").addEventListener("change", event=>{state.groupFilter=event.target.value;redraw();});
  $("#inventory-status").addEventListener("change", event=>{state.status=event.target.value;redraw();});
  redraw();
  if (state.id) document.getElementById("inventory-"+state.id)?.scrollIntoView({block:"center", behavior:"instant"});
}

function render() {
  const oldPage = state.page;
  const oldId = state.id;
  parseLocation();
  const proof = byId.get(state.id);
  if (oldPage !== state.page || oldId !== state.id) {
    state.tab = "explanation"; state.theorem = 0; state.step = 0;
    state.filter = ""; state.status = "all"; state.groupFilter = "all";
  }
  renderFrame();
  bindSearch();
  const view = $("#view");
  if (state.page === "proof" && proof) {view.innerHTML=reader(proof);bindReader(proof);}
  else if (state.page === "group") view.innerHTML=groupView();
  else if (state.page === "search") view.innerHTML=searchView();
  else if (state.page === "inventory") {view.innerHTML=inventoryView();bindInventory();}
  else if (state.page === "guide") view.innerHTML=guideView();
  else if (state.page === "topics") {view.innerHTML=topicsView(state.id);showMath(view);}
  else if (state.page === "home") view.innerHTML=home();
  else view.innerHTML=missing();
  document.title = `${proof && state.page==="proof" ? title(proof) : state.page==="inventory" ? t("inventory") : state.page==="guide" ? learn("guide") : state.page==="topics" ? studyWord("title") : "COMP 443"} · CryptoLean`;
  if (!$("#terminal-form")) bindTerminal();
  refreshTerminalChrome();
}

document.addEventListener("click",event=>{
  if (!event.target.closest("#search-shell") && $("#search-results")) $("#search-results").hidden=true;
});
document.addEventListener("keydown",event=>{
  if (event.key==="Escape" && !terminalDialog.open) {
    if (!$("#search-results").hidden) $("#search-results").hidden=true;
    else if (terminalState.open) setTerminal(false);
  }
  if (event.key==="/" && !event.ctrlKey && !event.metaKey && !event.target.closest("input,textarea,select")) {
    event.preventDefault();$("#site-search").focus();
  }
  if (event.key==="ArrowDown" && event.target.id==="site-search" && !$("#search-results").hidden) {
    const first=$("#search-results a");
    if (first) {event.preventDefault();first.focus();}
  }
});
$("#skip").addEventListener("click",event=>{event.preventDefault();$("#main-content").focus();});
window.addEventListener("hashchange",()=>{
  render();
  if (!(state.page==="inventory" && state.id)) {
    const options = {top:0,behavior:"instant"};
    window.scrollTo(options);
    $(".layout").scrollTo(options);
  }
});
render();

const topbar = $(".topbar");
if (globalThis.ResizeObserver) {
  const headerObserver = new ResizeObserver(()=>{
    document.documentElement.style.setProperty("--topbar-height",Math.ceil(topbar.getBoundingClientRect().height)+"px");
  });
  headerObserver.observe(topbar);
}
