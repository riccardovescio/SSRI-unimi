# Sistemi Operativi (FAD003 - FAD0A0)

Questa cartella raccoglie esercizi, laboratori e progetti svolti durante il corso di **Sistemi Operativi**.

## Contenuto

Ogni sottocartella corrisponde a un esercizio, a un laboratorio o a un progetto relativo agli argomenti trattati durante il corso.

## Tecnologie utilizzate

- Assembly
- C
- Python

## Materiale teorico

Per approfondire gli argomenti teorici del corso viene utilizzato il libro online *Operating Systems: Three Easy Pieces* di Remzi H. Arpaci-Dusseau e Andrea C. Arpaci-Dusseau.

[OSTEP](https://pages.cs.wisc.edu/~remzi/OSTEP/)

## Repository di supporto

Per lo svolgimento di alcuni esercizi teorici viene utilizzata una repository GitHub separata contenente emulatori dedicati alla simulazione di concetti e meccanismi dei sistemi operativi.
Gli emulatori permettono di svolgere esercizi in modo interattivo e di osservare il comportamento dei meccanismi analizzati durante il corso.

[Remzi Arpaci-Dusseau OS](https://github.com/remzi-arpacidusseau/ostep-homework)

### Virtualizzazione della CPU
- Introduzione ai processi ([`cpu-intro`](https://github.com/remzi-arpacidusseau/ostep-homework/tree/master/cpu-intro)):
simula l'esecuzione dei processi, le transizioni di stato (ready, running, blocked) e l'interazione con le operazioni di I/O.

- API dei processi ([`cpu-api`](https://github.com/remzi-arpacidusseau/ostep-homework/tree/master/cpu-api)):
simula l'utilizzo delle system call per la gestione dei processi (creazione, attesa, sostituzione e comunicazione, come `fork`, `wait`, `exec` e pipe).

- CPU Scheduling ([`cpu-sched`](https://github.com/remzi-arpacidusseau/ostep-homework/tree/master/cpu-sched)):
simula il comportamento dei principali algoritmi di scheduling (FIFO, SJF, RR) per l'analisi delle metriche di performance (turnaround, risposta, attesa).

- Multi-Level Feedback Queue ([`cpu-sched-mlfq`](https://github.com/remzi-arpacidusseau/ostep-homework/tree/master/cpu-sched-mlfq)):
esercizi incentrati sulle code a feedback multi-livello, gestione delle priorità dinamiche e prevenzione della starvation.

### Virtualizzazione della memoria
- Segmentazione ([`vm-segmentation`](https://github.com/remzi-arpacidusseau/ostep-homework/tree/master/vm-segmentation)):
simulazione della traduzione degli indirizzi di memoria, registri base-bound e analisi della frammentazione.

- Paging ([`vm-paging`](https://github.com/remzi-arpacidusseau/ostep-homework/tree/master/vm-paging)):
simulazione della traduzione degli indirizzi virtuali in indirizzi fisici tramite l'uso della tabella delle pagine (page table), scomposizione in VPN e offset, e gestione dei riferimenti di memoria.

- Meccanismi di traduzione e TLB ([`vm-mechanism`](https://github.com/remzi-arpacidusseau/ostep-homework/tree/master/vm-mechanism)):
simula il funzionamento del TLB nella traduzione degli indirizzi virtuali, l'impatto dell'hit rate e le prestazioni di accesso alla memoria.

- Tabelle delle pagine compatte ([`vm-smalltables`](https://github.com/remzi-arpacidusseau/ostep-homework/tree/master/vm-smalltables)):
simula l'uso di strutture di paginazione multilivello per ridurre l'overhead di memoria nella traduzione degli indirizzi.

- Oltre la memoria fisica ([`vm-beyondphys`](https://github.com/remzi-arpacidusseau/ostep-homework/tree/master/vm-beyondphys)):
simula l'esecuzione di processi oltre la RAM fisica tramite swap su disco, gestione dei page fault e caricamento delle pagine.

- Politiche di rimpiazzamento ([`vm-beyondphys-policy`](https://github.com/remzi-arpacidusseau/ostep-homework/tree/master/vm-beyondphys-policy)):
simula le politiche di sostituzione delle pagine (come FIFO, LRU, OPT e Clock) per confrontare hit rate, miss e page fault.

### Persistenza e file system
- Dischi e I/O ([`file-disks`](https://github.com/remzi-arpacidusseau/ostep-homework/tree/master/file-disks)):
simula il comportamento di un disco e le politiche di scheduling delle richieste di I/O (come SSTF, SATF e BS) per valutare tempi di seek, rotazione e throughput.

- Implementazione del file system ([`file-implementation`](https://github.com/remzi-arpacidusseau/ostep-homework/tree/master/file-implementation)):
simula un file system simile a VSFS (inode, data bitmap, inode bitmap e blocchi dati) per analizzare allocazione, frammentazione e operazioni su file e directory.

<br>

> **Nota**: Per lanciare gli emulatori, è necessario clonare la repository ufficiale di supporto (`git clone URL_REPO`) e avviare i rispettivi script Python passando i parametri desiderati (es. `python nome.py -h` per visualizzare la guida).

## Laboratorio

Cheatsheet con riferimenti alle system call e comandi per la shell Linux.

[Cheatsheet](https://typst.app/project/rbWTCLS8oYqrrn4bzfl06o)

## Note

Gli esercizi e i progetti presenti in questa cartella sono stati sviluppati a
scopo didattico per approfondire il funzionamento dei sistemi operativi e la
programmazione a basso livello.