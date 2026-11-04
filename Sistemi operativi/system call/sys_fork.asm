SECTION .data
    strch   db      'Child process', 0Ah
    strpr   db      'Parent process', 0Ah

SECTION .text
    global _start

_start:
    ; SYS_FORK
    mov eax, 2          ; caricamento del codice della system call sys_fork in eax
    int 80h             ; passa il controllo al kernel per eseguire la system call

    cmp eax, 0          ; confronto con 0 del risultato della fork
    jz .child           ; se eax = 0 siamo nel figlio, salta a .child
    jg .parent          ; se eax > 0 siamo nel padre, salta a .parent

    mov ebx, eax        ; caricamento in ebx del codice di errore della fork
    jmp .exit           ; salta a .exit per terminare il programma

.child:
    mov edx, 13         ; numero di byte da scrivere
    mov ecx, strch      ; base address della stringa da stampare
    mov ebx, 1          ; file descriptor (1 = stdout)
    mov eax, 4          ; caricamento del codice della system call sys_write in eax
    int 80h             ; passa il controllo al kernel per eseguire la system call

    mov ebx, 0          ; codice d'uscita  (successo)
    jmp .exit           ; salto a .exit per la sys_exit

.parent:
    mov edx, 13         ; numero di byte da scrivere
    mov ecx, strpr      ; base address della stringa da stampare
    mov ebx, 1          ; file descriptor (1 = stdout)
    mov eax, 4          ; caricamento del codice della system call sys_write in eax
    int 80h             ; passa il controllo al kernel per eseguire la system call

    mov ebx, 0          ; codice d'uscita  (successo)
    jmp .exit           ; salto a .exit per la sys_exit

.exit:
    mov eax, 1          ; caricamento del codice della system call sys_exit in eax
    int 80h             ; passa il controllo al kernel per eseguire la system call