#import "/styles/percorso-computer.typ": *
#show: percorso.with(titolo: "Introduzione ai computer", numero: "03", mostra-sottotitolo: false, accento: rgb("#963B36"), sfondo: rgb("#FBF1EF"))

#[
#import "/styles/percorso-computer.typ": *
#import "/styles/template.typ": grigio
#import "/styles/didattica.typ": esempio-teoria, da-ricordare

// Immagini originali delle slide; proporzioni conservate, senza ritaglio.
#let foto(nome, altezza: 32mm, didascalia: none) = block(breakable: false, width: 100%)[
  #align(center)[#image(if nome.starts-with("/") { nome } else { "/assets/immagini/3-introduzione-computer/" + nome }, width: 100%, height: altezza, fit: "contain")]
  #if didascalia != none [
    #block(above: 4pt)[#align(center)[#text(size: 9pt, fill: grigio)[#didascalia]]]
  ]
]
#let tipo(titolo, nome, body) = block(width: 100%, breakable: false, above: 12pt, below: 12pt)[
  #grid(columns: (35mm, 1fr), column-gutter: 6mm,
    foto(nome, altezza: 26mm),
    [#block(sticky: true, below: 5pt)[#text(weight: "bold")[#titolo]] #body],
  )
]

= Tutto è un computer

Quando pensiamo a un *computer*, immaginiamo spesso un dispositivo fisso sulla scrivania oppure un portatile. In realtà, i computer possono avere forme e dimensioni molto diverse.

Un *computer* è un *dispositivo elettronico programmabile*.

*Elettronico* significa che il computer è alimentato e funziona grazie alla corrente elettrica.

*Programmabile* significa che il computer può svolgere compiti diversi a seconda del programma scelto. Un *programma* è una sequenza di istruzioni che indica al computer quali operazioni eseguire.

- Con il programma Calcolatrice, il computer funziona come una *calcolatrice*.
- Con un programma di scrittura, funziona come una *macchina da scrivere*.
- Con un’applicazione per le chiamate, funziona come un *telefono*.

#schema("/assets/svg/computer-dati-programma-risultati.svg")

Come mostra lo schema, il computer riceve *dati in ingresso* (*input*), per esempio un clic del mouse, un comando del joystick o la pressione di un tasto della tastiera. Li elabora seguendo le istruzioni del programma in uso e produce *risultati in uscita* (*output*).

Premendo lo stesso tasto possiamo scrivere un numero in un documento o far muovere un personaggio in un videogioco. Il risultato dipende dalle istruzioni del programma in uso. Per questo il computer è una *macchina universale*: può svolgere qualsiasi compito per cui esista un programma, se dispone dei componenti necessari.

== Le principali tipologie di computer

I computer si distinguono per le dimensioni, la forma e le attività per cui sono progettati. Vediamo alcuni tipi di computer che incontriamo nella vita quotidiana.

#tipo([Computer desktop], "desktop.jpg")[
  I *computer desktop*, chiamati anche *computer fissi*, sono progettati per essere usati su una scrivania. Di solito hanno uno schermo separato, detto *monitor*, e si usano con una tastiera e un mouse. La tastiera permette di scrivere; il mouse permette di indicare e selezionare gli elementi sullo schermo.
]

#tipo([Computer portatili], "portatile.jpg")[
  I *computer portatili*, chiamati anche *notebook* o *laptop*, riuniscono schermo, tastiera e componenti interni in un unico dispositivo facile da trasportare. La *batteria ricaricabile* permette di usarli per un certo tempo senza collegarli a una presa elettrica.
]

#tipo([Smartphone], "smartphone.jpg")[
  Gli *smartphone* sono telefoni cellulari che possono eseguire *applicazioni*, dette anche *app*: programmi per svolgere attività come scrivere messaggi, scattare fotografie o consultare siti Internet. Si usano attraverso uno *schermo touchscreen*, cioè uno schermo che riconosce il tocco delle dita.
]

#tipo([Tablet], "tablet.jpg")[
  I *tablet* sono computer portatili che si usano principalmente attraverso uno schermo touchscreen, in genere più grande di quello di uno smartphone. Consentono di leggere, guardare video, scrivere e utilizzare applicazioni. A molti modelli si può collegare una tastiera.
]

#tipo([Console], "console.jpg")[
  Le *console* sono computer progettati soprattutto per i *videogiochi*. Alcune si collegano a un televisore, altre hanno uno schermo integrato. Il giocatore usa un *controller*, un dispositivo con pulsanti e leve che permette di inviare comandi al gioco.
]

#tipo([Server], "server.jpg")[
  I *server* sono computer che forniscono dati e servizi ad altri dispositivi collegati in *rete*. Una rete è un insieme di dispositivi collegati tra loro per scambiarsi dati. Per esempio, quando apriamo un sito Internet, un server invia al nostro dispositivo i dati necessari per mostrare la pagina.
]

#tipo([Dispositivi wearable], "smartwatch.jpg")[
  I *dispositivi wearable*, cioè *indossabili*, sono dispositivi elettronici che si portano sul corpo, come gli *smartwatch*, gli orologi intelligenti. Possono contenere *sensori*: componenti che rilevano grandezze fisiche, come il movimento o il battito cardiaco, e forniscono dati da elaborare.
]

#tipo([Sistemi embedded], "embedded.jpg")[
  I *sistemi embedded* sono computer *incorporati* in un altro dispositivo, cioè inseriti al suo interno per controllarne il funzionamento. Per esempio, un sistema embedded può gestire le fasi di lavaggio di una lavatrice.
]

#da-ricordare[Forme diverse, lo stesso principio][
  Un computer può essere fisso, portatile, indossabile o incorporato in un altro dispositivo. Cambiano la forma e lo scopo, ma tutti elaborano dati seguendo le istruzioni dei programmi.
]

== I sistemi embedded

Un *sistema embedded* è un particolare computer inserito in un dispositivo o in un macchinario per controllarne una o più funzioni. Il termine inglese _embedded_ significa *«incorporato»*.

Un computer da scrivania può essere usato per attività molto diverse, come scrivere, giocare e navigare online. Un sistema embedded è invece progettato per *compiti specifici*: nella lavatrice, per esempio, controlla le fasi del lavaggio.

#foto("robot.jpg", altezza: 52mm, didascalia: [Robot industriali nelle catene di montaggio: un esempio di sistemi progettati per funzioni specifiche.])

#esempio-teoria(titolo: [Esempi nell’uso quotidiano])[
  - *Elettrodomestici:* lavatrici, forni a microonde e frigoriferi.
  - *Automobili:* controllo del motore, degli airbag e del sistema *ABS*, che aiuta a evitare il bloccaggio delle ruote durante la frenata.
  - *Dispositivi medici:* il *pacemaker*, un apparecchio che aiuta il cuore a mantenere un ritmo regolare.
  - *Robotica:* robot industriali nelle catene di montaggio.
]

// Fonti: NHLBI, https://www.nhlbi.nih.gov/health/pacemakers/how-it-works
// e https://www.nhlbi.nih.gov/health/pacemakers/expect; Boston Scientific,
// https://www.bostonscientific.com/en-US/patients-caregivers/device-support/pacemaker/how-pacemakers-work.html
#block(width: 100%, breakable: false, fill: none, stroke: 0.8pt + rgb("#963B36"), inset: 10pt)[
  #grid(columns: (0.85fr, 1.35fr), column-gutter: 8mm,
    foto("pacemaker.jpg", altezza: 58mm, didascalia: [Il pacemaker è collegato al cuore e ne rileva l’attività elettrica.]),
    [
      #block(sticky: true, below: 6pt)[*Un computer che aiuta il cuore*]

      Il *pacemaker* è un piccolo computer che aiuta il cuore a battere con regolarità. Il modello illustrato viene impiantato *sotto la pelle, nella parte alta del torace*, ed è collegato al cuore da sottili fili.

Funziona grazie a una *batteria* e rimane attivo *giorno e notte*. Questo piccolo computer monitora il battito del cuore e, quando rileva che il cuore batte troppo lentamente, interviene inviando piccoli impulsi elettrici che lo stimolano a battere.

      #v(8pt)

      Anche qui ritroviamo i tre passaggi del *funzionamento di un computer*:

      - *Riceve dati:* rileva i segnali elettrici del cuore.
      - *Li elabora:* il programma controlla il tempo trascorso tra i battiti.
      - *Produce un risultato:* quando serve, il dispositivo invia un piccolo impulso elettrico che stimola il cuore a battere.

    ],
  )
]

== I server

Un *server* è un particolare computer che mette dati e servizi a disposizione di altri dispositivi attraverso una rete, come Internet. Per rendere disponibili questi servizi in ogni momento, normalmente rimane acceso *24 ore al giorno, 7 giorni su 7*.

Il server *riceve una richiesta e fornisce una risposta*. Per esempio, quando apriamo un *sito Internet*, il nostro dispositivo richiede i dati necessari per visualizzarlo. Il server li invia e il programma che usiamo per navigare, chiamato *browser*, li mostra sullo schermo.

Quando salviamo un file nel *cloud*, lo inviamo attraverso Internet a un server, per esempio di Google Drive. Questo server si trova in un luogo fisico del mondo, anche molto lontano da noi: conserva il file e lo rende accessibile tramite Internet. Per questo, *senza una connessione Internet non possiamo contattare il server* per aprire o aggiornare il file online.

#foto("server-ibm.jpg", altezza: 55mm, didascalia: [Sistemi server: computer che mettono dati e servizi a disposizione di altri computer.])

#esempio-teoria(titolo: [Esempi nell’uso quotidiano])[
  *Video e musica in streaming.* Quando guardiamo un video in *streaming*, i dati del video sono salvati sul server. Il server li invia poco alla volta via Internet al computer su cui guardiamo il video. La riproduzione comincia mentre i dati stanno ancora arrivando.

*Giochi online.* In molti giochi *multiplayer*, cioè con più giocatori, il server fa da *arbitro*. Riceve i comandi dei giocatori, applica le regole e aggiorna le posizioni e i punteggi. Poi invia gli aggiornamenti ai dispositivi dei partecipanti, così tutti vedono la stessa partita.

*Archiviazione nel cloud.* Servizi come Google Drive e iCloud conservano i file sui propri server. Possiamo accedere ai file da dispositivi diversi usando il nostro *account*, cioè il profilo personale con cui siamo registrati nel servizio. Per accedere usiamo, per esempio, un nome utente e una password.

*Siti web e posta elettronica.* I *web server* forniscono i dati delle pagine dei siti Internet. I *server di posta* ricevono e inoltrano i messaggi di posta elettronica, chiamati anche *email*.
]

#pagebreak()

= Le due parti fondamentali di un computer

I computer sono composti da due parti fondamentali, i componenti fisici e i programmi. I componenti fisici prendono il nome di *hardware*; i programmi prendono il nome di *software*. Le due parti lavorano insieme: per scrivere un documento, per esempio, usiamo una tastiera e uno schermo, ma anche un programma per scrivere.

== Hardware: i componenti fisici

L’*hardware*, indicato anche con la sigla *HW*, è l’insieme dei *componenti fisici* del computer. Comprende sia le parti interne sia i dispositivi collegati, come tastiera e monitor. La *scheda madre*, per esempio, è la scheda elettronica principale: collega tra loro diversi componenti interni.

Chi usa un computer si chiama *utente*. I dispositivi hardware permettono all’utente di *dialogare con il computer e utilizzarlo*, per esempio attraverso la tastiera o uno schermo touch. Permettono anche di *vedere i risultati sullo schermo* o di ascoltarli attraverso gli altoparlanti.

#grid(columns: (1fr, 1fr), column-gutter: 8mm,
  foto("/assets/immagini/4-hardware/scheda-madre.jpg", altezza: 30mm, didascalia: [Una scheda madre.]),
  foto("smartphone-interno.jpg", altezza: 30mm, didascalia: [I componenti fisici all’interno di uno smartphone.]),
)

== Software: i programmi

Il *software*, indicato anche con la sigla *SW*, è l’insieme dei *programmi* che il computer può eseguire. Un programma contiene le istruzioni per svolgere un compito: per esempio, sommare due numeri o mostrare una fotografia. Le istruzioni stabiliscono anche come rispondere ai comandi dell’utente. Dal software dipendono le schermate, i pulsanti e i *menu*, cioè gli elenchi di comandi tra cui possiamo scegliere.

I programmi vengono conservati nella memoria del dispositivo. Quando li usiamo, i componenti hardware ne eseguono le istruzioni.

#esempio-teoria[
  Il *sistema operativo* è il software che organizza il funzionamento del dispositivo: gestisce, per esempio, l’uso della memoria, dei file e dei dispositivi collegati. Permette inoltre di avviare gli altri programmi. *Windows* e *Android* sono sistemi operativi. Le *applicazioni*, o *app*, sono programmi per attività specifiche, come scrivere un documento, giocare o accedere ai file di Google Drive.
]

#grid(columns: (1.7fr, 1fr, 0.9fr), column-gutter: 8mm,
  foto("windows.jpg", altezza: 14mm, didascalia: [Windows.]),
  foto("android.jpg", altezza: 14mm, didascalia: [Android.]),
  foto("drive.jpg", altezza: 14mm, didascalia: [Google Drive.]),
)

#da-ricordare[Hardware e software lavorano insieme][
  L’hardware è la parte fisica del computer. Il software fornisce le istruzioni che l’hardware esegue: per svolgere un’attività servono entrambi.
]

]

#[
#import "/styles/didattica.typ": *
#import "/styles/template.typ": grigio
#set heading(numbering: none)
#set par(justify: false)
#pagebreak()

#titolo-sezione[Esercizi: introduzione ai computer]

#[
#set par(leading: 0.9em, spacing: 1.15em)

= 1. Completa il testo: i diversi computer

Completa il racconto con i termini studiati. Puoi usare anche i nomi inglesi.

Per la giornata dello sport, la classe organizza una gara di corsa. In laboratorio gli studenti preparano l’elenco dei partecipanti sui computer #vuoto(32mm), ciascuno con il proprio monitor e una tastiera separata.

Al traguardo manca una presa di corrente. Per registrare i tempi, Sara porta un computer #vuoto(32mm) che ha lo schermo e la tastiera uniti da una cerniera. Prima di uscire controlla che la #vuoto(32mm) sia carica.

Durante la corsa, Luca controlla il battito del cuore sullo smartwatch. Come gli occhiali intelligenti, lo smartwatch rientra nella categoria dei dispositivi #vuoto(32mm). Per misurare il battito e rilevare i movimenti del polso usa dei #vuoto(32mm).

A fine gara, Sara pubblica la classifica sul sito della scuola e spegne il suo computer. Anche la sera i compagni possono vedere i risultati. Quando aprono il link sul telefono, il #vuoto(32mm) che ospita il sito riceve la richiesta e invia i dati al #vuoto(32mm), che mostra la pagina sullo schermo.

Quando Luca torna a casa, mette la maglia in lavatrice. A decidere quando passare dal lavaggio al risciacquo è un computer che fa parte della lavatrice stessa. Questo tipo di computer si chiama sistema #vuoto(32mm).

= 2. Completa il testo: parti fisiche e programmi

Completa il testo con i termini studiati. In alcuni spazi servono due parole.

In laboratorio, il tecnico sostituisce una tastiera e aggiorna il programma di scrittura. Nel primo caso interviene sull’#vuoto(32mm), nel secondo sul #vuoto(32mm). La tastiera e la #vuoto(38mm) appartengono allo stesso gruppo, anche se una è sulla scrivania e l’altra collega tra loro i componenti interni del computer.

Anna apre un documento e preme il tasto con la freccia verso destra. Sullo schermo il cursore si sposta di un carattere. Poi avvia un videogioco e preme lo stesso tasto. Questa volta si muove il personaggio.

Come descriviamo i due casi con i termini inglesi studiati? Il computer riceve lo stesso #vuoto(30mm), ma produce un #vuoto(30mm) diverso. Il risultato cambia perché il computer esegue le #vuoto(34mm) del programma in uso.

Anna chiude il gioco e torna al documento. Il programma che gestisce la tastiera, lo schermo e le applicazioni aperte è il #vuoto(45mm). Windows e Android ne sono due esempi.
]

#pagebreak()

= 3. Completa la mappa

Scrivi le parole nei riquadri corretti. Usa ogni parola una sola volta.

#richiamo[
  *PAROLE:* software · server · hardware · wearable · embedded · portatile
]

#diagramma("/assets/svg/mappa-esercizi-introduzione-computer.svg")

#pagebreak()

= 4. Vero o falso?

Per ogni affermazione, spunta V se è vera o F se è falsa.

#let frasi = (
  [Solo i computer fissi e i portatili sono veri computer.],
  [Un sistema embedded svolge compiti specifici nel dispositivo in cui è incorporato.],
  [Il controller di una console è un programma e quindi fa parte del software.],
  [I server sono usati anche per fornire pagine web e gestire la posta elettronica.],
  [Salvare un file nel cloud significa conservarlo soltanto sul proprio dispositivo.],
  [Hardware e software collaborano per svolgere le attività del computer.],
  [Lo stesso computer può fare calcoli e scrivere testi usando programmi diversi.],
  [Un computer alimentato a batteria funziona senza energia elettrica.],
  [Un portatile deve rimanere sempre collegato a una presa di corrente.],
  [Un clic del mouse è un esempio di input.],
  [Un touchscreen serve soltanto a mostrare immagini.],
  [Uno smartwatch è un esempio di dispositivo indossabile.],
  [Un pacemaker può rilevare l’attività elettrica del cuore.],
  [Premendo lo stesso tasto si ottiene sempre lo stesso risultato, qualunque sia il programma in uso.],
  [Quando apriamo una pagina web, il browser chiede i dati a un server.],
  [In streaming la riproduzione inizia solo dopo aver ricevuto tutti i dati del video.],
  [In molti giochi online un server aggiorna le posizioni e i punteggi dei giocatori.],
  [Il sistema operativo gestisce i file e i dispositivi collegati.],
  [Per aprire un file nel cloud bisogna usare il dispositivo da cui lo si è caricato.],
  [Windows e Android sono programmi di scrittura.],
)

#let casella = box(width: 3mm, height: 3mm, stroke: 0.5pt + grigio)
#table(
  columns: (10mm, 1fr, 10mm, 10mm),
  align: (center, left, center, center),
  table.header([N.], [Affermazione], [V], [F]),
  ..frasi.enumerate(start: 1).map(((numero, frase)) => (str(numero), frase, casella, casella)).flatten(),
)

#pagebreak()

= 5. Rispondi e ragiona

Rispondi *sul quaderno* con frasi complete. Usa gli esempi della teoria quando ti sono utili.

#enum(
  indent: 5mm, body-indent: 0.6em, spacing: 0.8em,
  [Perché uno smartphone può essere considerato un computer? Indica almeno due attività che permette di svolgere.],
  [Che differenza c’è tra un computer portatile e un sistema embedded dentro una lavatrice? Considera lo scopo per cui vengono usati.],
  [Quando apri una pagina web, che cosa chiedi a un server? Che cosa riceve il tuo dispositivo?],
  [Considera uno smartphone. Indica due elementi hardware e due esempi di software e spiega la differenza tra i due gruppi.],
)

= 6. I computer embedded. Dove si nascondono?

*Da svolgere sul quaderno.*

Individuare un oggetto di uso quotidiano in cui non si pensava fosse presente un computer (sistema embedded). Descrivere l’oggetto, il suo funzionamento e il ruolo del computer al suo interno.

// Esempio di caricabatterie con microcontrollore e USB Power Delivery.
// https://www.infineon.com/products/universal-serial-bus/usb-c-ac-dc-and-dc-dc-charging-solutions/ez-pd-ccg3pa-usb-c-pd
// https://www.ti.com/lit/eb/slyy228/slyy228.pdf
#esempio-teoria(titolo: [Esempio · Il caricabatterie da muro])[
  In alcuni caricabatterie è presente un *piccolo computer*. Quando il telefono è in carica, il caricabatterie e il telefono possono comunicare. Il telefono, in base alle sue caratteristiche, può richiedere più o meno potenza di ricarica. Il piccolo computer all’interno del caricabatterie controlla se può soddisfare la richiesta e regola di conseguenza la potenza fornita. È grazie a questa comunicazione che possiamo utilizzare, per esempio, la *ricarica rapida*.

  #block(above: 10pt)[
    #image("/assets/immagini/3-introduzione-computer/caricabatterie.png", width: 100%, alt: "Smartphone e tablet collegati con cavi ai caricabatterie inseriti in una presa multipla.")
  ]
]
]
