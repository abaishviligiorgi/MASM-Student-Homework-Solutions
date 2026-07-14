.686                                    ; Use 80686 processor instruction set
.model flat, stdcall                    ; Set flat memory model and stdcall convention
includelib msvcrt.lib                   ; Include standard C runtime library
includelib ucrt.lib                     ; Include universal C runtime library
includelib legacy_stdio_definitions.lib ; Include standard I/O definitions for legacy functions

extern printf: proc                     ; External library function to print outputs

.data
fmt db "The maximum number is: %d", 10, 0 ; Output format string for printing signed integers

.code
main proc
    push ebp                            ; Prologue: Save previous stack base pointer
    mov ebp, esp                        ; Establish a new stack frame root

    ; -----------------------------------------------------------------
    ; CASE 1: Compare 7 and 10 (EAX < EBX)
    ; -----------------------------------------------------------------
    mov eax, 7                          ; Load the first value (7) into EAX
    mov ebx, 10                         ; Load the second value (10) into EBX
    call max1                           ; Call the maximum procedure (larger value will be returned in EAX)
    
    ; Print the result of Case 1
    push eax                            ; Push the maximum result onto the stack for printf
    push offset fmt                     ; Push the format string address
    call printf                         ; Call standard printf to display the result
    add esp, 8                          ; Clean up the 8 bytes used by printf parameters from the stack

    ; -----------------------------------------------------------------
    ; CASE 2: Compare 10 and 3 (EAX > EBX)
    ; -----------------------------------------------------------------
    mov eax, 10                         ; Load the first value (10) into EAX
    mov ebx, 3                          ; Load the second value (3) into EBX
    call max1                           ; Call the maximum procedure (larger value will be returned in EAX)
    
    ; Print the result of Case 2
    push eax                            ; Push the maximum result onto the stack
    push offset fmt                     ; Push the format string address
    call printf                         ; Call standard printf to display the result
    add esp, 8                          ; Clean up the stack parameters

    ; -----------------------------------------------------------------
    ; PROGRAM EXIT
    ; -----------------------------------------------------------------
    mov esp, ebp                        ; Epilogue: Restore original stack pointer
    pop ebp                             ; Restore previous stack base pointer
    ret                                 ; Return to terminate the program
main endp

; =========================================================================
; MAXIMUM PROCEDURE (max1)
; Inputs:  EAX = First number, EBX = Second number
; Outputs: EAX = The larger of the two numbers
; =========================================================================
max1:
    cmp eax, ebx                        ; Compare the value in EAX with the value in EBX
    ja axa                              ; Jump to 'axa' if EAX is Above (greater than) EBX (unsigned check)
    mov eax, ebx                        ; If EBX is greater or equal, overwrite EAX with the value of EBX
    ret                                 ; Return back to the calling instruction in main

axa:
    ret                                 ; Return back to main (EAX already holds the maximum value)
end main
