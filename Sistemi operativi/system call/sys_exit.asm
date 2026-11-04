SECTION .text
    global _start

_start:
    ; SYS_EXIT
    mov ebx, 0          ; caricamento in ebx del valore d'uscita (0 = successo, 1 - 255 = errore)
    mov eax, 1          ; caricamento del codice della system call sys_exit in eax
    int 80h             ; passa il controllo al kernel per eseguire la system call