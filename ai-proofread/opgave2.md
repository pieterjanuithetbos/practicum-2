Inhoudelijk

Startvector, opgave 4. Opgave 4 eist b = e₁, terwijl je arnoldi b intern met randn kiest. Heb je een optioneel derde argument? De functiehoofding e = arnoldi(A,it) moet "tot op de letter" gevolgd worden, dus een optioneel argument mag, een andere signatuur niet.

rng(1) in de functie. In Opgave 3 schrijf je dat je rng(1) bij elke oproep van arnoldi zet. Staat dat in de functie, dan reset je de globale random-generator als bijwerking. Alles wat daarna in het script random is, wordt dan telkens opnieuw hetzelfde. Zet het liever in de testscripts, of gebruik RandStream lokaal.

Breakdown wordt niet getest. Wat doet je code als h_{j+1,j} = 0? Dan deelt qj+1 = vj/hj+1,j door nul en krijg je NaN. Het is een goede test, en een mooie link met Opgave 1: neem een matrix met weinig verschillende eigenwaarden, bijvoorbeeld diag([1 1 2 2 3 3 …]). Dan moet h_{j+1,j} ≈ 0 zijn bij j = aantal verschillende eigenwaarden, en moeten de Ritz-waarden precies die eigenwaarden zijn. Ik zou ook een vroege exit (of waarschuwing) bij h < tol toevoegen en dat vermelden.

Derde foutmaat is leeg. ‖tril(H_k,−2)‖/‖H_k‖ test niets, want je geeft in voetnoot 1 zelf toe dat H als nulmatrix wordt geïnitialiseerd en alleen de bovenste elementen worden ingevuld. Die maat is dus per constructie nul. Schrap hem en zeg dat de Hessenbergvorm per constructie geldt.

Foutmaat voor eigenwaarden. Je meet max_j min_i |λ_j − θ_i|/|λ_j|.
- Die deelt door |λ_j| en gaat dus fout als een eigenwaarde ≈ 0 is. Dit is een kleine kans bij willekeurige matrices, maar het is een zwak punt.
- Je zegt dat de fout O(10⁻¹³) is voor orde 30, maar verklaart niet waarom dat groter is dan ε_mach. Dat komt waarschijnlijk door de gevoeligheid van de eigenwaarden van een niet-normale matrix en door het verlies aan orthogonaliteit (je ziet dat zelf al in foutmaat 2). Vergelijk dat met eig op een lichtjes verstoorde A, of vermeld het.

Figuur 1. De curves eindigen rond k ≈ 60. Waarom niet tot k = 100? Daar moeten alle fouten naar ε_mach gaan en dat is precies de correctheidstest uit je eerste bullet. De fout voor 100 en 1 loopt ook op het einde licht op (rond 10⁻¹²). Dat is afrondingsfout, en je zegt er niets over. Verder verwacht je dat 1 en 100 eerst convergeren, maar je onderbouwt dat niet. Verwijs naar Opgave 3 of naar het polynoomargument.

Startvector, uitleg. "Beperkt aantal eigenvectoren" heeft dezelfde onnauwkeurigheid als bij 1(c). Zeg: het aantal verschillende eigenwaarden waarvan b een component heeft. "Kans 1" is correct, maar noem erbij dat het enkelvoudige eigenwaarden vereist.

Vorm

- Gram–Schmidt: je beschrijft de gewijzigde (modified) variant, dus noem hem zo. De formule v_j = v_j − h_ij q_i mist "voor i = 1,…,j".
- Notatie: gebruik ṽ_j zoals de opgave, in plaats van v_j in de nieuwe waarde.
- Figuur: de y-as zegt "absolute fout" terwijl de tekst relatieve fouten gebruikt. Kies één van de twee. De legende staat netjes.

Wat goed is

Je testbatterij is overtuigend: de Arnoldi-relatie, orthonormaliteit, en daarna eigenwaarden bij k = m en op een testmatrix met bekend gedrag. Dat beantwoordt de vraag "hoe test je de correctheid" ruim.

result: Opgave 2 nagekeken, de testopzet is sterk, maar de derde foutmaat is leeg, breakdown (h=0) en het gedrag tot k=100 worden niet getest; arnoldi.m, opgave3.m en opgave4.m staan niet in de repo, dus de code is niet gecontroleerd.
