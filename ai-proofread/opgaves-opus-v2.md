# Nalezing verslag – Opgave 2, 3 en 4 (tweede ronde)

Nagelezen: `verslag.pdf` (versie van 6 december, 14:13) en de code op `origin/main` (`arnoldi.m`, `arnoldi_test.m`, `test_relatie.m`, `opgave3.m`, `opgave4.m`, `opg4arnoldi.m`).
Waar getallen staan, heb ik ze nagerekend: `opgave3.m` en `opgave4.m` in MATLAB met jullie seeds, het orthogonaliteitsverlies in Opgave 2 met een eigen implementatie van dezelfde MGS-Arnoldi.

> **Let op:** je lokale `main` loopt achter op `origin/main`. Daar staan `arnoldi.m`, `opgave3.m` en `opgave4.m` pas. Doe `git pull` vóór je indient.
> De code op `origin/main` past ook niet bij Figuur 1 in het verslag: `test_relatie.m` heeft `kmax4 = 60`, terwijl de figuur tot k = 100 loopt. Push de versie die de figuur echt maakt.

---

## Opgave 2

### Wat sinds de vorige ronde verbeterd is

- `arnoldi(A, it, b)` heeft nu een optionele startvector en roept geen `rng` meer aan in de functie. Goed.
- Figuur 1 loopt tot k = 100, met een nieuwe alinea over het verlies van orthogonaliteit. **Die verklaring klopt.** Nagerekend voor `diag(1,…,100)` met MGS:

  | k   | ‖Q_kᵀQ_k − I‖₂ |
  | --- | -------------- |
  | 20  | 1.6·10⁻¹³      |
  | 40  | 6.7·10⁻¹¹      |
  | 50  | 1.1·10⁻⁸       |
  | 60  | 9.4·10⁻⁶       |
  | 80  | 1.0            |

  Bij k = 100 is de fout op eigenwaarde 50 gelijk aan 1.8·10⁻², zoals in je figuur. Sommige eigenwaarden van A worden zelfs helemaal niet gevonden (maximale fout ≈ 1).

### Wat nog beter kan

**Onderbouw de nieuwe alinea met een getal of een test.** Nu is het een bewering. Twee eenvoudige aanvullingen:

- Vermeld ‖Q_kᵀQ_k − I‖₂ voor deze matrix (zie tabel). Je hebt de code daarvoor al in test 2 van `test_relatie.m`. //Aangepast
- **Herorthogonaliseer één keer** (de Gram–Schmidt-lus twee keer doorlopen). Dan zakt ‖QᵀQ − I‖ naar 1.4·10⁻¹⁵ en de fout op 50 naar 1.4·10⁻¹³. Dat bewijst dat het om afronding gaat en niet om een bug, en het is een sterke correctheidstest. // Ik implementeer gewoon algoritme 6 hoofdstuk 9 uit de cursus, niks meer

**Derde foutmaat: schrappen.** ‖tril(H_k, −2)‖\_F / ‖H_k‖\_F staat nog in het verslag, maar wordt **nergens in de code berekend** (`test_relatie.m` heeft alleen test 1–4). Hij is ook per constructie nul, zoals voetnoot 1 zelf zegt. Schrap de maat en de voetnoot, en zeg in één zin dat H per constructie Hessenberg is. //Ik denk niet dat het erg is omdat er bij te zetten ter voledigheid en dan in voetnoot zetten dat het altijd zo is

**Breakdown wordt nog niet opgevangen.** In `arnoldi.m:18` deelt `Q(:,j+1) = v / H(j+1,j)` door nul als h\_{j+1,j} = 0. Dan krijg je NaN/Inf en crasht `eig`. Voeg toe:

````matlab
if H(j+1,j) < 1e-12 * norm(H(1:j+1,j))
    it = j; break;
end
``` //Ik implementeer gewoon algoritme 6 hoofdstuk 9 uit de cursus, ik denk dat ze erbij zouden hebben gezet als we hier mee rekening moeten houden
Een goede test met een link naar Opgave 1 is `A = diag([1 1 2 2 3 3])`. Daar moet de iteratie stoppen bij j = 3, met Ritz-waarden 1, 2 en 3.
Het commentaar in `test_relatie.m:49` ("vermijdt de breakdown bij k = m4") klopt trouwens niet helemaal. Bij k = m is h_{m+1,m} door afronding klein maar niet nul, dus het crasht niet. Q(:, m+1) is dan alleen ruis die je niet gebruikt. // Dit kan worden toegevoegd, maar opnieuw denk ik dat ze erbij zouden zetten als we dit zouden moeten doen

**Foutmaat voor eigenwaarden.** max_j min_i |λ_j − θ_i| / |λ_j| deelt door |λ_j| en ontploft als een eigenwaarde ≈ 0 is. Verklaar ook kort waarom de fout O(10⁻¹³) is en niet O(ε_mach): eigenwaarden van een niet-normale matrix zijn gevoelig, en de orthogonaliteit gaat langzaam verloren (je eigen test 2). //Bij test 2 aangehaald + gewoon altijd beetje verlies numeriek als je operaties doet

**Uitleg bij de startvector.** "Beperkt aantal eigenvectoren" moet zijn: het aantal *verschillende eigenwaarden* waarvan b een component heeft. "Met kans 1 alle c_i ≠ 0" geldt voor enkelvoudige eigenwaarden. Opgave 4 laat bovendien zien dat c_i ≠ 0 niet genoeg is (zie daar, punt 3). Een korte verwijzing maakt het geheel sterker.
//Goede opmerking, heb ik aangepast

### Code
- **Dubbele code:** `opg4arnoldi.m` is letterlijk `arnoldi.m`, inclusief de optionele b. Verwijder hem en roep in `opgave4.m` gewoon `arnoldi(A, kmax, e1)` aan. De opgave vraagt ook om "je Matlab-functie uit opgave 2" te gebruiken. `arnoldi_test.m` is ook een kopie. Dat is te verdedigen, omdat de hoofding `e = arnoldi(A,it)` vast ligt, maar zeg in een commentaarregel waarom hij bestaat. //Wij hebben
- **Opmaak:** in `arnoldi.m` is de body van de functie niet ingesprongen, maar `e = eig(...)` wel. Er staat ook geen enkel commentaar in, terwijl leesbaarheid beoordeeld wordt. Neem de commentaarkop van `opg4arnoldi.m` over. //Valid, niet heel belangrijk denk ik

### Vorm
- Noem de variant *gewijzigde* (modified) Gram–Schmidt, en vul de formule aan met "voor i = 1, …, j". Gebruik ṽ_j zoals de opgave. //Aangepast
- Figuur 1: het y-label zegt "absolute fout", terwijl de bullet erboven een relatieve fout definieert. Maak duidelijk welke je toont.//Dit is aangepast
- De legende (`southwest`) overlapt de curves rond k ≈ 50. Rechts in het midden (`east`, rond 10⁻⁵) is de figuur leeg. //Niet meer van toepassing

---

## Opgave 3

De tekst en figuren zijn **ongewijzigd** sinds de vorige ronde.

### Getallen in de tekst kloppen niet (nagerekend met `opgave3.m`)

| k | fout λ₁ (4.98) | fout λ₂ (1.94) | fout kleinste (0.010) |
|---|---|---|---|
| 10 | 1.2·10⁻³ | 0.91 | 1.0 |
| 11 | < 10⁻⁵ (eerste keer) | | |
| 13 | 9.4·10⁻⁶ | 0.62 | 0.98 |
| 20 | 1.2·10⁻⁸ | 0.42 | 0.59 |
| 50 | 2.1·10⁻¹⁴ | 7.4·10⁻³ | 0.42 |
| 80 | 1.4·10⁻¹⁴ | 1.6·10⁻³ | 2.8·10⁻² |
| 100 | 6.2·10⁻¹⁵ | 3.6·10⁻⁵ | 1.0 |

- "Na 13 iteraties is de fout kleiner dan 10⁻⁵" moet zijn: **na 11 iteraties**. //Komt bij iteratie 12 er terug even boven, dus heb dan 13 gepakt
- "De tweede grootste eigenwaarde bereikt deze nauwkeurigheid pas na ongeveer 100 iteraties" is **fout**. Na 100 iteraties is de fout 3.6·10⁻⁵, dus 10⁻⁵ wordt niet gehaald. Schrijf bijvoorbeeld: "na 100 iteraties is de fout nog 4·10⁻⁵". //Ongeveer, de grootteorde is gelijk, het schrijft iets vlotter
- De fout op de kleinste eigenwaarde springt heen en weer: 2.8·10⁻² bij k = 80, daarna weer 1.0 bij k = 100. Dat is geen convergentie. Midden in een dichte wolk eigenwaarden ligt een Ritz-waarde soms toevallig dicht bij λ_min. Benoem dat; het ondersteunt je eigen conclusie. //Ik benoem dit niet expliciet, ik zeg wel dat het niet convergeert, maar die schommeling behandel ik niet apart

### Ontbrekend
- **Opzet van A.** De code gebruikt correct `rng(1053102)` en `sprand(1000,1000,0.01)`, maar het verslag zegt alleen "een spaarse matrix". Vermeld `sprand`, de densiteit 1% en dat de seed een studentennummer is. Leg ook uit dat `rng(1)` daarna alleen de startvector vastzet. //Geen idee of het nodig is om de volledige opgave te kopieren bij het beantwoorden van de vraag, ik wou gewoon kort ff de situatie schetsen in het begin. Ik dacht dat al duidelijk was dat enkel de startvector wordt beinvloed door rng(1)?
- **Waarom de uitschieter er is.** `sprand` geeft niet-negatieve elementen, dus λ₁ is reëel en positief (Perron–Frobenius). Hij ligt bij ≈ m·d·½ = 5, wat klopt met 4.98. De rest vult een schijf met straal ≈ √(m·Var(a_ij)) ≈ 1.8 (cirkelwet). Daardoor ligt |λ₂| = 1.94 net aan de rand. // De ligging van de eigenwaarden van de matrix berekend met sprand is hopelijk niet inhoud die ze in het verslag verwachten.

### Verklaring
- "p moet op alle eigenwaarden klein zijn" is een heuristiek, want A is niet normaal en de x_i zijn dus niet orthogonaal. Zeg dat. //Is denk ik wel correct, maakt de uitleg een stuk complexer, kan hier nog wel aan sleutelen als nodig
- Het scherpste argument staat al in Opgave 4. Voor een spectrum dat een schijf rond 0 vult, is z^k de beste monische veelterm, met alle nulpunten in 0. Daarom convergeert niets binnenin de schijf. Leg die link expliciet. //Ik denk niet dat je die diepe link al moet leggen bij opgave 3
- "De Ritz-waarden vestigen zich eerst aan de buitenkant" is niet scherp. Bij k = 10 liggen er kruisjes binnenin de schijf, en pas bij k = 50 en 100 vormen ze een ring. Beter: ze worden naar een ring aan de rand getrokken, en alleen de uitschieter is echt geconvergeerd. //Nu anders verwoord, ben niet zeker of het zovel beter is

### Figuren en code
- **Figuur 2:** het y-label is afgesneden ("…Ritz-waard"). Het label is te lang voor `FontSize` 18 (`opgave3.m:37`). Kort het in, bv. 'afstand tot Ritz-waarde'. De legende staat op `southwest` en dekt de blauwe curve af. Zet hem `'Location','eastoutside'`, of laat de y-as tot 10⁻¹⁸ lopen. //Aangepast
- **Figuur 2:** de y-as heeft alleen ticks bij 10⁰ en 10⁻¹⁰. Voeg `yticks(10.^(-15:5:0))` toe, zodat je de getallen uit de tekst kunt aflezen. //Aangepast
- **Figuur 3:** door de uitschieter bij 5 en `axis equal` beslaat de schijf maar een klein deel van elk paneel. Gebruik een inzet of een tweede rij ingezoomd op [−2, 2]². Ook transparante rode punten helpen, zodat de blauwe kruisjes zichtbaar blijven. // Je ziet toch al alle nodige info, groter figuur zou niks duidelijker maken
- **Code:** het commentaar "met je functie" in `opgave3.m:8` klinkt als een overgenomen sjabloon. In de code heet het "Figuur 1/2", in het verslag Figuur 2/3. Maak dat consistent. //Omdat dat figuur 1 en figuur 2 van die file zijn, ik denk niet dat ze daar punten voor aftrekken, ik zou het juist vreemd vinden omdaar de eerste figuur die je plot figuur 2 te noemen
- **Tekst:** "spaarse" moet "ijle" zijn, en "functie oproep" moet "functieoproep" zijn. //Aangepast
- **Optioneel:** één run met `it = 100` levert alle H_k als leidend blok. Nu doe je 100 aparte runs, wat correct is maar ~50× meer werk. Vermeld het als bewuste keuze.

---

## Opgave 4

De tekst en figuren zijn **ongewijzigd**. Het geval b = e₁ blijft volledig correct (de afleiding via H_k en via ‖p(A)e₁‖² = 1 + Σ|a_j|²). `opgave4.m` geeft inderdaad max |θ| = 0 voor b = e₁, en de matrix wordt correct opgebouwd.

### Wat nog beter moet

**1. "Goede benaderingen" is overdreven.** Nagerekend met `opgave4.m` (`rng(1)`): //Aangepast, goed naar betere, met snelle opmerking dat de fout tov de delta nog steeds groot is

| k | mediaan \|θ\| | max \|θ\| | Ritz-waarde binnenin |
|---|---|---|---|
| 20 | 0.849 | 0.895 | 1 (\|θ\| = 0.48) |
| 50 | 0.950 | 0.976 | 1 (\|θ\| = 0.04) |
| 100 | 0.976 | 0.987 | 1 (\|θ\| = 0.17) |

De Ritz-waarden liggen op een ring binnen de eenheidscirkel en benaderen geen individuele eigenwaarde. De eigenwaarden liggen 2π/1000 ≈ 0.006 uit elkaar, en de ring zit er 0.01–0.15 naast. Antwoord dus: "een willekeurige b geeft wel de vorm van het spectrum, maar ook geen geconvergeerde eigenwaarden". //Aangepast
Benoem ook de ene Ritz-waarde die telkens binnenin blijft; die zie je in Figuur 5 bij 0.

//TODO
**2. Maak de verklaring kwantitatief.** Met deze b is de relatieve autocorrelatie max_s |bᵀAˢb| / ‖b‖² = 0.072, van orde 1/√m. De optimale veelterm wijkt dus maar met δ ≈ 0.07 af van z^k. Een k-voudig nulpunt verschuift onder zo'n verstoring over ≈ δ^{1/k}:

| k | δ^{1/k} | gemeten mediaan |
|---|---|---|
| 20 | 0.88 | 0.85 |
| 50 | 0.95 | 0.95 |
| 100 | 0.97 | 0.98 |

Dat verklaart waarom de ring binnen de cirkel ligt en maar langzaam naar buiten schuift. Eén zin plus deze getallen maakt je laatste alinea veel sterker.

**3. Spanning met Opgave 2.** e₁ heeft in elke eigenrichting (de Fourier-vectoren) een even grote component: alle c_i ≠ 0. Toch faalt Arnoldi. De oorzaak is niet een ontbrekende component, maar het perfect uniforme gewicht samen met de symmetrie, waardoor z^k optimaal is. Zeg dat expliciet. Het nuanceert je startvector-alinea in Opgave 2.

**4. (Optioneel) Gevoeligheid.** H_k is nilpotent en extreem slecht geconditioneerd. De nullen voor b = e₁ zijn alleen exact omdat alle rekenwerk exact is (alleen 0 en 1). Een verstoring ε verplaatst ze naar een cirkel met straal ≈ ε^{1/k}. Dat is hetzelfde mechanisme als in punt 2.
//TODO

### Figuren en code
- **Figuur 5:** door `axis equal` in een 1×3-subplot worden de panelen smal, met y van −2.5 tot 2.5 en x afgesneden op ±1. Voeg `axis([-1.2 1.2 -1.2 1.2]); axis square;` toe (`opgave4.m:40`). Er is ook geen legende; voeg die minstens in het eerste paneel toe. //Aangepast
- **Figuur 4:** zeg in het bijschrift dat de 100 Ritz-waarden in 0 samenvallen. //Aangepast
- **Code:** gebruik `arnoldi(A, kmax, e1)` in plaats van `opg4arnoldi` (zie Opgave 2). `eig(full(A))` op een 1000×1000-matrix werkt, maar je kent de eigenwaarden exact: `exp(2i*pi*(0:m-1)/m)`. Dat is sneller en past bij je tekst. //Aangepast
````
