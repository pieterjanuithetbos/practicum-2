Ontbrekend of onvolledig

De opzet van de matrix. De opgave vraagt expliciet sprand met densiteit 1% en rng(seed) met een studentennummer. Je schrijft alleen "een spaarse matrix A ∈ ℝ^{1000×1000}". Vermeld dus sprand(1000,1000,0.01) en de seed. Je schrijft ook dat je rng(1) voor elke oproep van arnoldi zet. Hoort rng(1) dan ook bij het genereren van A, of is dat het studentennummer? Zorg dat dit niet door elkaar loopt.

Waarom er een uitschieter is. Je zegt dat λ₁ ≈ 4.98 ver van de rest ligt, maar niet waarom. Dat is eenvoudig te verklaren en versterkt je antwoord:
- sprand geeft niet-negatieve elementen. Dan is λ₁ reëel en positief (Perron–Frobenius), ongeveer m·d·½ = 1000·0.01·0.5 = 5. Dat klopt met 4.98.
- De overige eigenwaarden vullen een schijf met straal ≈ √(m·Var) ≈ 1.8, de cirkelwet. Dat zie je in Figuur 3 en het verklaart ook |λ₂| = 1.94, dat net aan de rand ligt.

Inhoudelijke punten

Claim lijkt niet te kloppen met Figuur 2. Je schrijft dat de tweede grootste eigenwaarde "deze nauwkeurigheid (10⁻⁵) pas na ongeveer 100 iteraties" bereikt. In de figuur eindigt de oranje curve bij k = 100 rond 10⁻³. Kijk dit na in de data. Op de y-as staan alleen ticks bij 10⁰ en 10⁻¹⁰, waardoor je moeilijk waarden kunt aflezen. Voeg ticks (10⁻², 10⁻⁵, 10⁻⁸) of een grid toe.

De verklaring is te heuristisch. Je redenering over nulpunten van de monische veelterm p is juist, maar bij "p moet op alle eigenwaarden klein zijn" ontbreken twee dingen:
- A is niet normaal, dus de eigenvectoren x_i zijn niet orthogonaal. Dan is ‖Σ c_i p(λ_i) x_i‖ niet gelijk aan een som van |c_i p(λ_i)|², en het argument is alleen een richtinggevende heuristiek. Zeg dat.
- Het scherpste argument heb je zelf al in Opgave 4. Voor een spectrum dat een schijf rond 0 vult, is z^k de beste monische veelterm, met alle nulpunten in de oorsprong. Binnenin de schijf convergeert dus niets, en alleen de uitschieter wordt snel gevonden. Dat verklaart waarom de binnenste eigenwaarde (|λ| = 0.01) na 100 iteraties nog niet benaderd is. Leg die link expliciet.

Figuur 3 kan misleiden. Met 1000 rode eigenwaarden die de hele schijf vullen, lijkt elke blauwe Ritz-waarde in de schijf "dicht bij een eigenwaarde", ook als ze niet geconvergeerd is. Je zin "de Ritz-waarden vestigen zich eerst aan de buitenkant" is bovendien niet scherp. Bij k = 10 liggen kruisjes ook binnenin de schijf. Pas bij k = 50 en 100 vormen ze een ring aan de rand. Formuleer het als: Ritz-waarden worden naar een ring bij de rand getrokken, en alleen de uitschieter is echt geconvergeerd. Visueel helpt het om de x-as in te zoomen op de schijf met een inzet, en rode punten licht transparant te maken.

Vorm

- Figuur 2: het y-label is afgesneden ("…Ritz-waard"). De legende dekt de onderkant van de blauwe curve af.
- Tekst: "spaarse" moet "ijle" zijn zoals in de opgave. "functie oproep" moet "functieoproep" zijn.
- Efficiëntie (optioneel): H_k is het leidende k×k-blok van H_100. Eén Arnoldi-run met 100 iteraties levert dus alle Ritz-waarden voor k = 1,…,100. Die opzet voldoet ook aan je handtekening arnoldi(A,it) als je het in een lus doet. Noem het eventueel als bewuste keuze voor eenvoud.

Wat goed is

Je beantwoordt de vraag "welke eigenwaarden eerst" correct, namelijk de uitschieter en daarna de rand van het spectrum. De keuze om bij elke k dezelfde startvector te gebruiken, zodat K_{k−1} ⊂ K_k, is goed doordacht. Figuur 2 laat het verschil in convergentiesnelheid duidelijk zien.

result: Opgave 3 nagekeken: antwoord klopt in grote lijnen, maar sprand/densiteit/seed ontbreken in het verslag, de claim "10⁻⁵ na ~100 iteraties" voor λ₂ lijkt niet te kloppen met Figuur 2, en de verklaring kan scherper via Perron–Frobenius en het z^k-argument uit Opgave 4.
