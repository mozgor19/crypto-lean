"use strict";

const {weeks}=globalThis.CRYPTO_LEAN;
const studyCopy={
  nav:["Konular","Topics"],
  title:["Haftalık çalışma konuları","Weekly study topics"],
  intro:[
    "Week föylerinin ilk sayfasındaki “Learn These Topics Really Well” başlıkları. Her hafta için tanımlar, ispat fikri ve ilgili Lean kayıtları.",
    "The “Learn These Topics Really Well” topics from page 1 of each worksheet, with definitions, proof ideas, and related Lean records.",
  ],
  source:["Kaynak föy","Worksheet"],
  page:["PDF s. 1","PDF p. 1"],
  scope:["İlgili envanter kayıtları","Related inventory entries"],
  statusNote:["Her durum etiketi yanındaki sonucun Lean kapsamını gösterir.","Each status describes the Lean coverage of the result beside it."],
  missingReading:[
    "Föyün önerdiği MC kitabı yerel arşivde bulunmuyor. Buradaki anlatım, föydeki konu listesini ve eldeki grup ve eliptik eğri kaynaklarını kullanıyor.",
    "The assigned MC book is unavailable in the local archive. These notes use the worksheet’s topic list and the available group and elliptic-curve references.",
  ],
  studyOnly:["Kavramsal anlatım","Concept notes"],
  week:["Hafta","Week"],
};
const studyWord=(key,lang=state.lang)=>studyCopy[key][lang==="tr"?0:1];
const studyWeekLabel=(id,lang=state.lang)=>studyWord("week",lang)+" "+id.replace(/^0/,"").replace(/-0?/,"–");
const rowsById=new Map(globalThis.CRYPTO_LEAN.inventory.map(row=>[row.id,row]));

function weeklyText(lang,id="") {
  const entries=id && weeks[id] ? [[id,weeks[id]]] : Object.entries(weeks);
  return [studyWord("title",lang),studyWord("intro",lang),...entries.flatMap(([key,week])=>[
    studyWeekLabel(key,lang)+" · "+week[lang],studyWord("source",lang)+" · "+week.file+" · "+studyWord("page",lang),
    ...week.topics.flatMap(topic=>[topic.title[lang],mathProsePlain(topic.note[lang]),
      topic.refs.map(ref=>ref+" "+rowsById.get(ref)[lang]+" · "+strings[lang][rowsById.get(ref).status]).join("\n")].filter(Boolean)),
  ])].join("\n\n");
}
function topicsView(id) {
  const entries=Object.entries(weeks);
  if (id && !weeks[id]) return missing();
  if (!id) {
    return '<header class="page-head"><h1>'+studyWord("title")+'</h1><p>'+studyWord("intro")+'</p></header>'+
      '<div class="directory proof-grid">'+entries.map(([key,week])=>
        '<a class="directory-card" href="'+route("topics",key)+'"><span class="folder-marker">'+studyWeekLabel(key)+
        '</span><h3>'+esc(week[state.lang])+'</h3></a>').join("")+'</div>';
  }
  const week=weeks[id];
  const index=entries.findIndex(([key])=>key===id);
  const neighbor=i=>{
    const entry=entries[index+i];
    return entry ? '<a href="'+route("topics",entry[0])+'">'+studyWeekLabel(entry[0])+' · '+esc(entry[1][state.lang])+'</a>' : '<span></span>';
  };
  return '<header class="page-head"><div class="crumbs"><a href="'+route("topics")+'">'+studyWord("title")+'</a><span>/</span><span>'+studyWeekLabel(id)+
    '</span></div><h1>'+esc(week[state.lang])+'</h1><p>'+studyWord("source")+' · '+esc(week.file)+' · '+studyWord("page")+'</p></header>'+
    '<p class="inventory-notes">'+studyWord(id==="14" ? "missingReading" : "statusNote")+'</p>'+
    '<div class="topic-lessons">'+week.topics.map(topic=>
      '<article class="reading reading-body"><h2>'+esc(topic.title[state.lang])+'</h2><p>'+prose(topic.note[state.lang])+'</p>'+
      (topic.refs.length ? '<details class="topic-refs"><summary>'+studyWord("scope")+'</summary><ul>'+
        topic.refs.map(ref=>{
          const row=rowsById.get(ref);
          return '<li><a href="'+route("inventory",ref)+'"><code>'+esc(ref)+'</code> '+esc(row[state.lang])+'</a> '+badge(row.status)+'</li>';
        }).join("")+'</ul></details>' : '<p class="topic-scope">'+studyWord("studyOnly")+'</p>')+'</article>'
    ).join("")+'</div><nav class="pager">'+neighbor(-1)+neighbor(1)+'</nav>';
}
