#import "/styles/percorso-computer.typ": *
#show: percorso.with(titolo: "L’hardware", mostra-sottotitolo: false, accento: rgb("#16717B"), sfondo: rgb("#EFF8F8"))

#[
#import "/styles/template.typ": grigio
#import "/styles/didattica.typ": esempio-teoria
#set heading(numbering: none)

#let foto(nome, altezza: 30mm, didascalia: none) = block(width: 100%, breakable: false)[
  #align(center, image(
    "/assets/immagini/4-hardware/" + nome + ".jpg",
    width: 100%, height: altezza, fit: "contain",
  ))
  #if didascalia != none [
    #block(width: 100%, above: 4pt)[
      #set par(justify: false)
      #align(center, text(size: 9pt, fill: grigio, didascalia))
    ]
  ]
]
#let galleria(..figure) = {
  let immagini = figure.pos()
  grid(
    columns: (1fr,) * immagini.len(),
    column-gutter: 5mm,
    ..immagini,
  )
}

= Il case

#grid(columns: (1.65fr, 1fr), column-gutter: 7mm,
  [
    Il *case* è il contenitore che racchiude i componenti interni di un computer fisso. Li tiene al loro posto e contribuisce a proteggerli da urti e polvere. Alcune aperture fanno passare l’aria per raffreddarli. Altre permettono di raggiungere le *porte*, cioè i punti a cui colleghiamo cavi e dispositivi esterni.

    Nei portatili e negli smartphone il contenitore viene spesso chiamato *scocca*. Anche in questi dispositivi protegge i componenti interni e aiuta a disperdere il calore, cioè ad allontanarlo verso l’esterno.
  ],
  foto("case", altezza: 65mm, didascalia: [Il case di un computer fisso.]),
)

= La scheda madre

La *scheda madre* è la scheda elettronica principale del computer. Su di essa sono montati o collegati i componenti che devono lavorare insieme. Tra questi ci sono il *processore*, o *CPU*, che esegue le istruzioni, e la *RAM*, la memoria che contiene i dati e i programmi in uso.

Sulla scheda si trovano sottili percorsi di rame, chiamati *piste*, attraverso cui passano segnali elettrici. I collegamenti che trasportano dati e altri segnali tra i componenti prendono il nome di *bus*. Anche uno smartphone ha una scheda principale, più piccola e di forma diversa rispetto a quella di un computer fisso.

#galleria(
  foto("scheda-madre", altezza: 58mm, didascalia: [Una scheda madre per computer fisso.]),
  foto("scheda-smartphone", altezza: 58mm, didascalia: [La scheda di uno smartphone, estratta dalla scocca.]),
)

= Le periferiche

== Periferiche di input

Una *periferica* è un dispositivo che permette al computer di ricevere dati dall’esterno o di comunicare i risultati. Può essere separata dal computer oppure incorporata al suo interno, come la tastiera di un portatile.

Le periferiche di *input*, cioè di *ingresso*, inviano dati e comandi al computer. Con la tastiera inseriamo lettere e numeri; il microfono rileva i suoni; lo *scanner* trasforma un documento su carta in un’immagine digitale. Il controller permette di dare comandi a un videogioco.

#galleria(
  foto("tastiera", didascalia: [Tastiera]),
  foto("scanner", didascalia: [Scanner]),
  foto("microfono", didascalia: [Microfono]),
  foto("controller", didascalia: [Controller]),
)

== Periferiche di output

Le periferiche di *output*, cioè di uscita, rendono disponibili i risultati dell’elaborazione. Il monitor mostra immagini e testi, la stampante li riporta su carta, le cuffie e gli altoparlanti riproducono i suoni.

#galleria(
  foto("monitor", didascalia: [Monitor]),
  foto("stampante", didascalia: [Stampante]),
  foto("cuffie", didascalia: [Cuffie]),
  foto("altoparlanti", didascalia: [Altoparlanti]),
)

== Periferiche di input e output

Alcune periferiche svolgono entrambe le funzioni: possono sia inviare dati al computer sia riceverli dal computer.

#esempio-teoria(titolo: [Esempi di input e output])[
  Il *touchscreen* mostra immagini (output) e rileva il tocco delle dita (input). Quando leggiamo un file da una *chiavetta USB*, i dati entrano nel computer; quando salviamo un file sulla chiavetta, i dati escono dal computer. Un *router*, il dispositivo che collega reti diverse, invia e riceve dati: lo usiamo, per esempio, per collegare la rete di casa a Internet.
]

#galleria(
  foto("touchscreen", didascalia: [Touchscreen]),
  foto("chiavetta", didascalia: [Chiavetta USB]),
  foto("router", didascalia: [Router]),
)

= Porte esterne

Le *porte* sono i punti di collegamento presenti sul computer. Hanno forme diverse perché accolgono connettori diversi, come quelli di una chiavetta o di un cavo per il monitor.

#foto("porte", altezza: 48mm, didascalia: [Forme e nomi dei connettori. La figura mostra anche porte usate su computer meno recenti.])

#table(
  columns: (1fr, 2.6fr),
  table.header([Porta], [Uso]),
  [USB (tipo A e tipo C)], [Collegare, per esempio, tastiere, mouse e chiavette. Su molti dispositivi serve anche a ricaricare la batteria.],
  [Porta HDMI], [Trasmettere immagini e suoni a monitor, televisori e proiettori.],
  [Ethernet], [Collegare il computer a una rete attraverso un cavo.],
  [Jack audio], [Collegare dispositivi audio, come cuffie, altoparlanti o microfoni.],
  [Slot SD], [Inserire una scheda di memoria SD per leggerne o salvarvi i dati.],
)

All’esterno troviamo anche il pulsante di accensione e piccole spie luminose, chiamate *LED*, che segnalano, per esempio, se il computer è acceso o se la batteria si sta ricaricando.

#pagebreak(weak: true)

= La CPU

#grid(columns: (1.85fr, 1fr), column-gutter: 6mm,
  [
    La *CPU* (_Central Processing Unit_, cioè *unità centrale di elaborazione*), chiamata anche *processore*, è il componente che esegue le istruzioni dei programmi. Viene spesso descritta come il *«cervello» del computer*, perché svolge le operazioni necessarie al suo funzionamento. Segue le istruzioni dei programmi: non pensa come una persona.
  ],
  foto("processore", altezza: 40mm, didascalia: [Un processore visto sopra e sotto.]),
)

== Frequenza di clock

La *frequenza di clock* è un valore che indica la *velocità di lavoro della CPU*. Si misura in *gigahertz*, abbreviato *GHz*.

A parità di altre caratteristiche, un valore *più alto* permette alla CPU di eseguire le operazioni più velocemente; un valore *più basso* indica una minore velocità di lavoro.

== I core

#grid(columns: (1.2fr, 1fr), column-gutter: 6mm,
  [
    Un *core* è un’unità di lavoro della CPU. Con *più core*, la CPU può svolgere *più operazioni contemporaneamente*: è come avere più lavoratori invece di uno solo.

    Una CPU *dual-core* ha *2 core*, una *quad-core* ne ha *4* e una *octa-core* ne ha *8*. I diversi core possono lavorare nello stesso momento, permettendo alla CPU di svolgere *due o più operazioni contemporaneamente*.
  ],
  foto("apple-a15", altezza: 39mm, didascalia: [Un esempio di processore con sei core.]),
)

#pagebreak(weak: true)

= Memoria RAM

Le *memorie* sono i componenti che conservano dati e istruzioni. La *RAM* è la principale memoria usata dal computer mentre lavora. Il nome deriva da _Random Access Memory_. Nella RAM si trovano i programmi in esecuzione e i dati che stanno utilizzando.

È come un *piano di lavoro*: contiene i materiali che servono in quel momento, pronti da usare. Fa parte della *memoria centrale*, da cui il processore legge dati e istruzioni.

#grid(columns: (1.6fr, 1fr), column-gutter: 6mm,
  [
    La RAM è una memoria *volatile*: per conservare i dati ha bisogno di energia elettrica. Quando il computer viene spento, i dati presenti soltanto nella RAM si perdono. Per conservare un documento, dobbiamo quindi *salvarlo nella memoria secondaria*.
  ],
  foto("ram", altezza: 40mm, didascalia: [Un modulo di memoria RAM.]),
)

= Memoria secondaria

La *memoria secondaria*, chiamata anche *memoria di archiviazione*, conserva file e programmi anche quando il computer è spento. Ne fanno parte gli *SSD* e gli *HDD*. È come un *magazzino*: conserva i materiali da cui preleviamo ciò che serve per lavorare.

== HDD e SSD

#grid(columns: (1.15fr, 1fr), column-gutter: 7mm,
  [
    Un *HDD* (_Hard Disk Drive_), detto anche *disco rigido*, conserva i dati su dischi che ruotano. Piccoli componenti chiamati *testine* leggono e registrano i dati sulla superficie magnetica dei dischi. Il movimento di queste parti richiede tempo e può produrre rumore. Gli HDD offrono generalmente molto spazio a costo contenuto, ma possono danneggiarsi se subiscono forti urti.

    Un *SSD* (_Solid State Drive_), o *unità a stato solido*, conserva i dati in componenti elettronici e non ha parti meccaniche in movimento. Per questo è silenzioso e, in genere, recupera i dati più velocemente di un HDD. Sia gli SSD sia gli HDD mantengono i dati a computer spento.
  ],
  foto("hdd", altezza: 58mm, didascalia: [All’interno di un HDD, la testina si sposta sopra il disco magnetico.]),
)

#esempio-teoria[
  Mentre scrivi con Word, il computer usa la RAM per il programma e il testo su cui lavori. Quando *salvi*, registra il documento nella memoria secondaria: potrai ritrovarlo anche dopo aver spento il computer.
]

== RAM e memoria secondaria a confronto

#table(
  columns: (0.9fr, 1.4fr, 1.4fr),
  table.header([Caratteristica], [Memoria RAM], [Memoria secondaria]),
  [Uso], [Ospita i programmi e i dati in uso.], [Conserva i programmi installati e i file salvati.],
  [A computer spento], [Perde il contenuto.], [Mantiene il contenuto.],
  [Velocità di accesso], [Più rapida.], [Più lenta rispetto alla RAM.],
  [Capacità tipica], [In genere minore.], [In genere maggiore.],
)

= Altre memorie

== La cache

#grid(columns: (1.35fr, 1fr), column-gutter: 7mm,
  [
    La *cache* è una memoria molto veloce, generalmente contenuta nella CPU. Conserva copie di dati e istruzioni che il processore usa spesso o che potrebbe richiedere a breve. Ha una capacità molto più piccola di quella della RAM, spesso misurata in kilobyte (*KB*) o megabyte (*MB*).

    Quando trova un dato nella cache, la CPU può usarlo rapidamente. Se non lo trova, deve recuperarlo dalla RAM. È come tenere a portata di mano un appunto che consultiamo spesso, per evitare di andare a cercarlo ogni volta.
  ],
  foto("cache", altezza: 49mm, didascalia: [Nello schema, i livelli di cache L1 e L2 sono più vicini alla CPU rispetto alla RAM.]),
)

== La ROM e l’avvio

La *ROM* (_Read Only Memory_, cioè *memoria di sola lettura*) serve a conservare le *istruzioni di base* del computer, come quelle necessarie per avviarlo quando premiamo il pulsante di accensione.

Queste istruzioni sono già presenti nel dispositivo e *normalmente non le modifichiamo* quando usiamo il computer. La ROM mantiene il suo contenuto *anche a computer spento*: così le istruzioni sono disponibili alla successiva accensione.

#block(breakable: false, above: 18pt)[
= Capacità e velocità delle memorie

La *capacità* indica la quantità di dati che una memoria può contenere. Si misura in *byte* e nei suoi multipli, come megabyte (*MB*), gigabyte (*GB*) e terabyte (*TB*). Una memoria da 512 GB può contenere più dati di una da 256 GB.

La *velocità di trasferimento* indica quanti dati si possono leggere o scrivere in un secondo. *Leggere* significa recuperare dati dalla memoria; *scrivere* significa registrarvi dati. La velocità si misura, per esempio, in *MB/s* o *GB/s*: megabyte o gigabyte al secondo. Può essere diversa in lettura (_read_) e in scrittura (_write_).

La tabella distingue capacità e velocità: una memoria capiente non è necessariamente anche veloce. I valori sono esempi indicativi, non limiti validi per tutti i dispositivi.

#table(
  columns: (1.45fr, 1fr, 1fr),
  table.header([Memoria], [Velocità indicativa], [Capacità di esempio]),
  [RAM], [20–30 GB/s], [2–64 GB],
  [SSD], [1–7 GB/s], [128 GB–2 TB],
  [HDD], [100–200 MB/s], [500 GB–10 TB],
)
]

#block(breakable: false)[
= Altri componenti

*GPU e scheda grafica.* La *GPU* è un processore specializzato nei calcoli necessari per produrre immagini, come quelle di un videogioco. Può trovarsi nello stesso *chip* della CPU, cioè nello stesso piccolo componente elettronico, oppure su una scheda separata, chiamata *scheda grafica dedicata*.

*Alimentazione.* L’*alimentatore* riceve energia dalla presa elettrica e la fornisce ai componenti nel modo adatto al loro funzionamento. Nei portatili la batteria conserva energia e permette di usare il computer anche senza la presa.

*Raffreddamento.* I componenti producono calore mentre lavorano. Le *ventole* fanno circolare l’aria; i *dissipatori*, parti metalliche a contatto con i componenti, aiutano ad allontanare il calore. Alcuni computer usano anche un liquido che circola in tubi. Il raffreddamento evita che la temperatura diventi troppo alta.

*Schede aggiuntive.* Sono schede che aggiungono funzioni al computer. Si inseriscono negli *slot*, appositi punti di collegamento sulla scheda madre. Una scheda di rete, per esempio, può permettere di collegarsi senza fili tramite *Wi-Fi* oppure con un cavo Ethernet.

]
]

#[
#import "/styles/didattica.typ": *
#import "/styles/template.typ": grigio
#set heading(numbering: none)
#set par(justify: false)
#pagebreak()

#titolo-sezione[Esercizi: l’hardware]

= 1. Completa il testo: il lavoro del computer

Inserisci le parole al posto giusto. Usa ogni parola una sola volta.

#richiamo[
  *PAROLE:* output · core · CPU · clock · bus · input · istruzioni · scheda madre
]

Il computer riceve dati e comandi attraverso i dispositivi di #vuoto(25mm). La #vuoto(20mm) elabora i dati eseguendo le #vuoto(30mm) dei programmi. I risultati vengono comunicati attraverso i dispositivi di #vuoto(25mm).

I componenti principali sono ospitati o collegati dalla #vuoto(36mm). I #vuoto(20mm) sono i collegamenti attraverso cui i componenti comunicano.

Il #vuoto(25mm) scandisce il lavoro del processore attraverso cicli regolari. All’interno della CPU, ciascun #vuoto(22mm) è un’unità capace di eseguire istruzioni.

= 2. Completa il testo: le memorie

Inserisci le parole al posto giusto. Usa ogni parola una sola volta.

#richiamo[
  *PAROLE:* capacità · flash · RAM · cache · SSD · volatile · HDD · secondaria
]

La #vuoto(20mm) contiene dati e istruzioni usati durante il lavoro. È una memoria #vuoto(28mm): il suo contenuto si perde quando viene tolta l’alimentazione.

Per conservare un documento occorre salvarlo nella memoria #vuoto(32mm). Gli #vuoto(20mm) usano dischi magnetici rotanti, mentre gli #vuoto(20mm) usano memorie elettroniche senza parti mobili.

La #vuoto(22mm) è una piccola memoria molto veloce vicina alla CPU. La #vuoto(27mm) indica quanti dati può contenere una memoria. Nei computer moderni il firmware di avvio è spesso conservato in una memoria #vuoto(25mm), che mantiene i dati e può essere aggiornata.

#pagebreak()

= 3. Completa la mappa

Scrivi le parole nei riquadri corretti. Usa ogni parola una sola volta.

#richiamo[
  *PAROLE:* output · RAM · CPU · cache · input · SSD
]

#diagramma("/assets/svg/mappa-esercizi-hardware.svg")

Scrivi un esempio per ciascuna delle due categorie di periferiche.

*Input:* #vuoto(45mm) #h(8mm) *Output:* #vuoto(45mm)

Quale memoria contiene temporaneamente il testo di un documento mentre lo stai scrivendo? Dove lo salvi per ritrovarlo dopo lo spegnimento?
#risposta(righe: 3)

#pagebreak()

= 4. Vero o falso?

Per ogni affermazione, spunta V se è vera o F se è falsa.

#let frasi = (
  [La CPU esegue le istruzioni dei programmi ed elabora i dati.],
  [La RAM conserva il suo contenuto anche quando viene tolta l’alimentazione.],
  [Un touchscreen è una periferica sia di input sia di output.],
  [Gli SSD contengono dischi magnetici rotanti e testine meccaniche.],
  [La frequenza di clock della CPU si misura in gigabyte.],
  [La cache conserva copie di dati e istruzioni che potrebbero servire di nuovo alla CPU.],
  [Il case racchiude e protegge i componenti interni di un computer fisso.],
  [Gli smartphone sono privi di scheda madre.],
  [I bus trasportano dati e altri segnali tra i componenti.],
  [Il microfono è una periferica di output.],
  [La porta HDMI può trasmettere immagini ma non suoni.],
  [Una porta Ethernet permette di collegare il computer a una rete via cavo.],
  [Una CPU quad-core ha quattro core.],
  [Un SSD perde i file salvati quando si spegne il computer.],
  [La ROM può conservare le istruzioni necessarie all’avvio.],
  [I gigabyte al secondo misurano la capacità di una memoria.],
  [L’alimentatore fornisce energia elettrica ai componenti.],
  [La GPU si trova sempre su una scheda grafica separata.],
  [Le ventole fanno circolare l’aria per raffreddare i componenti.],
  [In genere la RAM può contenere più dati della memoria secondaria.],
)

#let casella = box(width: 3mm, height: 3mm, stroke: 0.5pt + grigio)
#table(
  columns: (10mm, 1fr, 10mm, 10mm),
  align: (center, left, center, center),
  table.header([N.], [Affermazione], [V], [F]),
  ..frasi.enumerate(start: 1).map(((numero, frase)) => (str(numero), frase, casella, casella)).flatten(),
)

#pagebreak()

#titolo-sezione[Attività di laboratorio – CPU e RAM]

*Obiettivo.* Osservare il funzionamento della CPU e della memoria RAM del computer durante il suo utilizzo.

Svolgi le seguenti attività e riporta sul quaderno le risposte e i valori osservati.

= 1. Gestione attività

Apri Gestione attività di Windows utilizzando la combinazione di tasti `Ctrl + Shift + Esc`.

- Accedi alla sezione *Prestazioni*.
- Osserva le voci presenti in questa sezione. Quali sono? A quali componenti del computer fanno riferimento?

= 2. CPU

Seleziona la voce *CPU*.

== Osservazione

- Qual è il modello del processore del tuo computer?
- Quali sono le metriche visualizzate?
- Spiega il significato di queste metriche: *Utilizzo*, *Velocità*, *Processi*, *Velocità di base* e *Core*.
- Che cosa rappresenta il grafico? Che cosa indicano i due assi?

== Sperimentazione

+ Riporta i valori delle metriche sul quaderno.
+ Apri almeno tre programmi a tua scelta.
+ Osserva il grafico durante l’apertura dei programmi.
+ Riporta nuovamente i valori delle metriche sul quaderno.
+ Lascia aperti i primi programmi e aprine altri cinque. Osserva il grafico mentre li apri e annota di nuovo i valori.
+ Disegna il grafico sul quaderno e segna i punti in cui hai aperto i primi programmi e gli altri cinque.
+ Confronta i valori ottenuti. Quali sono cambiati? Perché?

Al termine, chiudi i programmi aperti.

*Modello da ricopiare sul quaderno.*

#table(
  columns: (0.9fr, 1fr, 1fr, 1fr),
  table.header([Metrica CPU], [Prima dell’apertura], [Dopo i primi programmi], [Dopo altri cinque programmi]),
  [Utilizzo (%)], [], [], [],
  [Velocità (GHz)], [], [], [],
  [Processi], [], [], [],
  [Velocità di base (GHz)], [], [], [],
  [Core], [], [], [],
)

#pagebreak()

= 3. Memoria

Seleziona la voce *Memoria*.

== Osservazione

- Di quale tipo di memoria si tratta?
- Quanta memoria è installata nel computer?
- Quali sono le metriche visualizzate?
- Spiega il significato delle voci _In uso_ e _Disponibile_.
- Che cosa rappresenta il grafico?

== Sperimentazione

+ Riporta i valori delle metriche sul quaderno.
+ Apri almeno tre programmi a tua scelta.
+ Osserva il grafico e riporta nuovamente i valori delle metriche sul quaderno.
+ Lascia aperti i primi programmi e aprine altri cinque. Osserva il grafico mentre li apri e annota di nuovo i valori.
+ Disegna il grafico sul quaderno e segna i punti in cui hai aperto i primi programmi e gli altri cinque.
+ Confronta i valori ottenuti. Quali sono cambiati? Perché?
+ Chiudi i programmi e osserva che cosa succede.

*Modello da ricopiare sul quaderno.*

#table(
  columns: (0.8fr, 1fr, 1fr, 1fr, 1fr),
  table.header(
    [Metrica RAM],
    [Prima dell’apertura],
    [Dopo i primi programmi],
    [Dopo altri cinque programmi],
    [Dopo la chiusura],
  ),
  [In uso (GB)], [], [], [], [],
  [Disponibile (GB)], [], [], [], [],
)

= 4. Considerazioni finali

- Perché la CPU e la RAM vengono utilizzate anche quando non stai svolgendo alcuna attività?
- Perché l’utilizzo della CPU può diminuire anche se i programmi rimangono aperti?
- Che cosa potrebbe succedere se la memoria RAM disponibile non fosse sufficiente?
]
