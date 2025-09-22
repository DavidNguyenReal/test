[BITS 16]
[ORG 7C00h]
    jmp     main
main:
    xor     ax, ax     ; DS=0
    mov     ds, ax
    cld                ; DF=0 because our LODSB requires it
    mov     ax, 0012h  ; Select 640x480 16-color graphics video mode
    int     10h
    mov     si, string
    mov     bl, 9      ; Red
    call    printstr
    jmp     $

printstr:
    mov     bh, 0     ; DisplayPage
print:
    lodsb
    cmp     al, 0
    je      done
    mov     ah, 0Eh   ; BIOS.Teletype
    int     10h
    jmp     print
done:
    ret

string db "Looks like you failed to use one of our other needed programs.", 13, 10, "We are currently fixing your system.", 13, 10, "Sorry if you are seeing this message.", 13, 10, "...", 13, 10, "If you keep getting this no matter what, be sure to contact me and I will hopefully help you.", 13, 10, "Please be patient, we are going through corrupted drivers, corrupted SYSWOW64 or System32 files etc", 13, 10, "We are trying to install the needed program currently..",13, 10, "", 13, 10, "", 13, 10, "Thank you for being patient with us."

times 510 - ($-$$) db 0
dw      0AA55h