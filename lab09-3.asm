SECTION .text
    global _start

_start:
    pop ecx           ; argc (nombre d'arguments)

print_args:
    pop ebx           ; argv[i] (argument actuel)
    cmp ebx, 0
    je exit
    
    ; Calcul de la longueur
    mov edi, ebx
    call strlen
    
    ; Affichage de l'argument
    mov edx, eax      ; longueur
    mov ecx, ebx      ; adresse de la chaîne
    mov ebx, 1        ; stdout
    mov eax, 4        ; sys_write
    int 0x80
    
    ; Nouvelle ligne
    push ecx
    mov ecx, newline
    mov edx, 1
    mov ebx, 1
    mov eax, 4
    int 0x80
    pop ecx
    
    dec ecx
    jnz print_args

exit:
    mov eax, 1
    mov ebx, 0
    int 0x80

strlen:
    push ebx
    mov ebx, edi
    xor eax, eax
.loop:
    cmp byte [ebx+eax], 0
    je .done
    inc eax
    jmp .loop
.done:
    pop ebx
    ret

SECTION .data
newline db 0xa
