"use strict";

const learning = {
  guide:["Lean kılavuzu","Lean guide"], what:["Lean nedir?","What is Lean?"],
  intro:[
    "Lean 4, matematiksel ifadeleri yazıp ispatlarını bilgisayara denetletebildiğimiz bir programlama dilidir. Bir teoremin ifadesi bir tür, ispatı da o türün bir terimidir. Lean’in çekirdeği bu terimin ifadeye uyduğunu denetler.",
    "Lean 4 is a programming language that lets us state theorems and have a computer check their proofs. A theorem statement is a type, and a proof is a term of that type. Lean’s kernel checks that the term has the stated type.",
  ],
  readState:["Bir Lean hedefi nasıl okunur?","How to read a Lean goal"],
  localHyp:[
    "⊢ işaretinin üzerindeki satırlar yerel bağlamdır. Örneğin n : Nat, n’nin doğal sayı olduğunu; h : n = 3, bu eşitliği kullanabileceğini söyler. ⊢ işaretinden sonrası ispatlaman gereken ifadedir.",
    "Lines above ⊢ give the local context. For example, n : Nat says that n is a natural number, and h : n = 3 gives an equality you can use. The expression after ⊢ is what you need to prove.",
  ],
  how:[
    "Aşağıdaki hedefte rw [h] ile n yerine 3 yazılır. Geriye 3 + 1 = 4 kalır ve Lean iki tarafı hesaplayıp eşitliği kapatır. Kitaplıktaki kaydırma ispatında aynı fikir, modüler aritmetik lemmalarıyla uygulanır.",
    "For this goal, rw [h] replaces n with 3. The remaining equality is 3 + 1 = 4, and Lean closes it by computing both sides. The shift-cipher proof in this library uses the same idea with modular arithmetic lemmas.",
  ],
  exampleLink:["Kaydırma ispatını aç","Open the shift-cipher proof"],
  tacticTerm:["Taktik ve terim ispatı","Tactic and term proofs"],
  tacticTermText:[
    "by ile başlayan bir ispatta her taktik, açık hedefleri dönüştürür. Örneğin intro bir varsayımı bağlama taşır, rw bir eşitlikle yeniden yazar, exact hedefe uyan ispat terimini verir. Terim ispatında ise bu terimi doğrudan yazarsın. ∀ x : α, x = x için fun x => rfl ifadesi her x’e bir özdeşlik ispatı verir.",
    "In a proof starting with by, each tactic transforms the open goals. For example, intro moves an assumption into the context, rw rewrites using an equality, and exact supplies a proof term that fits the goal. A term proof supplies that term directly. For ∀ x : α, x = x, the term fun x => rfl gives a reflexivity proof for every x.",
  ],
  using:["Bu kütüphanede çalışma","Working through this library"],
  usingText:[
    "Önce matematiksel ispatı oku. Ardından Lean adımlarında bir bildirim seç. Bir adıma tıkladığında kaynak satırı ve kayıtlı hedefler görünür. Adımı çalıştır ile WSL’de Lean’i yeniden çağırabilirsin. Bildirimi denetle seçili teoremin tipini, Modülü denetle dosyanın tanı ve aksiyom çıktısını gösterir.",
    "Read the mathematical proof first, then select a declaration in Lean steps. Selecting a step shows its source line and recorded goals. Run step invokes Lean again in WSL. Check declaration shows the selected theorem’s type, and Check module shows diagnostics and axiom output for the file.",
  ],
  resources:["Öğrenme kaynakları","Learning resources"], worked:["Adım adım örnek","Worked example"],
  statement:["İfade ve varsayımlar","Statement and assumptions"],
  mathematics:["Matematiksel ispat","Mathematical proof"],
  idea:["İspatın fikri","Proof idea"],
  focus:["Bu adım ne yapıyor?","What does this step do?"],
  declared:["Lean’deki teorem ifadesi","The theorem statement in Lean"],
  local:["Değişkenler ve varsayımlar","Variables and assumptions"],
  stepCode:["Bu adımın kodu","Code for this step"],
  statusContext:["Hedefin ifadesi korundu. Değişkenleri ve varsayımları açarak bağlama bakabilirsin.","The target expression stayed the same. Expand variables and assumptions to inspect the context."],
  contextLabels:["Bağlama eklenenler","Added to the context"],
  background:["Konunun arka planı","Topic background"],
  wholeModule:["Modülün Lean özeti","Lean overview for this module"], leanNotes:["Matematikten Lean’e","From mathematics to Lean"],
  actions:["Adım listesi","Step list"],
  fresh:["Yeniden çalıştırılan Lean çıktısı","Fresh Lean output"],
  runStep:["Adımı çalıştır","Run step"], check:["Bildirimi denetle","Check declaration"],
  checkModule:["Modülü denetle","Check module"], working:["Lean çalışıyor…","Lean is running…"],
  term:[
    "Bu bildirim için ayrı taktik hedefleri bulunmuyor. Bildirimin kaynak kodunu ve Lean’in denetlediği tipi aşağıda inceleyebilirsin.",
    "This declaration has no separate tactic goals. Read its source below and run the declaration check to see the type Lean verifies.",
  ],
  fallback:[
    "Lean bu kodu bildirimin içindeki yerel bağlamda değerlendirir. Önce ve sonra kutularında değişen ifadeyi ve kalan hedefleri izle.",
    "Lean evaluates this code in the declaration’s local context. Compare the changed expressions and remaining goals in the before and after panes.",
  ],
  rewrites:["Bu satırdaki eşitlik dönüşümleri","Equality rewrites in this line"],
  rewriteGoals:["Bu dönüşümün hedeflerini göster","Show goals for this rewrite"],
  runRewrite:["Dönüşümü yeniden çalıştır","Rerun this rewrite"],
  reflexivity:[
    "Son dönüşümden sonra eşitliğin iki tarafı aynı ifadeye dönüştü. Lean hedefi özdeşlikle (rfl) kapattı.",
    "After the last rewrite, both sides were definitionally equal. Lean closed the goal by reflexivity (rfl).",
  ],
};
const learn = (key,lang=state.lang)=>learning[key][lang==="tr" ? 0 : 1];

const tacticExplanations = {
  intro:["Bir değişkeni veya öncülü yerel bağlama alır. Hedefteki ∀ ya da → ifadesinin gövdesi kalır.","Introduce a variable or premise into the local context, leaving the body of the ∀ or → as the goal."],
  rintro:["Varsayımı bağlama alır ve verilen örüntüye göre parçalar.","Introduce the assumption and unpack it using the supplied pattern."],
  rw:["Listedeki eşitlikleri sırayla uygular. ←, eşitliğin sağdan sola kullanılmasını ister. at ile yeniden yazılacak hipotez seçilebilir.","Apply the listed equalities in order. ← rewrites from right to left. An at clause chooses a hypothesis to rewrite."],
  simp:["Tanımları ve sadeleştirme kurallarını kullanarak ifadeyi daha basit bir biçime getirir. only yazılırsa sadeleştirme kuralı listesi kısıtlanır.","Simplify using definitions and rewriting rules. The only modifier restricts the simplifier’s rule list."],
  simpa:["Hedefi ve varsa using ile verilen ifadenin tipini sadeleştirir, ardından aralarındaki eşleşmeyi denetler.","Simplify the goal and, when using is supplied, the type of that expression, then check that they match."],
  unfold:["Adı geçen tanımların gövdelerini açar. Açılmış işlem veya fonksiyonu sonraki adımlarda doğrudan görebilirsin.","Expand the named definitions so their operations or function bodies become visible to later steps."],
  exact:["Verilen terimi mevcut hedefin ispatı olarak denetler. Parametre ve hipotezlerin hedefteki ifadeye nasıl karşılık geldiğine bak.","Check the supplied term against the current goal. Match the term’s arguments and hypotheses to the target expression."],
  apply:["Bir lemma veya kurucunun sonucunu hedefle eşleştirir. Lean’in çıkaramadığı öncüller yeni hedef olur.","Match a lemma’s or constructor’s conclusion against the target. Premises Lean cannot infer become new goals."],
  refine:["İspatın dış yapısını verilen terimle kurar. ?_ boşlukları ayrı alt hedeflere dönüşür.","Provide the outer shape of the proof. Holes written as ?_ become separate goals."],
  constructor:["Hedefin yapısına uygun kurucuyu uygular. Örneğin P ∧ Q için P ve Q ayrı ayrı ispatlanır.","Apply a constructor for the goal. For example, P ∧ Q splits into proofs of P and Q."],
  induction:["Başlangıç ve özyineleme durumlarını oluşturur. Özyineleme dalında daha küçük girdi için tümevarım hipotezi kullanılabilir.","Create base and recursive cases. The recursive branch can use an induction hypothesis for a smaller input."],
  cases:["Veriyi kurucularına veya birlikte verilen hipotezlere göre ayırır. Her dalın kendi yerel bağlamı vardır.","Split the data by constructor or unpack the given hypothesis. Each branch has its own local context."],
  by_cases:["İfadeyi doğru ve yanlış kabul eden iki dal açar. Her dal kendi varsayımıyla ispatlanır.","Create one branch assuming the proposition and another assuming its negation."],
  have:["Bir ara sonuç ekler. Bu sonucun ispatı tamamlanınca adı sonraki adımların bağlamında kullanılabilir.","Add an intermediate claim. Once it is proved, later steps can refer to it by name."],
  obtain:["Bir ispatın veya verinin bileşenlerini adlandırır. Örneğin bir varlık ispatından tanık ve tanığın özelliği elde edilebilir.","Name the components of a proof or value, such as a witness and its property from an existential proof."],
  let:["Yardımcı bir ifadeye yerel ad verir. Lean bu adı gerektiğinde tanımıyla açabilir.","Give a helper expression a local name that Lean can unfold when needed."],
  change:["Hedefi ya da hipotezi tanımsal olarak eşdeğer bir biçimde yazar. Lean iki biçimin hesaplandığında eşleştiğini denetler.","Restate a goal or hypothesis in a definitionally equal form. Lean checks that the two forms match by reduction."],
  rfl:["Lean’in tanımları açıp hesaplamasından sonra iki taraf aynıysa eşitliği kapatır.","Close an equality when both sides are identical after Lean reduces them."],
  omega:["Doğal veya tam sayılar üzerindeki doğrusal aritmetik bağıntılarından sonucu otomatik çıkarır.","Derive the goal automatically from linear arithmetic relations over naturals or integers."],
  decide:["Karar verilebilir önermeyi hesaplar ve hesaplama doğruya ulaşırsa ispatı kapatır.","Compute the decision procedure for the proposition and close the goal when it returns true."],
  funext:["İki fonksiyonun eşitliğini, keyfî bir girdide çıktılarının eşitliğine indirger.","Reduce equality of functions to equality of their outputs at an arbitrary input."],
  congr:["İfadelerin ortak yapısını kullanır ve farklı kalan bileşenler için eşitlik hedefleri açabilir.","Use the shared structure of expressions, potentially leaving equalities between differing components as goals."],
  calc:["Ardışık eşitlik veya eşitsizlikleri zincirler. Her satırın sonucu sonraki satırın başlangıcıdır.","Chain equalities or inequalities. Each line ends at the starting point of the next line."],
  classical:["Karar verilebilirlik gibi örneklerin klasik mantıkla seçilmesini sağlar.","Make classical instances such as proposition decidability available in the local scope."],
  subst:["Bir eşitlik hipotezini kullanarak değişkeni bağlam ve hedef boyunca yerine koyar.","Use an equality hypothesis to substitute a variable through the context and target."],
  contradiction:["Mevcut hipotezler arasındaki çelişkiyle hedefi kapatır.","Close the goal using a contradiction among the available hypotheses."],
  assumption:["Hedefe uyan bir hipotezi yerel bağlamda arar.","Look for a local hypothesis that matches the goal."],
};

const rsaExplanations = [
  ["induction a", "Üs üzerinden tümevarım yapıyoruz. Üs 0 iken iki kuvvet de 1’dir. Bir sonraki üs için Lean, önceki üste ait kalan eşitliğini ih adıyla verir.",
    "Induct on the exponent. At exponent 0, both powers are 1. In the successor case, Lean names the equality for the previous exponent ih."],
  ["rfl", "Başlangıç durumunda x⁰ ve y⁰ ikisi de 1’e hesaplanır. Hedef, 1’in m ile bölümünden kalanın kendisine eşit olduğunu söyler.",
    "In the base case, x⁰ and y⁰ both reduce to 1. The goal says that the remainder of 1 modulo m equals itself."],
  ["rw [Nat.pow_succ, Nat.pow_succ", "Bir sonraki üs durumunda iki kuvveti de çarpıma aç. Çarpanları ayrı ayrı mod m’ye indir. Önceki üs için ih, tabanlar için same ile soldaki iki kalanı sağdakilere dönüştür.",
    "In the successor case, expand both powers as products. Reduce each factor modulo m. Use ih for the powers with the previous exponent and same for the bases to turn the two factors on the left into those on the right."],
  ["Nat.pow_succ", "Bir sonraki üssü çarpım olarak açar. Söz konusu taban z ise z^(a+1) yerine z^a · z yazılır.",
    "Expand the successor power as a product. For a base z, replace z^(a+1) with z^a · z."],
  ["Nat.mul_mod (x ^ a) x", "Soldaki çarpımın kalanını hesaplamak için önce x^a ve x’in kalanlarını al. Çarp ve sonucu bir kez daha mod m’ye indir.",
    "To take the remainder of the left product, take the remainders of x^a and x first. Multiply them and reduce the result modulo m again."],
  ["Nat.mul_mod (y ^ a) y", "Aynı çarpım kuralını sağdaki y^a · y ifadesine uygula. Artık iki tarafta da karşılaştırılabilecek ayrı çarpanlar var.",
    "Apply the same product rule to y^a · y on the right. Both sides now have separate factors to compare."],
  ["Nat.mul_mod value", "Çarpanları ayrı ayrı mod m’ye indir. Böylece dönemden gelen çarpanın kalanı hperiod ile değiştirilebilir.",
    "Reduce each factor modulo m so that hperiod can replace the remainder of the factor supplied by the period."],
  ["ih", "Tümevarım hipotezi x^a ve y^a’nın mod m’de aynı kalana sahip olduğunu söyler. Soldaki x^a mod m yerine y^a mod m yazılır.",
    "The induction hypothesis says that x^a and y^a have the same remainder modulo m. Replace x^a mod m on the left with y^a mod m."],
  ["same", "Başlangıç varsayımı x mod m = y mod m ile soldaki son farklı çarpanı değiştir. Sonuçta eşitliğin her iki tarafında aynı çarpım kalır.",
    "Use the initial assumption x mod m = y mod m to replace the last differing factor on the left. Both sides now contain the same product."],
  ["have hpow", "Şifreli metnin tabanı value^e mod m ile value^e aynı kalana sahip. Önceki üslü kongrüans lemması, her ikisinin d. kuvvetinin de mod m’de aynı kaldığını verir.",
    "The ciphertext base value^e mod m and value^e have the same remainder. The preceding congruence lemma shows that their dth powers still agree modulo m."],
  ["rw [hpow", "İçteki mod işlemini hpow ile kaldır ve iç içe üsleri e · d olarak birleştir. Üs bağıntısını yerleştirip ifadeyi value ile dönem çarpanının çarpımına ayır.",
    "Use hpow to remove the inner remainder, then combine the nested exponents into e · d. Substitute the exponent relation and factor the expression into value times the period contribution."],
  ["hpow", "hpow, mod m altında içteki kalanı kaldırmaya izin verir. Böylece (value^e mod m)^d yerine (value^e)^d kullanabiliriz.",
    "Use hpow to remove the inner remainder under the outer modulo m. This replaces (value^e mod m)^d with (value^e)^d."],
  ["← Nat.pow_mul", "İç içe iki kuvveti tek kuvvette birleştir. (value^e)^d, value^(e · d) olur.",
    "Combine the two nested powers. (value^e)^d becomes value^(e · d)."],
  ["inverse", "Verilen anahtar üssü bağıntısıyla e · d yerine 1 + q · order yaz.",
    "Use the given exponent relation to replace e · d with 1 + q · order."],
  ["Nat.pow_add", "Üslerin toplamını çarpıma ayır. value^(1+q · order) ifadesi value^1 · value^(q · order) olur.",
    "Split the sum in the exponent into a product. The expression value^(1+q · order) becomes value^1 · value^(q · order)."],
  ["Nat.pow_one", "İlk çarpan value^1 sadeleşerek value olur.",
    "The first factor value^1 simplifies to value."],
  ["Nat.pow_mul'", "Üs çarpımını iç içe kuvvet olarak yaz. Böylece value^order görünür ve dönem varsayımı uygulanabilir.",
    "Write the product in the exponent as nested powers. This exposes value^order so that the period assumption can be applied."],
  ["have hperiod", "Dönem varsayımı value^order ile 1’in mod m’de eşit olduğunu söyler. Bu eşitlik q. kuvvete taşınır.",
    "The period assumption equates value^order and 1 modulo m. Lift this equality to the qth powers."],
  ["hperiod", "Dönem çarpanı (value^order)^q yerine mod m’de aynı kalanı veren 1^q yaz.",
    "Replace the period contribution (value^order)^q with 1^q, which has the same remainder modulo m."],
  ["Nat.one_pow", "1’in her doğal sayı kuvveti 1’dir.",
    "Every natural-number power of 1 is 1."],
  ["Nat.mod_eq_of_lt modulus", "Modül 1’den büyük olduğu için 1’in mod m’deki kalanı 1’dir.",
    "The modulus is greater than 1, so the remainder of 1 modulo m is 1."],
  ["simp [Nat.mod_eq_of_lt reduced]", "1 ile çarpım kaybolur. value < m olduğundan value zaten mod m’deki kendi kalanı ve eşitlik kapanır.",
    "Multiplication by 1 disappears. Since value < m, value is already its own remainder modulo m, which closes the equality."],
  ["by_cases h : a % p = 0", "Mod p’deki mesaj kalanı sıfırsa pozitif e ve d üsleri onu sıfır tutar. Kalan sıfır değilse dönem, Fermat varsayımından gelir.",
    "If the message remainder modulo p is zero, the positive powers e and d keep it zero. Otherwise the Fermat hypothesis supplies the period."],
  ["have atP", "Şifre çözmenin mod p’de doğru kalanı verdiğini yerel lemma ile ispatla.",
    "Use the local lemma to show that decryption has the right remainder modulo p."],
  ["have atQ", "Aynı yerel lemma ile şifre çözmenin mod q’da doğru kalanı verdiğini ispatla.",
    "Use the same local lemma to show that decryption has the right remainder modulo q."],
  ["have result := (crt_same_remainder", "Mod p ve mod q eşitliklerini birleştir. p ve q aralarında asal olduğu için iki sayı mod p · q’da aynı kalana sahiptir.",
    "Combine the equalities modulo p and modulo q. Since p and q are coprime, the two numbers have the same remainder modulo p · q."],
];

const rsaDeclarations = {
  modular_power_congr:[
    "Modüler üs alma aynı kalanı korur. Burada m modül, a üs, same ise x ve y’nin aynı kalana sahip olduğu varsayımıdır.",
    "Exponentiation respects equal remainders. Here m is the modulus, a is the exponent, and same says that x and y have the same remainder.",
  ],
  rsa_modular_correct:[
    "Bu teorem tek bir modülde çözmeyi ispatlar. Lean kodunda value mesaj, m modül ve order mesaj kuvvetinin 1 verdiği dönemdir.",
    "This theorem proves decryption for a single modulus. In the Lean code, value is the message, m is the modulus, and order is a period at which the message power has remainder 1.",
  ],
  rsa_local_remainder:[
    "Şifreli metin mod n ile hesaplanmış olsa da p, n’yi böldüğü için çözme işlemini mod p’de inceleyebiliriz. Sıfır kalanı ve Fermat varsayımının devreye girdiği sıfır olmayan kalanı ayrı ele alırız.",
    "The ciphertext was computed modulo n. Because p divides n, we can study its decryption modulo p. The zero remainder and the nonzero remainder covered by the Fermat hypothesis are handled separately.",
  ],
  rsa_all_residues_crt:[
    "Çözme sonucunu ve ilk mesajı mod p ile mod q’da karşılaştır. İki ayrı eşitlik ve p ile q’nun aralarında asal oluşu, mod p · q’da eşitliği verir.",
    "Compare the decrypted result and the original message modulo p and modulo q. The two equalities and coprimality of p and q give equality modulo p · q.",
  ],
};

function tacticText(step,lang=state.lang,theorem="") {
  const code=step.code.trim();
  if (/^(?:\||case\b)/.test(code)) return lang==="tr" ?
    "Belirtilen dala odaklanır. Bu dalın yerel değişkenleri ve varsa tümevarım hipotezi hedefin üzerinde görünür." :
    "Focus on the named branch. Its local variables and any induction hypothesis appear above the goal.";
  const rsa = theorem.startsWith("rsa_") || theorem==="modular_power_congr";
  const descriptions = rsa
    ? rsaExplanations.find(([prefix])=>code.startsWith(prefix))
    : undefined;
  if (descriptions) return descriptions[lang==="tr" ? 1 : 2];
  if (step.kind==="null") {
    return lang==="tr" ? "Bu kural hedefteki eşit ifadenin yerine diğerini yazar. Aşağıdaki hedeflerde değişen kısmı görebilirsin." :
      "This rule replaces an expression in the goal with its equal. Compare the changed part of the target below.";
  }
  const verb=code.match(/^(?:·\s*)?([A-Za-z_]+)/)?.[1];
  return tacticExplanations[verb]?.[lang==="tr" ? 0 : 1] ?? learn("fallback",lang);
}


function mathProsePlain(text) {
  const symbols={bmod:" mod ",leq:" ≤ ",le:" ≤ ",geq:" ≥ ",ge:" ≥ ",oplus:" ⊕ ",
    in:" ∈ ",neq:" ≠ ",ne:" ≠ ",cdot:" · ",times:" × ",to:" → ",mapsto:" ↦ ",
    implies:" ⇒ ",iff:" ⇔ ",forall:"∀ ",exists:"∃ ",sum:"∑",prod:"∏",infty:"∞",
    alpha:"α",beta:"β",delta:"δ",epsilon:"ε",lambda:"λ",mu:"μ",ell:"ℓ",Pr:"Pr"};
  return text.replace(/\\(?:lean|texttt|operatorname)\{([^{}]+)\}/g,"$1")
    .replace(/\\frac\{([^{}]+)\}\{([^{}]+)\}/g,"($1)/($2)").replace(/\\[()[\]]/g,"")
    .replace(/\\([a-zA-Z]+)/g,(command,name)=>Object.hasOwn(symbols,name) ? symbols[name] : command)
    .replaceAll("~"," ");
}
function proofText(proof,lang,walkthrough) {
  const page=proof.locale[lang];
  const [idea,...steps]=page.lesson;
  const parts=[page.title,proof.key,learn("statement",lang),mathProsePlain(page.sections[0]),learn("idea",lang),mathProsePlain(idea),
    learn("mathematics",lang),steps.map((step,i)=>(i+1)+". "+mathProsePlain(step)).join("\n\n")];
  const example=workedExample(proof,lang);
  if (example) parts.push(learn("worked",lang),...example.map(mathProsePlain));
  if (walkthrough) {
    parts.push(learn("leanNotes",lang),mathProsePlain(page.sections[2]));
    for (const theorem of proof.theorems) {
      parts.push(theorem.name,theorem.code);
      if (!theorem.steps.length) parts.push(learn("term",lang));
      for (const [i,step] of theorem.steps.entries()) {
        parts.push((i+1)+". "+step.code,tacticText(step,lang,theorem.name),
          strings[lang].before+"\n"+step.before, strings[lang].after+"\n"+step.after);
        for (const [j,rewrite] of (step.rewrites ?? []).entries()) {
          parts.push((i+1)+"."+(j+1)+" "+rewrite.code,tacticText(rewrite,lang,theorem.name),
            strings[lang].before+"\n"+rewrite.before,strings[lang].after+"\n"+rewrite.after);
        }
        if (step.reflexive) parts.push(learn("reflexivity",lang));
      }
    }
  }
  parts.push(strings[lang].sources,mathProsePlain(page.source));
  return parts.join("\n\n");
}
const resourceLinks=[
  ["Theorem Proving in Lean 4","https://leanprover.github.io/theorem_proving_in_lean4/",
    "Önermeler, eşitlik, taktikler ve tümevarım.","Propositions, equality, tactics, and induction."],
  ["Lean Language Reference","https://lean-lang.org/doc/reference/latest/",
    "Sözdizimi ve taktikler için başvuru kaynağı.","A reference for syntax and tactics."],
  ["Natural Number Game","https://adam.math.hhu.de/#/g/leanprover-community/nng4",
    "Doğal sayılarla etkileşimli Lean alıştırmaları.","Interactive Lean exercises with natural numbers."],
  ["Learn Lean","https://lean-lang.org/learn/",
    "Lean’in resmî öğrenme kaynakları ve araçları.","Official Lean learning resources and tools."],
];
const goalExample="n : Nat\nh : n = 3\n⊢ n + 1 = 4";
function guideText(lang) {
  return [learn("what",lang),learn("intro",lang),learn("readState",lang),learn("localHyp",lang),goalExample,
    learn("how",lang),learn("tacticTerm",lang),learn("tacticTermText",lang),learn("using",lang),learn("usingText",lang),
    learn("resources",lang),...resourceLinks.map(([name,url,tr,en])=>name+"\n"+(lang==="tr"?tr:en)+"\n"+url)].join("\n\n");
}
function guideView() {
  return '<header class="page-head"><h1>'+learn("what")+'</h1><p>'+learn("intro")+'</p></header><article class="reading reading-body guide">'+
    '<section><h2>'+learn("readState")+'</h2><p>'+learn("localHyp")+'</p><pre class="example-goal">'+esc(goalExample)+'</pre><p>'+learn("how")+'</p>'+
    '<a class="button-secondary" href="'+route("proof","Lecture01/Kaydirma")+'">'+learn("exampleLink")+'</a></section>'+
    '<section><h2>'+learn("tacticTerm")+'</h2><p>'+learn("tacticTermText")+'</p></section>'+
    '<section><h2>'+learn("using")+'</h2><p>'+learn("usingText")+'</p></section><section><h2>'+learn("resources")+'</h2><ul>'+
    resourceLinks.map(([name,url,tr,en])=>'<li><a href="'+url+'" target="_blank" rel="noopener">'+name+"</a> · "+(state.lang==="tr"?tr:en)+"</li>").join("")+
    '</ul></section></article>';
}

const workedExamples = {
  Kaydirma:[
    [String.raw`\(s=26,k=3,m=25\) seç. Şifreleme \(25+3=28\) hesaplar, ardından \(28\bmod 26=2\) kalır.`,
     String.raw`Şifre çözme \(2-3=-1\) verir. Modulo 26 altında \(-1\) ile \(25\) aynı sınıftadır ve alfabe aralığındaki sonuç \(25\)'tir.`,
     String.raw`Genel ispatta \lean{unfold} iki işlevi tanımlarıyla değiştirir. İlk \lean{rw} grubu içteki kalanı ayıklar ve anahtarı götürür. İkinci teorem \lean{Int.emod_eq_of_lt} ile \(0\le m<s\) varsayımlarından \(m\bmod s=m\) sonucuna ulaşır.`],
    [String.raw`Take \(s=26,k=3,m=25\). Encryption computes \(25+3=28\), whose remainder modulo \(26\) is \(2\).`,
     String.raw`Decryption gives \(2-3=-1\). Modulo 26, \(-1\) and \(25\) are in the same class, and \(25\) is the representative in the alphabet range.`,
     String.raw`In the general proof, \lean{unfold} substitutes the definitions of both functions. The first group of rewrites removes the inner remainder and cancels the key. The second theorem uses \lean{Int.emod_eq_of_lt} to derive \(m\bmod s=m\) from \(0\le m<s\).`],
  ],
  Shannon:[
    [String.raw`\(M=K=C=\{0,1\}\) ve \(E_k(m)=m\oplus k\) olsun. Mesaj 0 iken anahtar 0 çıktıyı 0, anahtar 1 çıktıyı 1 yapar. Mesaj 1 iken bu sütunların çıktıları yer değiştirir.`,
     String.raw`Sabit \(c=0\) için mesaj 0’ın tek anahtarı 0, mesaj 1’in tek anahtarı 1’dir. Anahtar ağırlıkları \(1/2,1/2\) ise iki mesaj da \(c=0\)'ı \(1/2\) olasılıkla verir. Aynı hesap \(c=1\) için de geçer.`,
     String.raw`Ağırlıkları \(3/4,1/4\) yaparsak \(P(C=0\mid M=0)=3/4\) ve \(P(C=0\mid M=1)=1/4\) olur. Her hücrenin tek anahtarı oluşu sürer, ama ağırlıklar eşit olmadığında gizlilik kaybolur.`],
    [String.raw`Let \(M=K=C=\{0,1\}\) and \(E_k(m)=m\oplus k\). In message row 0, keys 0 and 1 give outputs 0 and 1. In message row 1, those outputs swap columns.`,
     String.raw`For fixed \(c=0\), the unique key for message 0 is 0, while the unique key for message 1 is 1. With key weights \(1/2,1/2\), both messages produce \(c=0\) half the time. The same calculation holds for \(c=1\).`,
     String.raw`Change the weights to \(3/4,1/4\). Then \(P(C=0\mid M=0)=3/4\) and \(P(C=0\mid M=1)=1/4\). Each message and ciphertext still has a unique matching key, but unequal weights break secrecy.`],
  ],
  MerkleDamgard:[
    [String.raw`Son sıkıştırma girdilerini \((s,\operatorname{len}(M))\) ve \((s',\operatorname{len}(M'))\) olarak yaz. Özetler eşit olduğu için, bu çiftler farklıysa sıkıştırmanın çakışması elimizde.`,
     String.raw`Çiftler eşitse \(s=s'\) ve uzunluk kodları eşittir. Kodlama bire bir olduğu için geriye eşit sayıda veri bloğu kalır.`,
     String.raw`Son veri bloğundan başlayarak eşit çıktıyı veren iki girdi çiftini karşılaştır. Farklı bir çift bulduğunda dur. Çiftler her adımda eşit olsaydı veri bloklarının tamamı eşit çıkardı. Bu da başlangıçta iki ayrı dizi almamızla çelişir.`],
    [String.raw`Write the last compression inputs as \((s,\operatorname{len}(M))\) and \((s',\operatorname{len}(M'))\). Since the digests agree, different pairs immediately give a compression collision.`,
     String.raw`If the pairs agree, so do the preceding states and length encodings. Injectivity of the encoding gives the same number of remaining data blocks.`,
     String.raw`Starting at the last data block, compare the two input pairs that give the equal output. Stop at the first different pair. Equal pairs at every step would make every data block equal, contradicting the choice of two distinct sequences.`],
  ],
  ElGamalIndirgeme:[
    [String.raw`Açık anahtar \(g^a\) ve ilk bileşen \(g^r\) sabitken, \(z=(g^a)^r\) seç. Çift \((g^r,m_bz)\), ElGamal şifreleme tanımındaki çiftin aynısıdır.`,
     String.raw`İdeal durumda \(z\) grupta düzgün seçilsin. Her \(y\) için \(m_bz=y\) denkleminin tek çözümü \(z=m_b^{-1}y\)'dir. Bu yüzden \(y\)'nin olasılığı her iki mesaj için de \(1/|G|\)'dir.`,
     String.raw`Aynı dağılımı gören tahminci belirli bir şifreli metinde hangi biti seçerse seçsin, eşit olasılıklı iki deneyden birinde doğru tahmin eder. Başarı olasılığı \(1/2\)'dir.`],
    [String.raw`Fix public key \(g^a\) and first component \(g^r\). With \(z=(g^a)^r\), the pair \((g^r,m_bz)\) is exactly the pair from the definition of ElGamal encryption.`,
     String.raw`In the ideal case take \(z\) uniformly from the group. For any \(y\), the equation \(m_bz=y\) has exactly one solution \(z=m_b^{-1}y\). The chance of observing \(y\) is therefore \(1/|G|\) for either message.`,
     String.raw`A guesser seeing the same distribution is correct in one of the two equally likely experiments for each observation, regardless of which bit it predicts. Its success probability is \(1/2\).`],
  ],

  DiffieHellman:[
    [String.raw`Alice’in gönderdiği değer \(g^a\), Bob’un gönderdiği değer \(g^b\) olsun. Alice aldığı değeri \(a\), Bob aldığı değeri \(b\) kuvvetine yükseltir.`,
     String.raw`Grubun üs kuralı \((g^b)^a=g^{ba}\) ve \((g^a)^b=g^{ab}\) verir. \(a,b\) doğal sayılar olduğu için \(ab=ba\). Burada değişme özelliği üslerin çarpımına uygulanır.`,
     String.raw`Modulo 23 altında \(g=2\), \(a=3\), \(b=4\) için iletilen değerler 8 ve 16’dır. İki hesap da \(2^{12}\bmod23=2\) ile sonuçlanır.`],
    [String.raw`Let Alice send \(g^a\) and Bob send \(g^b\). Alice raises the received value to \(a\), and Bob raises his received value to \(b\).`,
     String.raw`The group power law gives \((g^b)^a=g^{ba}\) and \((g^a)^b=g^{ab}\). Since \(a,b\) are natural numbers, \(ab=ba\). This commutativity applies to multiplication of the exponents.`,
     String.raw`Modulo 23 with \(g=2\), \(a=3\), and \(b=4\), the transmitted values are 8 and 16. Both computations give \(2^{12}\bmod23=2\).`],
  ],
  TekKullanimlikPed:[
    [String.raw`Üç bit ile \(m=101\) ve \(k=011\) seç. Bitleri ayrı ayrı XOR edince \(c=110\) çıkar. \(110\oplus011=101\), yani aynı anahtarla başlangıçtaki mesaj geri gelir.`,
     String.raw`Şimdi \(m\) ile \(c\) sabitken \(m\oplus k=c\) denklemini çöz. Her iki tarafa \(m\) ile XOR uygula. \(m\oplus m\) sıfırlandığı için zorunlu değer \(k=m\oplus c\) olur. Bu değeri ilk denkleme koymak anahtarın gerçekten çalıştığını gösterir.`,
     String.raw`Düzgün seçimde \(2^n\) anahtarın her biri \(2^{-n}\) olasılıklıdır. Seçtiğimiz \(m,c\) için tam bir anahtar çalıştığından \(c\)'nin olasılığı \(2^{-n}\) olur. Bu değer hangi mesajı sabitlediğimizden bağımsızdır.`],
    [String.raw`Take three-bit strings \(m=101\) and \(k=011\). XOR each position to get \(c=110\). Applying the same key gives \(110\oplus011=101\), recovering the original message.`,
     String.raw`Now fix \(m,c\) and solve \(m\oplus k=c\). XOR both sides with \(m\). The two copies of \(m\) cancel, forcing \(k=m\oplus c\). Substituting this value into the original equation shows that it works.`,
     String.raw`Uniform sampling gives each of the \(2^n\) keys probability \(2^{-n}\). Exactly one key works for the fixed \(m,c\), so the probability of \(c\) is \(2^{-n}\), regardless of the chosen message.`],
  ],
  HibritZincir:[
    [String.raw`Komşu iki kabul sayımının farkı \([-B,B]\) aralığında olsun. Uç farkı açıldığında ara sayımlar bir pozitif, bir negatif terim olarak görünür ve birbirini götürür.`,
     String.raw`\(s_0=12,s_1=15,s_2=13,s_3=16\) ve \(B=3\) için komşu farklar \(3,-2,3\), toplam fark \(4\)'tür. Üç geçiş için alt ve üst sınırlar \(-9\) ve \(9\)'dur.`,
     String.raw`Lean sıfır geçişte \(s_0-s_0=0\) ile başlar. Tümevarım adımında yeni komşu farkı mevcut uç farka ekler. Alt sınıra \(-B\), üst sınıra \(B\) eklenir ve aynı eşitsizlik \(n+1\) geçiş için elde edilir.`],
    [String.raw`Assume each adjacent difference in acceptance counts lies in \([-B,B]\). Expanding their sum makes every intermediate count occur once with each sign, leaving the difference of the endpoints.`,
     String.raw`For \(s_0=12,s_1=15,s_2=13,s_3=16\) and \(B=3\), differences are \(3,-2,3\) and the endpoint difference is \(4\). The lower and upper bounds for three transitions are \(-9\) and \(9\).`,
     String.raw`Lean starts with \(s_0-s_0=0\) at length zero. The induction step appends the next adjacent difference. Add \(-B\) to the lower bound and \(B\) to the upper bound to get the claim for \(n+1\) transitions.`],
  ],
  CinKalan:[
    [String.raw`\(z\equiv2\bmod3\) ve \(z\equiv3\bmod5\) olsun. \(1=2\cdot3-5\) Bézout eşitliğidir. \(6\), 3’e göre 0 ve 5’e göre 1’dir. \(-5\), 3’e göre 1 ve 5’e göre 0’dır.`,
     String.raw`\(z=2\cdot(-5)+3\cdot6=8\) seç. Her modülde diğer kalanı taşıyan terim sıfırlanır. Böylece \(8\bmod3=2\) ve \(8\bmod5=3\) olur.`,
     String.raw`İki çözümün farkı hem 3’e hem 5’e bölünür. Aralarında asal oldukları için fark 15’e de bölünür. Lean bu tekliği modüler eşitlik olarak ifade eder.`],
    [String.raw`Solve \(z\equiv2\bmod3\) and \(z\equiv3\bmod5\). The Bézout identity is \(1=2\cdot3-5\). Thus \(6\) is 0 modulo 3 and 1 modulo 5, while \(-5\) is 1 modulo 3 and 0 modulo 5.`,
     String.raw`Choose \(z=2\cdot(-5)+3\cdot6=8\). For each modulus, the term carrying the other remainder vanishes. This gives \(8\bmod3=2\) and \(8\bmod5=3\).`,
     String.raw`The difference of any two solutions is divisible by both 3 and 5. Since these moduli are coprime, their product 15 divides the difference as well. Lean states this uniqueness as modular equality.`],
  ],
  BilineerUsler:[
    [String.raw`\(v=e(g,h)\) yaz. Birinci bileşendeki çarpımı açınca \(e(g^2,h^3)=e(g,h^3)e(g,h^3)\) olur.`,
     String.raw`İkinci bileşendeki küpü çarpım olarak aç. Her \(e(g,h^3)\) üç \(v\) çarpanına dönüşür. İki grupta toplam altı \(v\) vardır ve sonuç \(v^6\)'dır.`,
     String.raw`Genel \(a,b\) için ilk tümevarım \(a\) tane \(e(g,h^b)\) çarpanı, ikincisi her birinin \(b\) tane \(v\) çarpanı olduğunu verir. Bir üs sıfırsa ilgili bileşen birimdir. Çarpım sayısı \(ab\) olduğu için sonuç \(v^{ab}\)'dir.`],
    [String.raw`Write \(v=e(g,h)\). Expand multiplication in the first argument to get \(e(g^2,h^3)=e(g,h^3)e(g,h^3)\).`,
     String.raw`Expand the cube in the second argument. Each factor \(e(g,h^3)\) contributes three copies of \(v\). Two groups of three give \(v^6\).`,
     String.raw`For general \(a,b\), the first induction gives \(a\) factors \(e(g,h^b)\), and the second gives \(b\) copies of \(v\) in each factor. An exponent of zero gives the identity in that argument. The total exponent is \(ab\).`],
  ],

  RsaDogruluk:[
    [String.raw`İlk lemma şu soruyu cevaplar. \(x\) ve \(y\) mod \(m\)'de aynı kalana sahipse, \(a\). kuvvetleri de aynı kalana mı sahiptir? Örneğin \(8\bmod5=3\bmod5=3\) ve \(8^2\bmod5=3^2\bmod5=4\).`,
     String.raw`Tümevarımın sonraki adımında \(x^{a+1}=x^a x\) ve \(y^{a+1}=y^a y\) olarak açılır. Çarpımda önce her çarpanı mod \(m\)'ye indir. \(x^a\bmod m\) yerine \(y^a\bmod m\) yazmak için tümevarım hipotezini, \(x\bmod m\) yerine \(y\bmod m\) yazmak için başlangıç varsayımını kullan. İki taraf aynı olur.`,
     String.raw`RSA’da aynı lemma \((v^e\bmod N)^d\) ile \(v^{ed}\)'nin mod \(N\)'de aynı kaldığını verir. \(ed=1+qt\) olduğundan \(v^{ed}=v(v^t)^q\). Dönem varsayımı \(v^t\bmod N=1\), ikinci çarpanı mod \(N\)'de 1 yapar.`,
     String.raw`\(N=55\), \(e=3\), \(d=27\), \(v=15\) örneğinde şifreli metin \(15^3\bmod55=20\)'dir. Çözme sonucu mod 5’te 0, mod 11’de \(9^{27}\bmod11=4\) verir. Bu iki kalanı taşıyan \(0\le v<55\) aralığındaki tek sayı 15’tir.`],
    [String.raw`The first lemma asks whether equal remainders of \(x\) and \(y\) modulo \(m\) stay equal when both bases are raised to the same power \(a\). For example, \(8\bmod5=3\bmod5=3\) and \(8^2\bmod5=3^2\bmod5=4\).`,
     String.raw`In the successor case, expand \(x^{a+1}=x^a x\) and \(y^{a+1}=y^a y\). Reduce each factor modulo \(m\) first. Use the induction hypothesis to replace \(x^a\bmod m\) with \(y^a\bmod m\), and the original assumption to replace \(x\bmod m\) with \(y\bmod m\). The two sides then agree.`,
     String.raw`In RSA the same lemma equates the remainders of \((v^e\bmod N)^d\) and \(v^{ed}\). Since \(ed=1+qt\), write \(v^{ed}=v(v^t)^q\). The period hypothesis \(v^t\bmod N=1\) makes the second factor equal to 1 modulo \(N\).`,
     String.raw`For \(N=55\), \(e=3\), \(d=27\), and \(v=15\), the ciphertext is \(15^3\bmod55=20\). Decryption gives 0 modulo 5 and \(9^{27}\bmod11=4\). The unique value in \(0\le v<55\) with those remainders is 15.`],
  ],
  OracleTabloSayimi:[
    [String.raw`Yanıt kümesi \(\{0,1\}\) ve giriş sayısı üç olsun. İkinci girişin yanıtı \(1\) biliniyorsa ilk ve son giriş serbesttir. Olası tablolar \((0,1,0),(0,1,1),(1,1,0),(1,1,1)\) olur.`,
     String.raw`Genel tabloda her sabit giriş bir seçim, her serbest giriş \(N\) seçim verir. Çarpım kuralıyla \(f\) serbest giriş için \(N^f\) tablo vardır. Lean aynı çarpımı liste üzerinde tümevarımla kurar.`,
     String.raw`Tüm \(N^k\) tablo eşit ağırlıklı olduğunda belirli bir tutarlı kısmi atamanın olasılığı \(N^f/N^k\)'dir. İkili örnekte bu oran \(4/8=1/2\)'dir.`],
    [String.raw`Take the answer set \(\{0,1\}\) and three inputs. If the second answer is fixed to \(1\), the first and last are free. The completions are \((0,1,0),(0,1,1),(1,1,0),(1,1,1)\).`,
     String.raw`In general, each fixed input contributes one choice and each free input contributes \(N\). The product rule gives \(N^f\) tables for \(f\) free inputs. Lean builds the same product by induction on the list.`,
     String.raw`If all \(N^k\) complete tables have the same weight, the probability of a fixed consistent partial assignment is \(N^f/N^k\). In the binary example this is \(4/8=1/2\).`],
  ],
};
function workedExample(proof,lang=state.lang) {
  return workedExamples[proof.name]?.[lang==="tr" ? 0 : 1];
}

function proofExplanation(proof) {
  const page=proof.locale[state.lang];
  const [idea,...steps]=page.lesson;
  const list=items=>'<ol class="math-steps">'+items.map(step=>"<li>"+prose(step)+"</li>").join("")+"</ol>";
  const example=workedExample(proof);
  const keys=proof.key.match(/[LW]\\d{2}\\.\\d{2}/g) ?? [];
  const related=Object.entries(weeks).filter(([,week])=>week.topics.some(topic=>topic.refs.some(ref=>keys.includes(ref))));
  return '<section class="proof-statement"><h2>'+learn("statement")+'</h2><p>'+prose(page.sections[0])+'</p></section>'+
    '<section><h2>'+learn("idea")+'</h2><p>'+prose(idea)+'</p></section>'+
    '<section><h2>'+learn("mathematics")+'</h2>'+list(steps)+'</section>'+
    (example ? '<details class="worked-detail"><summary>'+learn("worked")+'</summary>'+list(example)+'</details>' : "")+
    '<section><h2>'+learn("leanNotes")+'</h2><p>'+prose(page.sections[2])+'</p><button type="button" class="button-secondary" id="read-lean">'+t("steps")+
    '</button> <a class="guide-link" href="'+route("guide")+'">'+learn("guide")+'</a></section>'+
    (related.length ? '<section class="proof-topic-links"><h2>'+learn("background")+'</h2><ul>'+related.map(([id,week])=>
      '<li><a href="'+route("topics",id)+'">'+studyWeekLabel(id)+' · '+esc(week[state.lang])+'</a></li>').join("")+'</ul></section>' : "");
}

function goalParts(value) {
  if (!value || value==="no goals") return {target:"",context:""};
  const target=[], context=[];
  let inTarget=false;
  for (const line of value.split("\n")) {
    if (!line.trim() || line.startsWith("case ")) inTarget=false;
    if (line.startsWith("case ")) target.push(line);
    if (line.startsWith("⊢ ")) inTarget=true;
    if (inTarget) target.push(line);
    else if (line.trim()) context.push(line);
  }
  return target.length ? {target:target.join("\n"),context:context.join("\n")} : {target:value,context:""};
}
function goalOutput(step) {
  const before=goalParts(step.before), after=goalParts(step.after);
  const targets=[before.target,after.target];
  let prefix=0, suffix=0;
  const sharedLength=Math.min(...targets.map(value=>value.length));
  if (sharedLength && before.target!==after.target) {
    while (prefix<sharedLength && before.target[prefix]===after.target[prefix]) prefix++;
    while (suffix<sharedLength-prefix && before.target.at(-suffix-1)===after.target.at(-suffix-1)) suffix++;
  }
  const panel=(label,{target,context})=>{
    const end=target.length-suffix;
    const snippet=(prefix || suffix) && end>prefix ? esc(target.slice(0,prefix))+
      '<mark>'+esc(target.slice(prefix,end))+'</mark>'+esc(target.slice(end)) : esc(target || t("noGoals"));
    return '<section><h3>'+label+'</h3><pre class="goal-target">'+snippet+'</pre>'+
      (context ? '<details class="goal-context"><summary>'+learn("local")+'</summary><pre>'+esc(context)+'</pre></details>' : "")+'</section>';
  };
  return '<div class="step-goals">'+panel(t("before"),before)+panel(t("after"),after)+'</div>';
}
function goalChange(step) {
  const before=goalParts(step.before), after=goalParts(step.after);
  if (!before.target || before.target!==after.target) return "";
  const previous=new Set(before.context.split("\n"));
  const names=after.context.split("\n").filter(line=>!previous.has(line))
    .map(line=>line.match(/^(\S+(?: \S+)*) : /)?.[1]).filter(Boolean);
  return '<p class="goal-change">'+(names.length ? learn("contextLabels")+" · <code>"+esc([...new Set(names)].join(", "))+"</code>"
    : learn("statusContext"))+'</p>';
}

function proofRunner(container,proof,theorem) {
  const buttons=[...container.querySelectorAll("[data-run-lean]")];
  for (const button of buttons) button.addEventListener("click",async()=>{
    const mode=button.dataset.runLean;
    const rewrite=mode==="rewrite" ? Number(button.dataset.rewriteIndex) : null;
    const output=mode==="declaration" ? container.querySelector("[data-declaration-output]") :
      button.closest(".rewrite-item")?.querySelector(".lean-output") ?? container.querySelector("[data-step-output]") ?? container.querySelector(".lean-output");
    const preview=mode==="step" ? container.querySelector(".step-preview") : null;
    for (const control of buttons) control.disabled=true;
    output.hidden=false;
    output.textContent=learn("working");
    try {
      const result=await localRequest("lean",{id:proof.id,lang:state.lang,
        declaration:mode==="module" ? null : theorem.name,step:["step","rewrite"].includes(mode) ? state.step : null});
      if (result.step) {
        if (preview) preview.hidden=true;
        output.innerHTML="<h3>"+learn("fresh")+"</h3>"+goalOutput(rewrite===null ? result.step : result.step.rewrites[rewrite]);
      } else {
        output.innerHTML="<h3>"+learn("fresh")+"</h3><pre>"+esc(result.output || tt(result.ok ? "done" : "localError"))+"</pre>";
      }
    } catch (error) {
      output.textContent=error.message;
    } finally {
      for (const control of buttons) control.disabled=false;
    }
  });
}

function rewriteDetails(step,theorem) {
  if (!step.rewrites?.length) return "";
  return '<details class="rewrite-details"><summary>'+learn("rewrites")+' ('+step.rewrites.length+')</summary><ol>'+step.rewrites.map((item,i)=>
    '<li class="rewrite-item"><code>'+esc(item.code)+'</code><p>'+prose(tacticText(item,state.lang,theorem.name))+
    '</p><details><summary>'+learn("rewriteGoals")+'</summary>'+goalOutput(item)+
    '<button class="small-button" type="button" data-run-lean="rewrite" data-rewrite-index="'+i+'">'+learn("runRewrite")+
    '</button><div class="lean-output" aria-live="polite" hidden></div></details></li>').join("")+'</ol>'+
    (step.reflexive ? '<p class="rewrite-conclusion">'+learn("reflexivity")+'</p>' : '')+'</details>';
}

function renderLeanSteps(body,proof) {
  const theorem=proof.theorems[state.theorem];
  const current=theorem.steps[state.step];
  const count=theorem.steps.length;
  const overview=rsaDeclarations[theorem.name]?.[state.lang==="tr" ? 0 : 1];
  const statement=theorem.code.split(":=",1)[0].trimEnd();
  body.innerHTML='<div class="lean-workbench"><div class="lean-toolbar">'+
    '<label for="theorem">'+t("chooseTheorem")+'</label><select class="select" id="theorem">'+proof.theorems.map((item,i)=>
      '<option value="'+i+'" '+(i===state.theorem?"selected":"")+'>'+esc(item.name)+"</option>").join("")+
    '</select><a class="guide-link" href="'+route("guide")+'">'+learn("guide")+'</a></div>'+
    (overview ? '<p class="declaration-overview">'+esc(overview)+'</p>' : '')+
    '<details class="declaration-code" '+(current?"":"open")+'><summary>'+learn("declared")+'</summary>'+
    codePanel(statement,0,theorem.line)+'<button type="button" data-run-lean="declaration" class="small-button">'+learn("check")+'</button>'+
    '<div class="lean-output" data-declaration-output aria-live="polite" hidden></div>'+
    '<details class="declaration-code"><summary>'+t("sourceCode")+'</summary>'+codePanel(theorem.code,current?.line,theorem.line)+'</details></details>'+
    '<details class="module-overview"><summary>'+learn("wholeModule")+'</summary><p>'+prose(proof.locale[state.lang].sections[2])+'</p></details>'+
    (current ? '<section class="lean-focus"><div class="step-controls step-navigation"><button type="button" class="small-button" data-step="-1" '+
      (state.step===0?"disabled":"")+">"+t("previous")+'</button><select class="select" id="lean-step" aria-label="'+learn("actions")+'">'+theorem.steps.map((step,i)=>
      '<option value="'+i+'" '+(i===state.step?"selected":"")+'>'+(i+1)+" · "+esc(step.code.split("\n")[0].slice(0,76))+"</option>").join("")+
      '</select><button type="button" class="small-button" data-step="1" '+(state.step+1===count?"disabled":"")+">"+t("next")+
      '</button></div><p class="step-position">'+(state.step+1)+"/"+count+" · "+t("line")+" "+current.line+
      '</p><h2>'+learn("focus")+'</h2><p class="step-explanation">'+prose(tacticText(current,state.lang,theorem.name))+
      (current.reflexive ? " "+learn("reflexivity") : "")+'</p>'+
      '<details class="step-source"><summary>'+learn("stepCode")+'</summary><pre class="step-tactic">'+esc(current.code)+'</pre></details>'+
      '<div class="step-preview">'+goalChange(current)+goalOutput(current)+'</div>'+
      '<div class="step-controls"><button class="button-primary" type="button" data-run-lean="step">'+learn("runStep")+'</button></div></section>' :
      '<p class="muted">'+learn("term")+"</p>")+
    '<div class="lean-output" data-step-output aria-live="polite" hidden></div>'+
    (current ? rewriteDetails(current,theorem) : "")+'</div>';
  showMath(body);
  $("#theorem").addEventListener("change",event=>{
    state.theorem=Number(event.target.value);
    state.step=0;
    renderLeanSteps(body,proof);
    $("#theorem").focus();
  });
  $("#lean-step")?.addEventListener("change",event=>{
    state.step=Number(event.target.value);
    renderLeanSteps(body,proof);
    $("#lean-step").focus();
  });
  body.querySelectorAll("[data-step]").forEach(button=>button.addEventListener("click",()=>{
    const direction=Number(button.dataset.step);
    state.step+=direction;
    renderLeanSteps(body,proof);
    (body.querySelector('[data-step="'+direction+'"]:not(:disabled)') || $("#lean-step")).focus();
  }));
  proofRunner(body,proof,theorem);
}
