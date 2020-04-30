

 (di seguito semplicemnte chiamato il paradigma), che non è completamente un’innovazione ma più che altro una rivisitazione. In OOP separando le variabili di stato dai metodi che appartengono ad una classe possiamo ottenere relazioni molti a molti fra contenitori di variabili e cotenitori di metodi. Quindi l’oggetto creato può essere figlio di infinite combinazioni dei contenitori complicando anche i concetti di ereditarietà. Il paradigma fornisce strumenti aggiuntivi e logiche di programmazione che risolvono il problema dell’ereditarietà soggettiva (chiamata anche ereditarietà dinamica), infatti un istanza in EOP può assumere un comportamento dinamico come se in OOP potessimo cambiare classe d’appartenenza di un oggetto a runtime.

Il paradigma EOP (Entity Oriented Programming) utilizza due concetti principali :
    • Entità: è una struttura dati di un tipo ben definito, è il contenitore di variabili di stato all’interno di una classe. Una volta inizializzata con un Controller allora potrà usare i metodi di questo.
    • Controller: gestisce la logica di business, dall’inizializzazione alla lettura e modifica di una entity. Contiene i costruttori e i metodi di una classe. Può contenere anche variabili di stato ma non rimarranno legate all’entity e quindi inaccessibili all’esterno del contenitore.
Il paradigma nasce per superare i limiti della programmazione orientata agli oggetti, ottimizzando il riutilizzo del codice, la limitazione degli errori e la separazione del codice. Se consideriamo la programmazione Object-Oriented basata su due dimensioni (classi e metodi) rispetto alla programmazione strutturale che ha una sola dimensione (funzioni), possiamo dire che la programmazione Entity-Oriented aggiunge una terza dimensione (entity, controller, metodi).

Per spiegare in dettaglio il funzionamento del paradigma EOP bisogna conoscere bene i paradigmi principali della programmzione, in particolare i concetti base della programmazione imperativa e quella strutturata, quindi in modo approfondito il paradigma per la programmazione orientata ad oggetti. Possiamo infatti considerare questo paradigma un diretto discendente della OOP, che usa le funzionalità più importanti come ereditarietà, polimorfismo, incapsulamento ma viste dal punto di vista di un’entità governata da un Controller e non di un oggetto appartenente a una Classe.

"Make everything as simple as possible, but not simpler" - Albert Einstein

EOP mantiene non vuole complicare la programmazione, anzi semmai semplificarla, in piena regola KISS. Inoltre si vuole dare meno libertà al programmatore evitando mille modi di fare una cosa ed averne soltanto uno, ma espandibile e riutilizzabile, lasciando che la fantasia non venga limitata dalle imposizioni tecniche.
