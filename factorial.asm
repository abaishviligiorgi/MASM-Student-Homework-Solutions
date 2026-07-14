.686                                    ; Use 80686 processor instruction set
.model flat, stdcall                    ; Set memory model to flat and calling convention to stdcall
includelib msvcrt.lib                   ; Include standard C runtime library
includelib ucrt.lib                     ; Include universal C runtime library
includelib legacy_stdio_definitions.lib ; Include standard I/O definitions for legacy functions

.code
main proc
    push ebp                            ; Prologue: Save previous stack base pointer
    mov ebp, esp                        ; Establish a new stack frame root
    sub esp, 8                          ; Allocate 8 bytes of local stack space (optional cleanup)

    ; -----------------------------------------------------------------
    ; LOOP 1: Calculate Factorial of 7 (7! = 5040)
    ; -----------------------------------------------------------------
    mov eax, 1                          ; Initialize EAX register to 1 (acts as accumulator for multiplication)
    mov ecx, 7                          ; Set counter ECX to 7 (starting point of factorial calculation)

loop1:
    imul eax, ecx                       ; Multiply EAX by ECX, store the result back in EAX (EAX = EAX * ECX)
    dec ecx                             ; Decrement the loop counter ECX by 1
    cmp ecx, 0                          ; Compare current counter value in ECX with 0
    jne loop1                           ; Jump back to loop1 if ECX is not equal to 0 (keep multiplying)

    mov ebx, eax                        ; Move the final result of 7! (5040) into EBX to preserve it

    ; -----------------------------------------------------------------
    ; LOOP 2: Calculate Factorial of 9 (9! = 362880)
    ; -----------------------------------------------------------------
    mov eax, 1                          ; Re-initialize EAX register to 1 for the next factorial computation
    mov ecx, 9                          ; Set counter ECX to 9 (starting point of the second factorial calculation)

loop2:
    imul eax, ecx                       ; Multiply EAX by ECX, store the result back in EAX (EAX = EAX * ECX)
    dec ecx                             ; Decrement the loop counter ECX by 1
    cmp ecx, 0                          ; Compare current counter value in ECX with 0
    jne loop2                           ; Jump back to loop2 if ECX is not equal to 0 (keep multiplying)

    ; -----------------------------------------------------------------
    ; PROGRAM EXIT
    ; -----------------------------------------------------------------
    mov esp, ebp                        ; Epilogue: Restore original stack pointer
    pop ebp                             ; Restore previous stack base pointer
    ret                                 ; Return from the main procedure to terminate the program
main endp
end main
