SECTION .data
    msg     db      'Hello World!', 0Ah

SECTION .text
    global _start

_start:
    ; SYS_WRITE
    mov edx, 13         ; numero di byte da scrivere
    mov ecx, msg        ; base address della stringa da stampare
    mov ebx, 1          ; file descriptor (1 = stdout)
    mov eax, 4          ; caricamento del codice della system call sys_write in eax
    int 80h             ; passa il controllo al kernel per eseguire la system call

    mov ebx, 0          ; caricamento in ebx del valore d'uscita
    mov eax, 1          ; caricamento in eax del codice della system call sys_exit
    int 80h             ; richiesta di interruzione