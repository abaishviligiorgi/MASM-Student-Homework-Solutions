.686                                    ; Use 80686 processor instruction set
.model flat, stdcall                    ; Set flat memory model and stdcall convention
includelib msvcrt.lib                   ; Include standard C runtime library
includelib ucrt.lib                     ; Include universal C runtime library
includelib legacy_stdio_definitions.lib ; Include standard I/O definitions for legacy functions

extern printf: proc                     ; External library function to print outputs

.data
fmt db "Factorial result: %u", 10, 0    ; Output format string for printing unsigned integers

.code
main proc
    push ebp                            ; Prologue: Save previous stack base pointer
    mov ebp, esp                        ; Establish a new stack frame root

    ; -----------------------------------------------------------------
    ; CASE 1: Calculate Factorial of 3 (3! = 6)
    ; -----------------------------------------------------------------
    mov eax, 3                          ; Load the input value 3 into EAX
    call factorial                      ; Call the factorial procedure (result will be in EAX)
    
    ; Print the result of 3!
    push eax                            ; Push the computed result onto the stack for printf
    push offset fmt                     ; Push the format string address
    call printf                         ; Call standard printf to display the result
    add esp, 8                          ; Clean up the 8 bytes used by printf parameters from the stack

    ; -----------------------------------------------------------------
    ; CASE 2: Calculate Factorial of 17 (17! with 32-bit overflow wraparound)
    ; -----------------------------------------------------------------
    mov eax, 17                         ; Load the input value 17 into EAX
    call factorial                      ; Call the factorial procedure (result will be in EAX)
    
    ; Print the result of 17!
    push eax                            ; Push the computed result onto the stack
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
; FACTORIAL PROCEDURE
; Inputs:  EAX = The integer value to calculate the factorial for
; Outputs: EAX = The computed factorial result
; =========================================================================
factorial:
    mov ecx, eax                        ; Copy the input value from EAX to the loop counter ECX
    mov eax, 1                          ; Initialize EAX to 1 (acts as the multiplication accumulator)

looper:
    imul eax, ecx                       ; Multiply current accumulator by the counter (EAX = EAX * ECX)
    dec ecx                             ; Decrement the counter ECX by 1
    jnz looper                          ; Jump back to 'looper' if ECX is Not Zero (NZ flag is set)
    
    ret                                 ; Return back to the calling instruction in main
end main
