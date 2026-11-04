SECTION .bss
    sinput:    resb    255

SECTION .text
    global _start

_start:
    ; SYS_READ
    mov edx, 255        ; numero massimo di byte da leggere
    mov ecx, sinput     ; indirizzo del buffer dove salvare i byte letti
    mov ebx, 0          ; file descriptor (0 = stdin)
    mov eax, 3          ; caricamento del codice della system call sys_read in eax
    int 80h             ; passa il controllo al kernel per eseguire la system call

    mov ebx, 0          ; caricamento in ebx del valore d'uscita
    mov eax, 1          ; caricamento in eax del codice della system call sys_exit
    int 80h             ; richiesta di interruzione