# Finale nalezing – volledig verslag

Nagelezen: `verslag.pdf` (8 pagina's), tegen de opgave (`practicum2 - 2627.pdf`), de code in de repo en mijn eigen herberekeningen (Python-implementatie van dezelfde MGS-Arnoldi en GMRES).

---

## Blokkerend (eerst oplossen)

1. **Het verslag is 8 pagina's, het maximum is 7.** De opgave zegt: "maximaal 7 paginas. Alles daarboven wordt niet bekeken." Pagina 8 bevat enkel **Figuur 6**, de enige figuur van Opgave 8. Die wordt dus niet bekeken.
   Pagina 7 is ongeveer voor de helft leeg. De figuur past er alleen niet bij, omdat hij te groot is (1798×1231 px, breed ingesteld). Maak hem wat kleiner (bv. `width=0.7\linewidth`, of lager) en hij past op pagina 7. Controleer daarna dat het geheel op 7 pagina's eindigt.

2. **`opgave8.m` en het verslag komen niet overeen.** Het verslag zegt N = 50 (Hilbert-matrix 50×50, rang 16, stabilisatie na 17 iteraties). Jouw lokale, niet-gecommitte `opgave8.m` heeft `N = 200` (`git diff` toont `-N = 50` / `+N = 200`). `opgave8.png` is nu dus waarschijnlijk met N = 200 gemaakt (daar is de rang 20, niet 16).
   - Zet `N = 50` terug, run opnieuw en exporteer de figuur opnieuw, **of** pas het verslag overal aan (N, tabel, "rang 16", "17 iteraties", "13 iteraties" van `gmres`).
   - Controleer ook of Figuur 6 in het verslag echt de N = 50-versie is. Bij N = 200 verandert het gedrag van Matlab-`gmres` (andere stopiteratie).
   - Wat ik zelf nagerekend heb voor N = 50: rang 16 ✓; relatief residu na 17 iteraties ≈ 9·10⁻¹⁶ in mijn Python-run (jouw 4,9·10⁻¹⁶ ✓ zelfde orde, hangt af van de machine); het residu blijft daarna op ≈ 10⁻¹⁵.

3. **De GenAI-verklaring is geen aparte sectie.** De opgave vraagt "Voeg een sectie toe". Nu is het een alinea onder de auteurs, zonder kop. Geef ze een kop (bv. "GenAI-gebruik"). Zet daar ook de exacte modelnamen in: "Claude Opus 5.5 en Claude Sonnet 5.5" in plaats van "Claude opus 5.5, Claude Sonnet". Houd er rekening mee dat de sectie in de 7 pagina's moet passen.

---

## Inhoud per opgave

### Opgave 1
Bewijzen kloppen en zijn goed gestructureerd. Kleine punten:

- **(a)** "Na iteratie m − 1 spant de orthonormale basis … heel ℂᵐ op" is correct, maar zeg erbij dat de basis dan m vectoren q₁,…,q_m bevat, anders vraagt de lezer zich af waarom je "na iteratie m − 1" zegt.
- **(c)** "Dat geldt wanneer b …" is vaag: waar slaat "dat" op? Begin met "AK_j ⊂ K_j geldt wanneer …". De strikte-inclusiezin ("enkel als minstens één eigenvector eigenwaarde nul heeft") staat goed en is de eigenlijke inhoud.
- **(g)** De eerste zin ("Voor b = 0 geldt de gelijkheid triviaal") is correct, maar (a) veronderstelt b ≠ 0. Zeg dat expliciet bij "Wegens (a)".
- **(b)** De bovengrens `min(i+1,j)` in de som is correct, maar niet meteen duidelijk. Eén zin: "voor i = j valt de term h_{j+1,j} q_{j+1} weg omdat h_{j+1,j} = 0".

### Opgave 2
Getallen nagerekend: orthogonaliteitsverlies bij k = 30 voor diag(1,…,30) is 3,3·10⁻⁶ (jij: 10⁻⁶ ✓), bij een willekeurige matrix 2,9·10⁻¹⁴ (✓); fout op de middelste eigenwaarde 9,6·10⁻⁸ (jij: O(10⁻⁷) ✓).

- Noem de variant **gewijzigde (modified) Gram–Schmidt**, zoals de eerdere feedback ook vroeg. De opgave gebruikt de notatie ṽ_j. Je schrijft nu v_j = v_j − h_ij q_i, wat als wiskundige gelijkheid fout is; gebruik een toekenning of v_j^{(i)}.
- Het algoritme zelf mag je door verwijzing naar de cursus afdoen, dus de formule mag korter.
- **Startvector:** "met kans 1 alle c_i ≠ 0 … zolang A enkelvoudige eigenwaarden heeft" is correct. Opgave 4 laat zien dat c_i ≠ 0 niet voldoende is voor een goed resultaat (b = e₁ heeft overal een even grote component en faalt toch). Eén verwijzende zin ("zie Opgave 4") nuanceert dit; laat die weg als je ruimte tekort komt.
- "Dit gebeurt waarschijnlijk doordat de uiterste Ritz-waarden snel convergeren" is een hypothese. Dat is ok zolang het zo geformuleerd blijft.
- Voetnoot 1 en de derde foutmaat: prima zoals je zei ("ter volledigheid"). Zorg wel dat de maat in `test_relatie.m` daadwerkelijk berekend wordt, want de vorige nalezing vond hem niet in de code.
- Figuur 1: zeg in het onderschrift "absolute fout", want in de tekst gebruik je voor de willekeurige matrices een relatieve fout en voor diag(1,…,30) een absolute.

### Opgave 3
- "Na 13 iteraties is de fout kleiner dan 10⁻⁵": waar (bij 11 even onder 10⁻⁵, bij 12 weer erboven, vanaf 13 eronder). Je kunt dat in één bijzin zeggen ("blijvend vanaf k = 13").
- "De tweede grootste eigenwaarde bereikt deze nauwkeurigheid pas na ongeveer 100 iteraties": strikt genomen niet (fout 3,6·10⁻⁵ bij k = 100, volgens de vorige nalezing). "Na 100 iteraties is de fout nog 4·10⁻⁵" is eerlijker en even kort. Jouw argument "zelfde grootteorde" is verdedigbaar, maar een nakijker kan het als fout aanrekenen.
- Zeg "grootste **modulus**" bij λ₂ en "kleinste **modulus**" bij de kleinste eigenwaarde: de eigenwaarden zijn complex en hebben geen ordening.
- De verklaring ("p moet op alle eigenwaarden klein zijn") is een heuristiek, omdat A niet normaal is. Eén bijzin "(heuristisch)" volstaat. Je liet het weg om het compact te houden; dat is een keuze, geen fout.
- "Enkel λ₁ is echt geconvergeerd" sluit goed aan bij Figuur 3.

### Opgave 4
Getallen nagerekend (b = randn): mediaan van |θ| is 0,88 / 0,95 / 0,98 bij k = 20 / 50 / 100, dus de afstand tot de eenheidscirkel is ≈ 0,12 / 0,05 / 0,02.

- **"Een relatieve fout van de orde 10⁻¹" klopt alleen voor k = 20.** Bij k = 100 is dat 2·10⁻². Schrijf "tussen 2·10⁻² (k = 100) en 10⁻¹ (k = 20)". De conclusie (veel groter dan 6,3·10⁻³) blijft juist, dus dit is een precisiekwestie.
- "A^m = I, dus de eigenwaarden zijn de m-de eenheidswortels": dat bewijst enkel dat de eigenwaarden *tot* de m-de eenheidswortels behoren. Zeg: "de karakteristieke veelterm is λ^m − 1" (of "A is circulant"), dan zijn het precies alle m-de eenheidswortels.
- In de "willekeurige startvector"-alinea gebruik je de voorwaarde b^T A^s b = 0 voor s = 1,…,k. Die volgt uit "p(A)b ⊥ K_k" en vereist dat A orthogonaal is (Aᵀ = A⁻¹). Zeg dat in één bijzin; deze A is een permutatiematrix.
- Onderschrift Figuur 4 mist een punt op het einde.
- De optionele TODO's uit `opgaves-opus-v2.md` (kwantitatieve verklaring met δ^{1/k}, gevoeligheid) staan niet in het verslag. Met de paginabeperking mag je ze laten.

### Opgave 7
- Zeg dat ρ **reëel** is (H is reëel, dus H_nn ook). Zonder dat is |(α−ρ)+βi| / |(α−ρ)−βi| = 1 niet vanzelfsprekend.
- "actualiseren" → "aanpassen" of "veralgemenen".
- ℓ = 2 gebruik je zonder te zeggen dat het om het aantal tegelijk gebruikte verschuivingen gaat. Verwijs naar "ℓ uit de cursustekst".
- De formule voor ρ₁,₂ is correct (eigenwaarden van [[a,b],[c,d]]).
- Opgave 7 staat direct na Opgave 4. Zet een zin ("Opgave 5 en 6: zie `implicitqr.m` en `opgave6.m`") zodat de lezer niet denkt dat die opgaven ontbreken.

### Opgave 8
- **Decimale komma:** "4, 90194 · 10⁻¹⁶" heeft een spatie in het getal (LaTeX-math). Gebruik `4{,}90194 \cdot 10^{-16}`, of rond af op "4,9·10⁻¹⁶" (zes cijfers is vals precies, de waarde hangt van de machine af).
- "figuur 6" met kleine letter in "We opteren om in figuur 6 …": gebruik overal "Figuur 6".
- De motivering voor N = 50 ("rang groeit zeer traag, dus 'grote N'") is zwak. Verdedigbaar is: "voor grotere N verandert het gedrag kwalitatief niet" (Tabel 1: rang 16 → 21 voor N = 50 → 200). Voeg ook toe dat de rang bedoeld is als numerieke rang.
- Het stuk over de relatieve fout versus residu is correct: ‖b‖ is een constante.
- Tabel 1 staat op pagina 7 boven de tekst die ze aanhaalt. Zet ze liever na de verwijzing.
- "De rank van hilb(50) is immers 16": gebruik "rang" (Nederlands) of zet `rank` in code-opmaak.

---

## Vorm en taal

- Wees consistent met ℝ/ℂ en de notatie van de opgave (A ∈ ℝ^{m×m}).
- GenAI-sectie: kies "GenAI-assistent" en gebruik niet "AI" en "Claude" door elkaar.
- Figuren 2–5: controleer dat de letters na verkleinen nog leesbaar blijven (de opgave benadrukt figuurkwaliteit).

## Code (vluchtig, buiten de scope van het verslag)

- Alle vereiste bestanden aanwezig: `arnoldi.m`, `opgave3.m`, `opgave4.m`, `implicitqr.m`, `opgave6.m`, `my_gmres.m`, `opgave8.m`. ✓
- `implicitqr.m` gebruikt `charpoly` voor het 2×2-geval. Dat zit in de Symbolic Math Toolbox. Met basis-Matlab gebruik je `poly(A)`; controleer dit.
- Haal voor het indienen de `.asv`-bestanden, `opgave8bis.*`, `opgave8.pdf/png` en `.claude/` uit de zip.
- `opgave8.m` heeft nu `N = 200`: zie blokkerend punt 2.

## Samenvatting

| Prioriteit | Punt |
| --- | --- |
| Blokkerend | 8 → 7 pagina's (Figuur 6 verkleinen) |
| Blokkerend | `opgave8.m` (N = 200) ≠ verslag (N = 50) |
| Blokkerend | GenAI als aparte sectie, juiste modelnamen |
| Inhoud | Opgave 4: "orde 10⁻¹" geldt enkel bij k = 20 |
| Inhoud | Opgave 4: A^m = I bewijst niet dat alle wortels voorkomen |
| Inhoud | Opgave 3: "ongeveer 100 iteraties" eerlijker formuleren |
| Inhoud | Opgave 7: ρ reëel vermelden |
| Vorm | Decimale komma Opgave 8, "figuur 6", "actualiseren", MGS-naam |
