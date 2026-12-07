"use strict";

const terminalWords = {
  title:["Kütüphane terminali","Library terminal"], pin:["Sabitle","Pin"], unpin:["Sabitlemeyi kaldır","Unpin"],
  basics:["Temel komutlar","Basic commands"], hint:["Tab ile tamamla, ↑ ve ↓ ile geçmişte gezin. Tüm komutlar için help yaz.","Press Tab to complete and ↑ or ↓ for history. Type help for all commands."],
  command:["Komut yaz…","Enter a command…"], unknown:["Bilinmeyen komut","Unknown command"],
  notFound:["Yol bulunamadı","Path not found"], notDir:["Bir klasör seç.","Choose a directory."],
  fileOnly:["Bir metin dosyası veya borudan gelen çıktı seç.","Choose a text file or provide input through a pipe."],
  leanOnly:["Bir ispat klasörü veya Lean dosyası seç.","Choose a proof directory or Lean file."],
  noPipe:["Bu komut boru hattında kullanılamaz","This command cannot be used in a pipeline"],
  incomplete:["Komutu, tırnağı veya boru hattını tamamla.","Complete the command, quote, or pipeline."],
  noServer:["Bu işlem için siteyi WSL’de python3 scripts/serve_site.py ile aç.","Start the site in WSL with python3 scripts/serve_site.py to use this action."],
  busy:["Yerel sunucu meşgul. Biraz sonra tekrar dene.","The local server is busy. Try again shortly."],
  timeout:["Lean çalıştırması zaman sınırını aştı.","Lean exceeded the time limit."],
  stale:["Lean kaynağı değişmiş. Siteyi yeniden derle ve sunucuyu yeniden başlat.","The Lean source changed. Rebuild the site and restart the server."],
  pdfDependency:["PDF üretimi için WSL’de ReportLab gerekli.","PDF generation requires ReportLab in WSL."],
  localError:["Yerel araç çalıştırılamadı.","The local tool could not run."],
  request:["İstek işlenemedi.","The request could not be processed."], origin:["Yerel site adresini kullan.","Use the local site address."],
  folder:["klasör","directory"], text:["metin","text"], empty:["Çıktı boş.","The output is empty."],
  output:["Terminal çıktısı","Terminal output"], pdfReady:["PDF’yi aç","Open PDF"], download:["PDF’yi indir","Download PDF"],
  done:["Lean denetimi tamamlandı.","Lean finished checking the proof."],
  guideFile:["LeanKilavuzu.txt","LeanGuide.txt"], inventoryFile:["Envanter.txt","Inventory.txt"],
  topicsFile:["HaftalikKonular.txt","WeeklyTopics.txt"],
  mathFile:["MatematikselIspat.txt","MathematicalProof.txt"], walkthroughFile:["LeanAdimlari.txt","LeanWalkthrough.txt"],
  masterFile:["TopluRapor.pdf","CollectedReport.pdf"],
};
const tt = (key,lang=state.lang) => terminalWords[key][lang === "tr" ? 0 : 1];
const commands = {
  help:["help [command]","Komutları ve kullanımını göster.","Show commands and their usage."],
  ls:["ls [-l] [path]","Klasörü listele. -l dosya türünü de gösterir.","List entries. Use -l to include file types."],
  cd:["cd [path]","Klasör değiştir. cd - önceki klasöre döner.","Change directories. cd - returns to the previous directory."],
  pwd:["pwd","Bulunduğun klasörün yolunu göster.","Show the current directory."],
  open:["open [path]","Sayfa veya dosyayı aç.","Open a page or file."],
  cat:["cat <file> [file…]","Metin dosyalarını yazdır.","Print text files."],
  less:["less [file]","Metni ayrı bir okuma penceresinde aç.","Open text in a separate reader."],
  find:["find <query>","İspat ve envanter kayıtlarında ara.","Search proofs and inventory entries."],
  grep:["grep [-in] <text> [file]","Satırları süz. -i harf büyüklüğünü yoksayar, -n satır numarası ekler.","Filter lines. Use -i to ignore case and -n for line numbers."],
  head:["head [-n count] [file]","İlk satırları göster.","Show the first lines."],
  tail:["tail [-n count] [file]","Son satırları göster.","Show the last lines."],
  wc:["wc [-lwm] [file]","Satır, sözcük ve karakter say.","Count lines, words, and characters."],
  sort:["sort [-r] [file]","Satırları sırala. -r sıralamayı ters çevirir.","Sort lines. Use -r to reverse the order."],
  uniq:["uniq [-c] [file]","Ardışık tekrarları birleştir. -c tekrar sayısını gösterir.","Merge consecutive duplicates. Use -c to count occurrences."],
  tree:["tree [-L depth] [path]","Klasör ağacını göster.","Show the directory tree."],
  file:["file <path> [path…]","Dosya veya klasör türünü göster.","Identify file or directory types."],
  stat:["stat <path>","Yolu, türü ve metin boyutunu göster.","Show the path, type, and text size."],
  realpath:["realpath <path>","Geçerli dildeki mutlak yolu göster.","Show the absolute path in the current language."],
  basename:["basename <path>","Yolun son bileşenini göster.","Show the final component of a path."],
  dirname:["dirname <path>","Üst klasör yolunu göster.","Show the parent directory."],
  echo:["echo <text>","Verilen metni yazdır.","Print the supplied text."],
  history:["history","Bu oturumdaki komutları göster.","Show the session’s command history."],
  which:["which <command>","Kütüphane komutunu bul.","Look up a library command."],
  man:["man <command>","Komutun kullanımını göster.","Show usage for a command."],
  lean:["lean [path] [declaration]","Lean modülünü veya bildirimi yeniden denetle.","Recheck a Lean module or declaration."],
  pdf:["pdf [path|@page] · pdf -- <command>","PDF aç veya metin ve komut çıktısından yeni PDF üret. @page açık sayfayı seçer.","Open a PDF or generate one from a text file or command output. @page selects the open page."],
  inventory:["inventory","Envanter sayfasını aç.","Open the inventory page."],
  lang:["lang [tr|en]","Sayfa ve terminal dilini göster veya değiştir.","Show or change the page and terminal language."],
  clear:["clear","Terminal çıktısını temizle.","Clear terminal output."],
  pin:["pin [on|off]","Terminali sağa sabitle veya sabitlemeyi kaldır.","Dock the terminal on the right or undock it."],
  exit:["exit","Terminali kapat.","Close the terminal."],
};
const terminalState = {open:true,pinned:true,cwd:null,previous:null,history:[],index:0,draft:"",busy:false};
const sideEffects = new Set(["cd","open","less","pdf","inventory","lang","clear","pin","exit"]);
const terminalDialog = document.createElement("dialog");
let virtualRoot;

function terminalError(key, detail="") {
  return new Error(tt(key) + (detail ? " · " + detail : ""));
}
function terminalHelp(command) {
  if (command && !Object.hasOwn(commands,command)) throw terminalError("unknown",command);
  return (command ? [command] : Object.keys(commands)).map(key=>
    commands[key][0] + "\n  " + commands[key][state.lang==="tr" ? 1 : 2]).join("\n\n");
}
function terminalPreference() {
  try { return JSON.parse(localStorage.getItem("cryptolean-terminal")) ?? {}; }
  catch { return {}; }
}
function saveTerminal() {
  try { localStorage.setItem("cryptolean-terminal",JSON.stringify({open:terminalState.open,pinned:terminalState.pinned})); }
  catch { /* The browser may disable storage for local files. */ }
}
function bindTerminal() {
  initVirtualLibrary();
  const preference = terminalPreference();
  terminalState.cwd = virtualRoot;
  terminalState.open = preference.open ?? matchMedia("(min-width: 1000px)").matches;
  terminalState.pinned = preference.pinned ?? true;
  $("#terminal").innerHTML = '<div class="terminal-head"><strong id="terminal-title"></strong><div class="terminal-actions">'+
    '<button id="terminal-pin" type="button"></button><button id="terminal-close" type="button"></button></div></div>'+
    '<details class="terminal-help" open><summary id="terminal-help-title"></summary><div id="terminal-help-body"></div></details>'+
    '<div class="terminal-log" id="terminal-log" role="log" aria-live="polite" tabindex="0"></div>'+
    '<form class="terminal-form" id="terminal-form"><label id="terminal-prompt" for="command-input"></label>'+
    '<input id="command-input" autocomplete="off" spellcheck="false" autocapitalize="off"><button id="terminal-run" type="submit"></button></form>'+
    '<div class="terminal-completions" id="terminal-completions" hidden></div>';
  terminalDialog.className = "terminal-dialog";
  document.body.append(terminalDialog);
  $("#terminal-pin").addEventListener("click",()=>pinTerminal(!terminalState.pinned));
  $("#terminal-close").addEventListener("click",()=>setTerminal(false));
  $("#terminal-help-body").addEventListener("click",event=>{
    const button = event.target.closest("[data-example]");
    if (!button) return;
    $("#command-input").value = button.dataset.example;
    $("#command-input").focus();
  });
  $("#terminal-form").addEventListener("submit",event=>{
    event.preventDefault();
    const input = $("#command-input"), command = input.value.trim();
    if (!command || terminalState.busy) return;
    terminalState.history.push(command);
    terminalState.index = terminalState.history.length;
    terminalState.draft = "";
    input.value = "";
    clearCompletions();
    executeCommand(command);
  });
  $("#command-input").addEventListener("input",clearCompletions);
  $("#command-input").addEventListener("keydown",event=>{
    if (event.key === "Tab" && !event.shiftKey && completeCommand(event.target)) {
      event.preventDefault();
      return;
    }
    if (event.key === "Escape" && !$("#terminal-completions").hidden) {
      clearCompletions();
      event.stopPropagation();
      return;
    }
    if (!["ArrowUp","ArrowDown"].includes(event.key)) return;
    event.preventDefault();
    clearCompletions();
    const {history,index} = terminalState;
    if (index === history.length) terminalState.draft = event.target.value;
    terminalState.index = Math.max(0,Math.min(history.length,index+(event.key==="ArrowUp" ? -1 : 1)));
    event.target.value = history[terminalState.index] ?? terminalState.draft;
    event.target.setSelectionRange(event.target.value.length,event.target.value.length);
  });
}
function refreshTerminalChrome() {
  const {open,pinned,cwd} = terminalState;
  document.body.classList.toggle("terminal-docked",open && pinned);
  $("#terminal").hidden = !open;
  $("#terminal-title").textContent = ">_ " + tt("title");
  $("#terminal").setAttribute("aria-labelledby","terminal-title");
  $("#terminal-close").textContent = t("close");
  $("#terminal-pin").textContent = tt(pinned ? "unpin" : "pin");
  $("#terminal-pin").setAttribute("aria-pressed",pinned);
  $("#terminal-run").textContent = t("run");
  $("#command-input").placeholder = tt("command");
  $("#command-input").setAttribute("aria-label",tt("command"));
  const prompt = pathLabel(cwd) + " $";
  $("#terminal-prompt").textContent = prompt;
  $("#terminal-prompt").title = prompt;
  $("#advanced").setAttribute("aria-expanded",open);
  $("#terminal-help-title").textContent = tt("basics");
  const help = $("#terminal-help-body");
  if (help.lang !== state.lang) {
    help.lang = state.lang;
    help.innerHTML = "<p>"+tt("hint")+"</p><dl>"+["ls","cd","cat","find","lean","pdf","lang","help"].map(key=>
      '<dt><button type="button" data-example="'+key+(["ls","help"].includes(key)?"":" ")+'">'+key+"</button></dt><dd>"+
      esc(commands[key][state.lang==="tr" ? 1 : 2])+"</dd>").join("")+"</dl>";
  }
}
function setTerminal(open) {
  terminalState.open = open;
  saveTerminal();
  refreshTerminalChrome();
  if (open) {
    $("#command-input").focus({preventScroll:true});
    if (!terminalState.pinned) $("#terminal").scrollIntoView({block:"nearest"});
  } else $("#advanced").focus({preventScroll:true});
}
function pinTerminal(pinned) {
  terminalState.pinned = pinned;
  saveTerminal();
  refreshTerminalChrome();
}
function printTerminal(text,css="") {
  if (!text) return;
  const line = document.createElement("div");
  line.className = css;
  line.textContent = text;
  appendTerminal(line);
}
function appendTerminal(...lines) {
  const output = $("#terminal-log");
  output.append(...lines);
  output.scrollTop = output.scrollHeight;
}
function printTerminalLinks(entries) {
  appendTerminal(...entries.map(({label,url,newTab,download,read})=>{
    const line = document.createElement("div"), link = document.createElement("a");
    link.href = url;
    link.textContent = label;
    if (newTab) {link.target = "_blank";link.rel = "noopener";}
    if (download) link.download = download;
    if (read) link.addEventListener("click",event=>{event.preventDefault();openText(label,read());});
    line.append(link);
    return line;
  }));
}

function initVirtualLibrary() {
  virtualRoot = {kind:"root",children:[]};
  const add = (parent,data) => {
    const node = {...data,parent,children:[]};
    parent.children.push(node);
    return node;
  };
  const virtualNames = key=>({tr:tt(key,"tr"),en:tt(key,"en")});
  for (const id of groupIds) {
    const group = add(virtualRoot,{kind:"group",id,names:{tr:"Ders"+id,en:folder(id)},aliases:[id]});
    for (const proof of byGroup.get(id)) {
      const dir = add(group,{kind:"proof",proof,names:proof.aliases,aliases:[proof.key]});
      for (const [extension,base,property] of [["lean","Proof","source"],["tex","Report","tex"],["pdf","Report",null]]) {
        add(dir,{kind:"file",names:{tr:base+"_tr."+extension,en:base+"_en."+extension},languageFiles:true,
          proof,extension,aliases:[base+"."+extension],property});
      }
      add(dir,{kind:"file",names:virtualNames("mathFile"),extension:"txt",proof,text:lang=>proofText(proof,lang,false)});
      add(dir,{kind:"file",names:virtualNames("walkthroughFile"),extension:"txt",proof,text:lang=>proofText(proof,lang,true)});
    }
  }
  add(virtualRoot,{kind:"file",names:virtualNames("inventoryFile"),extension:"txt",page:"inventory",
    text:lang=>inventory.map(row=>row.id+"  "+row[lang]+"\n"+row[lang==="tr"?"source":"sourceEn"]).join("\n\n")});
  add(virtualRoot,{kind:"file",names:virtualNames("guideFile"),extension:"txt",text:guideText,page:"guide"});
  add(virtualRoot,{kind:"file",names:virtualNames("topicsFile"),extension:"txt",text:weeklyText,page:"topics"});
  add(virtualRoot,{kind:"file",names:virtualNames("masterFile"),extension:"pdf",master:true,aliases:Object.values(masters)});
}
function isDirectory(node) {return node && node.kind !== "file";}
function nodeName(node,lang=state.lang) {return node.names?.[lang] ?? "";}
function nodeNames(node) {return [...Object.values(node.names),...(node.aliases ?? [])];}
function pathLabel(node,lang=state.lang) {
  if (node === virtualRoot) return "/";
  return pathLabel(node.parent,lang).replace(/\/$/,"")+"/"+nodeName(node,lang);
}
function resolvePath(path=".", start=terminalState.cwd) {
  const raw = path.replace(/^~(?=\/|$)/,"/");
  let node = raw.startsWith("/") ? virtualRoot : start;
  let explicitLang;
  for (const [i,part] of raw.split("/").filter(Boolean).entries()) {
    if (!isDirectory(node)) return null;
    if (part === ".") continue;
    if (part === "..") {node=node.parent ?? node;continue;}
    if (i === 0 && node === virtualRoot && normalize(part) === "cryptolean") continue;
    const match = normalize(part);
    const matches = node.children.filter(child=>nodeNames(child).some(name=>normalize(name)===match));
    if (matches.length !== 1) return null;
    node = matches[0];
    if (node.languageFiles) explicitLang=part.match(/_(tr|en)\./i)?.[1].toLowerCase();
    if (node.master) explicitLang=["tr","en"].find(lang=>[nodeName(node,lang),masters[lang]].some(name=>normalize(name)===match));
    if (node.text) explicitLang=["tr","en"].find(lang=>normalize(nodeName(node,lang))===match);
  }
  return {node,lang:explicitLang ?? state.lang};
}
function target(path) {
  const resolved = resolvePath(path);
  if (!resolved) throw terminalError("notFound",path);
  return resolved;
}
function pageTarget() {
  if (state.page==="proof" && byId.has(state.id)) return resolvePath("/"+state.id);
  if (state.page==="group" && byGroup.has(state.id)) return resolvePath("/"+folder(state.id));
  if (state.page==="inventory") return target("/"+tt("inventoryFile"));
  if (state.page==="guide") return target("/"+tt("guideFile"));
  if (state.page==="topics") {
    const item=target("/"+tt("topicsFile"));
    if (state.id && weeks[state.id]) return {...item,node:{...item.node,text:lang=>weeklyText(lang,state.id)}};
    return item;
  }
  return target("/"+tt("masterFile"));
}
function nodeUrl({node,lang}) {
  if (node.kind === "root") return route();
  if (node.kind === "group") return route("group",node.id);
  if (node.kind === "proof") return route("proof",node.proof.id);
  if (node.master) return masters[lang];
  if (node.languageFiles) return fileLink(node.proof,nodeName(node,lang));
  if (node.page) return route(node.page,"",lang);
  return route("proof",node.proof.id);
}
function nodeLink(item,label) {
  const {node,lang}=item;
  return {label:label ?? nodeName(node,lang),url:nodeUrl(item),newTab:node.extension==="pdf",
    read:node.text && !node.page ? ()=>readNode(item) : null};
}
function readNode({node,lang}) {
  if (node.property) return node.proof[node.property][lang];
  if (node.text) return node.text(lang);
  throw terminalError("fileOnly");
}

function commandTokens(line) {
  const token = /"(?:[^"\\]|\\.)*"|'[^']*'|\\.|[^\s|"'\\]+|\||\s+/gy;
  const pipeline = [[]];
  let words = pipeline[0], word = null;
  const flush = () => {if (word !== null) words.push(word);word=null;};
  for (let index=0; index<line.length;) {
    token.lastIndex=index;
    const match=token.exec(line);
    if (!match) throw terminalError("incomplete");
    const piece=match[0];
    index=token.lastIndex;
    if (piece==="|") {flush();words=[];pipeline.push(words);}
    else if (/^\s/.test(piece)) flush();
    else {
      const value=piece.startsWith("'") ? piece.slice(1,-1)
        : (piece.startsWith('"') ? piece.slice(1,-1) : piece).replace(/\\(.)/g,"$1");
      word=(word ?? "")+value;
    }
  }
  flush();
  if (pipeline.some(args=>!args[0])) throw terminalError("incomplete");
  return pipeline;
}
function clearCompletions() {
  $("#terminal-completions").hidden = true;
  $("#terminal-completions").replaceChildren();
}
function completeCommand(input) {
  const before=input.value.slice(0,input.selectionStart);
  const after=input.value.slice(input.selectionEnd);
  const words=before.split("|").at(-1).trimStart().split(/\s+/);
  if (!words[0]) return false;
  const raw=words.at(-1);
  const verb=words[0].toLowerCase();
  let candidates;
  if (words.length===1 || ["help","man","which"].includes(verb) || (verb==="pdf" && words.at(-2)==="--")) {
    candidates=Object.keys(commands).filter(cmd=>cmd.startsWith(raw.toLowerCase()));
  } else if (["lang","pin"].includes(verb)) {
    candidates=(verb==="lang" ? ["tr","en"] : ["on","off"]).filter(option=>option.startsWith(raw));
  } else if (verb==="lean" && words.length===3) {
    const proof=resolvePath(words[1])?.node.proof;
    candidates=proof?.theorems.map(item=>item.name).filter(name=>name.startsWith(raw)) ?? [];
  } else {
    const slash=raw.lastIndexOf("/")+1;
    const base=raw.slice(0,slash), prefix=normalize(raw.slice(slash));
    const parent=resolvePath(base || ".")?.node;
    if (!isDirectory(parent)) return false;
    candidates=parent.children.filter(child=>(verb!=="cd" || isDirectory(child)) &&
      nodeNames(child).some(name=>normalize(name).startsWith(prefix))).map(child=>{
      const explicit=child.languageFiles && prefix.match(/_(tr|en)(?:\.|$)/)?.[1];
      return base + nodeName(child,explicit || state.lang) + (isDirectory(child) ? "/" : "");
    });
  }
  const unique=[...new Set(candidates)].sort();
  if (!unique.length) return false;
  const replace=(value,suffix="")=>{
    const text=before.slice(0,before.length-raw.length)+value+suffix;
    input.value=text+after;
    input.setSelectionRange(text.length,text.length);
  };
  const accept=value=>replace(value,value.endsWith("/") || /^\s/.test(after) ? "" : " ");
  if (unique.length===1) {accept(unique[0]);clearCompletions();return true;}
  let common=unique[0];
  while (common && !unique.every(candidate=>candidate.startsWith(common))) common=common.slice(0,-1);
  if (common.length>raw.length) replace(common);
  const pane=$("#terminal-completions");
  pane.replaceChildren(...unique.map(value=>{
    const button=document.createElement("button");
    button.type="button";
    button.textContent=value;
    button.addEventListener("click",()=>{accept(value);clearCompletions();input.focus();});
    return button;
  }));
  pane.hidden=false;
  return true;
}
function openText(title,text) {
  const bar=document.createElement("header"), heading=document.createElement("strong"), close=document.createElement("button");
  heading.textContent=title;
  close.textContent=t("close");
  close.className="small-button";
  close.addEventListener("click",()=>terminalDialog.close());
  bar.append(heading,close);
  const pre=document.createElement("pre");
  pre.tabIndex=0;
  pre.textContent=text;
  terminalDialog.replaceChildren(bar,pre);
  if (!terminalDialog.open) terminalDialog.showModal();
}
async function localRequest(action,payload) {
  if (location.protocol==="file:") throw terminalError("noServer");
  let response;
  try {
    response=await fetch("api/"+action,{method:"POST",headers:{"Content-Type":"application/json"},
      body:JSON.stringify(payload),cache:"no-store"});
  } catch {throw terminalError("noServer");}
  if (response.ok && action==="pdf") return response.blob();
  if (!response.headers.get("Content-Type")?.startsWith("application/json")) throw terminalError("noServer");
  const result=await response.json();
  if (result.error) throw terminalError(result.error);
  return result;
}
function textLines(text) {return text ? text.replace(/\n$/,"").split("\n") : [];}
function readInput(args,input) {
  if (args.length) return args.map(path=>readNode(target(path))).join("\n");
  if (input !== undefined) return input;
  throw terminalError("fileOnly");
}
function takeOptions(args,allowed) {
  const flags=new Set();
  while (args[0]?.startsWith("-") && args[0]!=="-") {
    const option=args.shift();
    if (option==="--") break;
    for (const flag of option.slice(1)) {
      if (!allowed.includes(flag)) throw new Error(option);
      flags.add(flag);
    }
  }
  return flags;
}
function takeCount(args,flag,fallback,max) {
  if (args[0]!==flag) return fallback;
  args.shift();
  const raw=args.shift();
  if (!/^\d+$/.test(raw ?? "") || Number(raw)>max) throw new Error(flag+" 0–"+max);
  return Number(raw);
}
function entryType(node) {
  return isDirectory(node) ? tt("folder") : {txt:tt("text"),pdf:"PDF",lean:"Lean",tex:"LaTeX"}[node.extension];
}
function terminalTree(node,depth,prefix="") {
  if (depth===0) return [];
  return node.children.flatMap((child,i)=>{
    const last=i===node.children.length-1;
    return [prefix+(last ? "└── " : "├── ")+nodeName(child)+(isDirectory(child) ? "/" : ""),
      ...terminalTree(child,depth-1,prefix+(last ? "    " : "│   "))];
  });
}
async function generatePdf(title,body,name) {
  if (!body.trim()) throw terminalError("empty");
  const blob=await localRequest("pdf",{title,body,name});
  const url=URL.createObjectURL(blob);
  return [{label:tt("pdfReady")+" · "+title,url,newTab:true},{label:tt("download"),url,download:name+".pdf"}];
}
function terminalPdf(path) {
  const item=path==="@page" || (!path && terminalState.cwd.kind!=="proof") ? pageTarget() : target(path || ".");
  const {node,lang}=item;
  if (node.extension==="pdf") return [nodeLink(item)];
  if (node.extension==="tex" || node.kind==="proof") {
    const name=localizedName("pdf",lang);
    return [{label:name,url:fileLink(node.proof,name),newTab:true}];
  }
  if (isDirectory(node)) return generatePdf(pathLabel(node),[pathLabel(node),...terminalTree(node,3)].join("\n"),nodeName(node)||"library");
  return generatePdf(nodeName(node,lang),readNode(item),nodeName(node,lang).replace(/\.[^.]+$/,""));
}
async function runTerminalCommand(cmd,args,input) {
  switch (cmd) {
    case "help": case "man": return terminalHelp(args[0]);
    case "pwd": return pathLabel(terminalState.cwd);
    case "cd": {
      const item=args[0]==="-" ? {node:terminalState.previous ?? virtualRoot,lang:state.lang} : target(args.join(" ") || "/");
      if (!isDirectory(item.node)) throw terminalError("notDir");
      terminalState.previous=terminalState.cwd;
      terminalState.cwd=item.node;
      if (location.hash!==nodeUrl(item)) location.hash=nodeUrl(item);
      refreshTerminalChrome();
      return "";
    }
    case "ls": {
      const flags=takeOptions(args,"l"), item=target(args[0] ?? ".");
      if (!isDirectory(item.node)) return [nodeLink(item)];
      return item.node.children.map(node=>nodeLink({node,lang:state.lang},
        (flags.has("l") ? entryType(node)+"\t" : "")+nodeName(node)+(isDirectory(node)?"/":"")));
    }
    case "tree": {
      const depth=takeCount(args,"-L",3,20), {node}=target(args[0] ?? ".");
      return [pathLabel(node),...terminalTree(node,depth)].join("\n");
    }
    case "open": {
      const item=target(args.join(" ") || ".");
      if (isDirectory(item.node) || item.node.page) location.hash=nodeUrl(item);
      else if (item.node.extension==="pdf") window.open(nodeUrl(item),"_blank","noopener");
      else openText(nodeName(item.node,item.lang),readNode(item));
      return "";
    }
    case "cat": return readInput(args,input);
    case "less": openText(args.join(" ") || tt("output"),readInput(args,input));return "";
    case "find": return search(args.join(" ")).map(item=>({label:item.key+"  "+item.label,url:item.url}));
    case "grep": {
      const flags=takeOptions(args,"in"), query=args.shift();
      if (query===undefined) throw new Error(commands.grep[0]);
      const fold=value=>flags.has("i") ? value.toLocaleLowerCase(state.lang) : value;
      return textLines(readInput(args,input)).map((line,i)=>({line,i})).filter(({line})=>fold(line).includes(fold(query)))
        .map(({line,i})=>(flags.has("n") ? (i+1)+":" : "")+line).join("\n");
    }
    case "head": case "tail": {
      const count=takeCount(args,"-n",10,10000), lines=textLines(readInput(args,input));
      return (cmd==="head" ? lines.slice(0,count) : lines.slice(Math.max(0,lines.length-count))).join("\n");
    }
    case "wc": {
      const flags=takeOptions(args,"lwm"), text=readInput(args,input);
      const counts=[textLines(text).length,text.trim() ? text.trim().split(/\s+/).length : 0,[...text].length];
      return counts.filter((_,i)=>!flags.size || flags.has("lwm"[i])).join("  ");
    }
    case "sort": {
      const flags=takeOptions(args,"r"), lines=textLines(readInput(args,input)).sort((a,b)=>a.localeCompare(b,state.lang));
      return (flags.has("r") ? lines.reverse() : lines).join("\n");
    }
    case "uniq": {
      const flags=takeOptions(args,"c"), runs=[];
      for (const line of textLines(readInput(args,input))) {
        if (runs.at(-1)?.line===line) runs.at(-1).count++;
        else runs.push({line,count:1});
      }
      return runs.map(({line,count})=>(flags.has("c") ? count+"  " : "")+line).join("\n");
    }
    case "realpath": {const item=target(args[0] ?? ".");return pathLabel(item.node,item.lang);}
    case "basename": return args[0]?.replace(/\/+$/,"").split("/").at(-1) || "/";
    case "dirname": return args[0]?.replace(/\/+$/,"").replace(/\/?[^/]*$/,"") || (args[0]?.startsWith("/") ? "/" : ".");
    case "file": return args.map(path=>path+" · "+entryType(target(path).node)).join("\n");
    case "stat": {
      const item=target(args[0] ?? ".");
      const length=item.node.property || item.node.text ? new TextEncoder().encode(readNode(item)).length+" B" : "";
      return [pathLabel(item.node,item.lang),entryType(item.node),length].filter(Boolean).join(" · ");
    }
    case "echo": return args.join(" ");
    case "history": return terminalState.history.map((line,i)=>(i+1)+"  "+line).join("\n");
    case "which": return args.map(key=>{
      if (!Object.hasOwn(commands,key)) throw terminalError("unknown",key);
      return key;
    }).join("\n");
    case "lean": {
      const {node,lang}=target(args[0] ?? ".");
      if (!node.proof || (!isDirectory(node) && node.extension!=="lean")) throw terminalError("leanOnly");
      const result=await localRequest("lean",{id:node.proof.id,lang,declaration:args[1] ?? null});
      return result.output || (result.ok ? tt("done") : tt("localError"));
    }
    case "pdf": return terminalPdf(args.join(" "));
    case "inventory": location.hash=route("inventory");return "";
    case "lang":
      if (!args.length) return state.lang;
      if (!["tr","en"].includes(args[0])) throw new Error(commands.lang[0]);
      location.hash=route(state.page,state.id,args[0]);
      return "";
    case "clear": $("#terminal-log").replaceChildren();return "";
    case "exit": setTerminal(false);return "";
    case "pin":
      if (args.length && !["on","off"].includes(args[0])) throw new Error(commands.pin[0]);
      pinTerminal(args.length ? args[0]==="on" : !terminalState.pinned);
      return "";
    default: throw terminalError("unknown",cmd);
  }
}
function flattenOutput(value) {
  return Array.isArray(value) ? value.map(entry=>entry.label).join("\n") : value;
}
async function runPipeline(pipeline,capture=false) {
  for (const [i,[verb]] of pipeline.entries()) {
    const cmd=verb.toLowerCase();
    if (!Object.hasOwn(commands,cmd)) throw terminalError("unknown",verb);
    const allowedReader=cmd==="less" && !capture && i===pipeline.length-1;
    if ((pipeline.length>1 || capture) && sideEffects.has(cmd) && !allowedReader) throw terminalError("noPipe",verb);
  }
  let result;
  for (const [verb,...args] of pipeline) result=await runTerminalCommand(verb.toLowerCase(),args,flattenOutput(result));
  return capture ? flattenOutput(result) : result;
}
async function executeCommand(commandLine) {
  printTerminal(pathLabel(terminalState.cwd)+" $ "+commandLine,"cmd-echo");
  terminalState.busy=true;
  $("#terminal-run").disabled=true;
  try {
    const pipeline=commandTokens(commandLine);
    const captures=pipeline[0][0].toLowerCase()==="pdf" && pipeline[0][1]==="--";
    if (captures && pipeline[0].length<3) throw terminalError("incomplete");
    const result=captures
      ? await generatePdf(tt("output"),await runPipeline([pipeline[0].slice(2),...pipeline.slice(1)],true),"terminal-output")
      : await runPipeline(pipeline);
    if (Array.isArray(result)) {
      if (result.length) printTerminalLinks(result);
      else printTerminal(t("nothing"));
    } else printTerminal(result);
  } catch (error) {
    printTerminal(error.message,"terminal-error");
  } finally {
    terminalState.busy=false;
    $("#terminal-run").disabled=false;
  }
}
