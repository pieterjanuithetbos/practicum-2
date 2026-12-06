Wat klopt

- Het geval b = e₁ is volledig correct. Aeⱼ = eⱼ₊₁ geeft K_k = span(e₁,…,e_k), qⱼ = eⱼ en H_k met enkel enen op de subdiagonaal. De karakteristieke veelterm is λᵏ, dus alle Ritz-waarden zijn 0. Ook de afleiding ‖p(A)e₁‖² = 1 + Σ|aⱼ|² klopt, en p(z) = zᵏ is de unieke minimizer. De voorwaarde k < m staat er terecht bij.
- Het criterium voor willekeurige b klopt. zᵏ is alleen optimaal als p(A)b ⟂ K_k, en dat komt neer op bᵀAˢb = 0 voor s = 1,…,k. Voor b = e₁ geldt dat, en je formule bᵀAˢb = Σᵢ bᵢbᵢ₊ₛ (indices modulo m) is juist.

Wat ontbreekt of niet scherp genoeg is

1. "Goede benaderingen" is overdreven. Ik heb dit numeriek gecontroleerd (m = 1000, willekeurige b, randn):

┌─────┬────────────────┬──────────────┐
│  k  │ bereik van |θ| │ grootste |θ| │
├─────┼────────────────┼──────────────┤
│ 20  │ 0.71 … 0.91    │ 0.91         │
├─────┼────────────────┼──────────────┤
│ 50  │ 0.83 … 0.98    │ 0.98         │
├─────┼────────────────┼──────────────┤
│ 100 │ 0.53 … 0.99    │ 0.99         │
└─────┴────────────────┴──────────────┘

De Ritz-waarden komen dus in de buurt van de eenheidscirkel. Er is geen enkele individuele eigenwaarde benaderd. De eigenwaarden liggen 2π/1000 ≈ 0.006 uit elkaar en 100 Ritz-waarden kunnen die niet oplossen. Formuleer het als: de Ritz-waarden geven de vorm van het spectrum weer, niet de eigenwaarden zelf. Zet dat ook als antwoord op "soortgelijke resultaten?": de Ritz-waarden zijn niet meer allemaal 0, maar ze convergeren evenmin naar eigenwaarden.

2. Waarom ligt de ring binnen de cirkel? Kwantitatief uit te leggen. Voor een willekeurige b is de relatieve autocorrelatie bᵀAˢb/‖b‖² klein, in mijn proef ≤ 0.09 en van orde 1/√m ≈ 0.03. De coëfficiënten aⱼ van de optimale veelterm wijken dus maar weinig af van 0. Maar zᵏ heeft een k-voudig nulpunt in 0, en een verstoring δ in de coëfficiënten verplaatst de nulpunten over een afstand ~δ^{1/k}. Met δ ≈ 0.03 geeft dat 0.84 (k = 20), 0.93 (k = 50) en 0.97 (k = 100). Dat komt overeen met de stralen in je Figuur 5. Dit verklaart de langzame, ring-vormige beweging "van de oorsprong naar het spectrum" kwantitatief. Je zin staat er nu zonder onderbouwing.

3. De tegenstelling met Opgave 2. Daar schrijf je dat Arnoldi alleen informatie krijgt over eigenvectoren met c_i ≠ 0. Voor b = e₁ geldt dat hier níet als verklaring. A is een permutatiematrix (normaal) met de Fourier-vectoren als eigenvectoren, en e₁ heeft in elk van die richtingen even grote componenten (|ĉᵢ| = 1 voor alle i, gecontroleerd). Alle c_i ≠ 0, en toch faalt het. De oorzaak is het perfect uniforme gewicht samen met de symmetrie, die zᵏ optimaal maakt. Dit is een mooi inzicht en voorkomt dat de lezer het met een breakdown-verklaring verwart. Voeg het toe.

4. Rekenstabiliteit (optioneel). Een Jordanblok met alleen nullen op de diagonaal is extreem slecht geconditioneerd. De nulresultaten voor b = e₁ zijn alleen exact omdat alle rekenwerk hier exact is (alleen 0 en 1). Met een willekeurig kleine verstoring ε liggen de eigenwaarden op een cirkel met straal ≈ ε^{1/k}, wat voor k = 100 al in de buurt van 0.7 komt. Dit is dezelfde gevoeligheid als in punt 2 en een korte zin waard.

5. Eén willekeurige b. Je toont één trekking. Vermeld de seed, en ook dat alle Ritz-waarden ongeveer op dezelfde ring liggen. Ik zag bij k = 100 ook een Ritz-waarde met |θ| ≈ 0.5, en jouw figuur toont kruisjes bij 0 voor k = 50 en 100. Die vallen dus buiten de ring. Benoem ze, of zeg dat enkele Ritz-waarden achterblijven.

Figuren en vorm

- Figuur 5: de y-as loopt van −2.5 tot 2.5 terwijl de cirkel in |y| ≤ 1 past. Het grootste deel van het paneel is leeg. De x-as (−1 tot 1) snijdt de punten op de cirkel af. Gebruik axis equal met marges van ±1.2 voor beide assen.
- Figuur 5: er is geen legende (alleen in Figuur 4), en de rode cirkel en blauwe kruisjes zijn klein. Een extra grafiek van |θ| tegen k zou het "benaderen van de ring" in één oogopslag tonen.
- Figuur 4: één kruisje in de oorsprong is correct, maar zeg in het bijschrift dat 100 Ritz-waarden samenvallen, anders lijkt het een fout.

Wat goed is

Beide verklaringen voor b = e₁ (de matrix H_k en het veeltermargument) zijn netjes en kloppen met elkaar. Je koppelt de Arnoldi-veelterm aan de orthogonaliteitsvoorwaarde, en dat is precies het inzicht dat de vraag zoekt.

result: Opgave 4 nagekeken: het geval b = e₁ is correct afgeleid, maar het antwoord voor willekeurige b ("goede benaderingen") is overdreven; ik heb numeriek bevestigd dat de Ritz-waarden alleen een ring met straal ~0.88–0.98 vormen, met als verklaring de δ^{1/k}-gevoeligheid van zᵏ, en dat Opgave 2's c_i ≠ 0-argument hier niet de oorzaak is.
