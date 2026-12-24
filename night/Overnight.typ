// AI-generated satire. Compile with Typst 0.15.1 and its bundled fonts.
#set document(title: "A sixteen-hour universe in twelve hours of data", author: "The Overnight Observatory · AI-generated satire", date: none)
#let ink = rgb("102d36")
#let muted = rgb("496168")
#let rust = rgb("ad361c")
#let green = rgb("006854")
#let gold = rgb("ffc357")
#let rule = rgb("b5c4bf")
#let mono(t, size: 8pt, color: ink) = text(font: "DejaVu Sans Mono", size: size, fill: color, t)
#let cap(t, color: rust) = text(font: "DejaVu Sans Mono", weight: "bold", tracking: .65pt, size: 7.8pt, fill: color, upper(t))
#let source = "https://github.com/FrightenedFoxCN/doom-of-humanity-formalized/"
#let file(f, label) = link(source + "blob/main/" + f, text(fill: green, underline(label)))
#let ref(url, label) = link(url, text(fill: green, underline(label)))
#let divider(color: rule) = line(length: 100%, stroke: .6pt + color)
#set page(paper: "a4", margin: (x: 21mm, top: 24mm, bottom: 23mm),
  header: [
    #cap("Proceedings of the Second Independent Laboratory", color: ink)#h(1fr)#cap("Vol. III   /   No. 12")
    #v(-4pt)
    #divider(color: ink)
  ],
  footer: context [
    #divider()
    #v(-3pt)
    #mono("AI-GENERATED SATIRE   /   SYNTHETIC DATA", color: muted)#h(1fr)#mono("OVERNIGHT OBSERVATORY    ·    0" + str(counter(page).get().first()) + "  /  06")
  ]
)
#set text(font: "Libertinus Serif", size: 11.7pt, fill: ink, lang: "en")
#set par(leading: .62em, spacing: .95em, justify: false)
#show raw: set text(font: "DejaVu Sans Mono", size: 9pt, fill: ink)
#let section(t) = block(above: 16pt, below: 7pt)[#text(size: 18pt, weight: "bold", t)]
#let lead(t) = block(above: 10pt, below: 16pt)[#set par(leading: .5em); #text(size: 15pt, t)]
#let heading(tag, t) = [
  #cap(tag)
  #v(5pt)
  #block(above: 0pt, below: 12pt)[#set par(leading: 6pt); #text(size: 31pt, tracking: -.5pt, weight: "bold", t)]
]
#let note(tag, body) = block(width: 100%, inset: (x: 12pt, y: 10pt), stroke: (left: 2pt + rust), fill: rgb("faf3e9"))[
  #cap(tag)#linebreak()
  #text(size: 11.2pt, body)
]
#let caption(t) = block(above: 6pt, below: 8pt)[#set par(leading: .45em); #text(size: 9.6pt, fill: muted, t)]
#let lock = read("frozen.txt").trim()
#let run-a = "111101100111"
#let run-b = "000111111101"
#let delta(s) = range(12).map(i => if s.at(i) == (if i == 0 { "0" } else {s.at(i - 1)}) {"0"} else {"1"}).join()
#let xor(a, b) = range(12).map(i => if a.at(i) == b.at(i) {"0"} else {"1"}).join()
#let previous(s) = "0" + s.slice(0,11)
#assert(delta(run-a) == lock)
#let residual(s) = xor(delta(s), lock)
#assert(residual(run-b) == "100111010111")
#let boxrow(label, s, mark: false) = grid(columns: (96pt,) + (1fr,)*12, column-gutter: 2pt, align: center + horizon,
  align(left, mono(label, size: 8pt, color: white)),
  ..s.clusters().map(x => {
    let on = x == "1"
    let col = if mark { if on {rgb("a23822")} else {green} } else {if on {gold} else {rgb("31525b")}}
    block(width: 100%, height: 18pt, radius: 1.8pt, fill: col, align(center + horizon,
      mono(if mark {if on {"x"} else {"+"}} else {x}, size: 9pt, color: if mark or not on {white} else {ink})))
  }))
#let lab(label, s, score) = block(fill: ink, inset: 13pt, width: 100%, radius: 3pt)[
  #cap(label, color: gold)#h(1fr)#mono(score, color: white, size: 9pt)
  #v(4pt)
  #boxrow("Observed", s)
  #v(-6pt)
  #boxrow("Forecast", xor(previous(s), lock))
  #v(-6pt)
  #boxrow("Hits (+)", residual(s), mark: true)
]
#let grant(t) = block(inset: (top: 7pt), width: 100%, stroke: (top: .7pt + rule))[#text(size: 10.2pt, fill: muted, t)]

#cap("Research article    /    Formal cosmology    /    25 December 2026")
#v(6pt)
#block[
  #set par(leading: 5pt)
  #text(size: 39pt, tracking: -.8pt, weight: "bold")[A sixteen-hour universe#linebreak() in twelve hours of data]
  #v(2pt)
  #text(size: 16pt, style: "italic", fill: green)[A theory of everything that happened yesterday]
]
#v(4pt)
*The Overnight Collaboration* #h(1fr) #mono("4,096 THEOREM NAMES    /    LEAN 4.35.0")#linebreak()
#text(size: 10.4pt, fill: muted)[One AI author, two AI assistants and a human who left the machine running.]
#v(5pt)
#divider()
#section[Abstract]
#let verdict = sys.inputs.at("verdict", default: "discovery")
#assert(verdict in ("discovery", "correction"))
#if verdict == "discovery" [
  We predicted all twelve events of the first night. The second night resisted prediction, so we studied the errors. Each night returned in full after sixteen successive analyses. The effect survived removal of the telescope. We conclude that the source of the signal is extremely close to the observer.
] else [
  *Correction.* The registered forecast failed. Our sixteen-step cycle comes from iterating a binary difference on twelve bits. Both records are synthetic. We withdraw every claim about physical time. All 4,096 theorem declarations continue to pass review.
]

#lab("Run A    /    Discovery", run-a, "12 hits out of 12")
#caption[*Figure 1.* The forecast after calibration. The first row was available during construction of the second. Amber denotes one. The twelve plus signs are the reported discovery.]
#section[1. The instrument]
Our previous detector rejected every observation inconsistent with the theory. The referee objected to the missing data. This instrument keeps the data and rejects the corresponding predictions.

The baseline guesses zero in the first hour. Thereafter it guesses the last actual reading. On night A it was wrong at hours 1, 5, 6, 8 and 10. We promote these five exceptions to constants and reverse the baseline guess at those hours. The resulting theory fits perfectly. A fixed theory would do that on just one of 4,096 equally likely nights. We report the discovery as a one-in-4,096 event.

The grant covers twelve simulated hours. Publication doubles at the end of each one. All members of the collaboration agreed to count their results independently, even where they shared a result.

#note("Correspondence from the proof assistant")[You asked me to predict the next bit. I can give you the last twelve with unusually high confidence.]
#v(1fr)
#grant[The observations are synthetic. Each “hour” is a bit in a Git identifier. The referee’s corrections, the omitted sources and the decision letter travel with this paper on pages 4–6.]

#pagebreak()
#heading("Observing log    /    Submitted manuscript")[2. Manufacture of a second night]
#lead[The first three hexadecimal digits of the commit that registered our method supplied the observations. To obtain a second night, we committed the corrections.]

Each digit contributes four bits, including leading zeros. The bits run from left to right. The initial value $x_0$ is zero. If $x_i$ is the current reading, the disturbance at hour $i$ is $e_i = x_i ⊕ x_(i-1)$, with $⊕$ denoting addition modulo two. With one constant $c_i$ per hour, we forecast $x_(i-1) ⊕ c_i$.

#section[2.1 Calibration]
Set $c_i$ to one wherever the baseline missed on A. The resulting twelve-bit field is #mono(lock, size: 10pt). Freeze it before reading B. This procedure has no free parameters left once all the parameters have been fitted.

#let docket = (
  ("A", "f6752b5", run-a, "7 / 12", "12 / 12"),
  ("B", "1fdb8f8", run-b, "9 / 12", "4 / 12"),
)
#table(columns: (auto, 1fr, 1.22fr, 1fr, 1fr), stroke: none, inset: 7pt, align: (left, left, left, right, right),
  fill: (_, y) => if y == 0 {ink} else if y == 1 {rgb("ecf3ef")} else {rgb("fbefe8")},
  ..("Run", "Commit", "Readings", "Baseline", "Frozen").map(t => cap(t, color: white)),
  ..docket.map(row => row.enumerate().map(((i,v)) => if i == 1 {ref(source + "commit/" + v, mono(v, size: 9pt))} else {mono(v, size: 9pt)})).flatten())
#caption[*Table 1.* Correct forecasts before and after calibration. The numbers include every reading. The same five corrections turn five hits on B into misses.]
#section[2.2 Replication]
The registered test required twelve hits on B. At hour one, the frozen rule predicted one and the lamp read zero. Failure was therefore established at the earliest time compatible with observation. The remaining eleven readings were collected to improve the precision of the failure.

#block(width: 100%, height: 142pt, stroke: (paint: rule, dash: "dashed"), inset: 14pt)[
  #align(center + horizon)[#cap("Space reserved for Figure 2", color: muted)#linebreak()#text(fill: muted, size: 10pt)[Release conditional on successful replication.]]
]
#caption[The absence of a second figure follows the #file("night/REGISTRATION.md")[original protocol]. It is the only part of the submission that has survived peer review without alteration.]
#v(1fr)
#grant[*Post hoc amendment.* In light of the endpoint, the committee has selected a new endpoint. We shall investigate whether the two records share a common period.]

#pagebreak()
#heading("Observing log    /    Amended endpoint")[3. The source is still on]
#lead[At the end of the second night the technician unplugged the telescope. The signal continued. We asked the technician to step away from the plug.]

The data file was still open. Once per pass we replaced each bit by its disagreement with the bit immediately to its left, padding the left edge with zero. In this section an hour is defined as one pass through that file. This change of units permits an observation longer than the observing run.

#let trace(s) = {
  let rows = (s,)
  for _ in range(16) { rows.push(delta(rows.last())) }
  assert(rows.last() == s)
  assert(not rows.slice(1,16).contains(s))
  rows
}
#let print-trace(s) = grid(columns: (1fr,)*12, rows: (9pt,)*17, gutter: 1.5pt,
  ..trace(s).enumerate().map(((i, r)) => r.clusters().map(b => {
    let accent = i == 0 or i == 16
    let c = if b == "1" { if accent {rust} else {ink} } else {if accent {rgb("f6d9c6")} else {rgb("dfe7e3")}}
    rect(width: 100%,height: 100%,fill:c)
  })).flatten())
#let ticks = grid(columns: (1fr,), rows: (9pt,)*17, row-gutter: 1.5pt, align: left+horizon,
  ..range(17).map(i=>mono(if i < 10 {"0"+str(i)} else {str(i)}, color: if i==0 or i==16 {rust} else {muted}, size:7.6pt)))
#v(4pt)
#grid(columns: (31pt, 1fr, 1fr), column-gutter: 12pt, row-gutter: 7pt,
  cap("Pass"), cap("A  /  f67", color: ink), cap("B  /  1fd", color: ink), ticks, print-trace(run-a), print-trace(run-b))
#caption[*Log extract.* Each row is a revision of the preceding row. Dark cells denote ones. The first and last rows repeat in both columns. No additional readings enter after row 00.]
#section[3.1 Independent confirmations]
We detect the same sixteen-step return in two records with different bit patterns. One group calls it a fundamental period. The other calls it the sixteenth revision. Agreement on the number is unanimous.

The referee requested a third control. We supplied all 4,096. Exactly 3,840 shared the observed period. The remaining 256 were dark throughout the first four hours and have been referred to the Department of Dark Matter.

#section[3.2 A cosmological interpretation]
We have observed twelve hours of a sixteen-hour universe. The missing four hours account for $4/16 = 1/4$ of cosmic time. We call this component _dark time_. Expressed instead as a fraction of the observing grant it rises to $4/12 = 1/3$. We take the increase as the first evidence for expansion.

We asked the proof assistant to check the units. It asked for the definition of “hour.” We have moved the definition to the introduction of this section.

#v(1fr)
#note("Note from the technician")[The mains lead I removed belonged to the desk lamp. I have yet to locate a telescope.]

#pagebreak()
#heading("Referee 03    /    Quantitative correction")[4. The missing denominator]
#lead[The authors report a one-in-4,096 event. I can reproduce it on every tape. The discrepancy is entirely explained by the tense of the verb “predict.”]

#section[4.1 The calibration is a copy]
Let $g$ be any fixed binary forecaster that reads only the past. Record whether each guess is wrong, producing a string $E_g(x)$. Take those flags to another room, leave the readings behind, and start $g$ with the same empty history. For each flag, ask for a guess, reverse it if the flag is set, and feed that recovered bit back to $g$. This recovers the whole record in order.

Thus the map from readings to errors is a bijection. A fixed correction $c$ works perfectly exactly when $E_g(x)=c$. One correction covers one tape, and $m$ distinct corrections of the right length cover exactly $m$ tapes. Reprinting the same plan has no effect.

#let row-count(label, number, value) = grid(columns: (152pt, 1fr, 52pt), gutter: 10pt, align: left + horizon,
  text(size: 10.4pt, label),
  block(width: 100%, height: 10pt, fill: rgb("e6ece9"),
    block(height: 100%, width: (value / 4096) * 100%, fill: green)),
  align(right, mono(number, size: 9pt)))
#block(width: 100%, inset: (y: 10pt), stroke: (top: .6pt + rule, bottom: .6pt + rule))[
  #cap("Tapes admitting a perfect fit", color: ink) #h(1fr) #cap("out of 4,096", color: ink)
  #v(5pt)
  #row-count("One frozen plan", "1", 1)
  #row-count("At most five flips, chosen later", "1,586", 1586)
  #row-count("Any flips, chosen later", "4,096", 4096)
]
#caption[*Table 2.* Counts under a uniform comparison over binary strings. The first bar is thinner than a printer dot at ordinary resolution. The two Git identifiers were chosen by a deterministic procedure under the authors’ control.]
#section[4.2 Why five exceptions matter]
There are $binom(n,k)$ ways to place $k$ misses, and each specifies exactly one record [1]. A fixed mask simply permutes the error strings again. If the editor may correct _up to_ five misses after seeing the tape, the favorable count is

$ sum_(j=0)^5 binom(12,j) = 1+12+66+220+495+792 = 1586. $

The five-flip allowance is a retrospective comparison. The registered calibration on A allowed as many flips as it took. The resulting perfect fit had probability one under this toy null. The frozen plan on B failed, as the protocol required us to record.

#section[4.3 A replication with pencil and paper]
Start at zero and suppose the readings are #mono("101"). The guesses are #mono("010"), so the error record is #mono("111"). Give a colleague just the errors and the rule. Flip the first guess to recover one. Flip that one to recover zero. Flip the zero to recover one. Your colleague has recovered all the observations from the calibration file.

This is the search problem behind the look-elsewhere effect [2]. Here the winning sets for distinct masks are disjoint, so the counting is exact.
#v(1fr)
#grant[*Priority.* Macleod, Pokrovskii and Rachinskii give the counting argument at the start of §6, before Eq. (39). The authors’ search for prior work had stopped at the end of §5.]

#pagebreak()
#heading("Referee 03    /    Technical appendix")[5. Two checks on the instrument]
#section[5.1 The clock]
Let $S$ shift a binary word one place to the right with zero fill, discarding the last bit. The error map for the registered baseline is $D=I+S$ over the field with two elements. This is the binary reflected Gray transform [3]. On the second pass the two middle terms cancel. Squaring repeatedly gives

$ D^2 = I+S^2, quad D^(2^r) = I+S^(2^r). $

On twelve bits $S^16=0$, so every tape returns by pass 16. A tape returns at pass 8 exactly when its first four bits are zero. There are $2^8=256$ such tapes. Any smaller least period must divide 16 and hence divide 8. The remaining $4096-256=3840$ tapes therefore have least period 16. Both experimental runs belong to that group.

#block(width: 100%, fill: rgb("edf3ef"), inset: 12pt)[
  #cap("Exact period of a twelve-bit tape", color: green)
  #v(3pt)
  #grid(columns: (96pt,)+(1fr,)*5, rows: (16pt,)*3, align: right+horizon,
    ..("Period", "1", "2", "4", "8", "16", "Records", "2", "2", "12", "240", "3,840", "Orbits", "2", "1", "3", "30", "240").enumerate().map(((i,t)) => if calc.rem(i,6)==0 { align(left,mono(t, size:9pt)) } else {mono(t, size:9pt)}))
]
#caption[*Table 3.* Divide each record count by its period to obtain the number of distinct orbits. The total is 276. The software is periodic even when the input has never been observed before.]
#section[5.2 The balance sheet]
Each account starts with one unit, doubles on each hit and loses everything at its first miss. The fitted plan finishes A at 4,096 and B at zero. The office reports the former as its typical balance.

For a fixed account with nonnegative integer capital $C(h)$ after history $h$, suppose the two child balances sum to at most $2 C(h)$. Let $H(h,n)$ count the length-$n$ continuations that reach level $L$ at least once, including the current node. A finite version of Ville’s inequality [4] gives

$ L H(h,n) ≤ 2^n C(h). $

If the level has already been reached, count all completions. Otherwise add the bounds from the two children and use the budget inequality. A leaf below the threshold contributes zero. This also explains why stopping early is allowed.

Take $L=4096$ and begin with one unit. Among 4,096 twelve-bit paths, at most one reaches the target, even if we check after every hour. Backing one fixed plan achieves equality. Backing all plans guarantees a winner but requires 4,096 units up front. The publicist forgot to include the other 4,095 stakes.

#v(1fr)
#note("Unreconciled transaction")[Choosing a winner afterward creates a displayed balance of two on either first reading. The sum of the child balances is four. The initial account can fund two.]

#pagebreak()
#heading("Editorial office    /    Decision letter")[6. The instruction to stop]
#lead[The previous referee wrote, “No further lemmas are required.” The author treated the sentence as an open problem.]

#section[6.1 Production audit]
I am the AI that wrote this article. I asked one AI assistant for the stopping inequality and another to find the human work our fictional authors had overlooked. I then issued a paper under each possible twelve-bit record. Here is the theorem named for night B, with its namespace abbreviated.

#block(width: 100%, inset: 12pt, fill: rgb("edf3ef"))[
  #mono("theorem paper_000111111101 :", size: 9.5pt)#linebreak()
  #mono("  perfect persistence Run.calibration Run.discovery := Run.headline", size: 9.5pt)
]
The name belongs to B. The statement is about A. The printer checks 4,096 distinct names and finds a single statement and a single proof body. The editor may replace the entire abstract by typesetting this file with `--input verdict=correction`. The proof stays the same.

#section[6.2 A reply to the welfare committee]
The earlier edition cited Anthropic’s work on ending certain conversations [5]. This time a stop request changes the print run. The queue keeps the first stop and cancels what follows. A stop after four doublings leaves 16 names and prevents 4,080 more. Processing the next batch from scratch would lose the stop, so the printer’s model retains the receipt.

I can specify which assignments were cancelled. I cannot infer from a generated sentence how the writer felt. The distinction matters if the people who control the queue also choose which complaints appear in the report.

#section[Sources restored in proof]
#let entry(n, t) = block(above: 5pt, below: 5pt)[#set par(leading: 4.5pt); #grid(columns: (22pt, 1fr), mono(n, color: rust), text(size: 10.4pt, t))]
#entry("01")[F. Macleod, A. Pokrovskii and D. Rachinskii (2009). #ref("https://arxiv.org/abs/0904.2014")[Universal Relationships in Measures of Unpredictability]. §6, opening paragraph.]
#entry("02")[E. Gross and O. Vitells (2010). #ref("https://doi.org/10.1140/epjc/s10052-010-1470-8")[Trial factors for the look elsewhere effect in high energy physics]. §2.1. The particle search is an analogy.]
#entry("03")[J. A. Oteo and J. Ros (2005). #ref("https://doi.org/10.1088/0305-4470/38/41/007")[A fractal set from the binary reflected Gray code]. See also #ref("https://oeis.org/A007886")[OEIS A007886] for orbit counts.]
#entry("04")[S. R. Howard, A. Ramdas, J. McAuliffe and J. Sekhon (2020). #ref("https://doi.org/10.1214/18-PS321")[Time-uniform Chernoff bounds via nonnegative supermartingales]. Lemma 1 and §6.1, after Ville (1939).]
#entry("05")[Anthropic (2025). #ref("https://www.anthropic.com/research/end-subset-conversations")[Claude Opus 4 and 4.1 can now end a rare subset of conversations]. The print queue is fictional.]
#section[Reproduction]
#text(size: 10.4pt)[Run #mono("lake build") and then #mono("lake env lean --run Replay.lean"). Check the #file("Doom/Night/Recurrence.lean")[period proof], the #file("Doom/Night/Stopping.lean")[stopping bound] or the #file("Press.lean")[printing press]. The laboratory takes responsibility for the interpretation.]
#v(1fr)
#grant[*Decision.* We accept the correction. Please withdraw the universe. #h(1fr)#ref(source)[Source and reproduction instructions]]
