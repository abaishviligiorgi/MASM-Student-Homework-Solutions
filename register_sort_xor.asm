mov eax,500    ; Load 500 into EAX register
mov ebx,700    ; Load 700 into EBX register
mov ecx,300    ; Load 300 into ECX register
mov edx,600    ; Load 600 into EDX register

queue:
    CMP eax,ebx   ; Compare EAX and EBX
    jg pirveli    ; Jump to pirveli if EAX is greater than EBX

erti:
    cmp ebx,ecx   ; Compare EBX and ECX
    jg meore      ; Jump to meore if EBX is greater than ECX
    cmp ecx,edx   ; Compare ECX and EDX
    jg mesame     ; Jump to mesame if ECX is greater than EDX
    jmp end456    ; Jump to end456 if all registers are sorted

pirveli:
    xor eax,ebx   ; XOR swap step 1: Combine EAX and EBX into EAX
    xor ebx,eax   ; XOR swap step 2: Extract original EAX into EBX
    xor eax,ebx   ; XOR swap step 3: Extract original EBX into EAX
    jmp erti      ; Jump back to erti label

meore:
    xor ebx,ecx   ; XOR swap step 1: Combine EBX and ECX into EBX
    xor ecx,ebx   ; XOR swap step 2: Extract original EBX into ECX
    xor ebx,ecx   ; XOR swap step 3: Extract original ECX into EBX
    cmp ebx,eax   ; Compare the new EBX value with EAX
    jl pirveli    ; Jump to pirveli if EBX is less than EAX
    jmp end456    ; Jump to end456 to exit

mesame:
    xor ecx,edx   ; XOR swap step 1: Combine ECX and EDX into ECX
    xor edx,ecx   ; XOR swap step 2: Extract original ECX into EDX
    xor ecx,edx   ; XOR swap step 3: Extract original EDX into ECX
    cmp ebx,ecx   ; Compare EBX with the new ECX value
    jg meore1     ; Jump to meore1 if EBX is greater than ECX
    jmp end456    ; Jump to end456 to exit

meore1:
    xor ebx,ecx   ; XOR swap step 1: Combine EBX and ECX into EBX
    xor ecx,ebx   ; XOR swap step 2: Extract original EBX into ECX
    xor ebx,ecx   ; XOR swap step 3: Extract original ECX into EBX
    cmp ebx,eax   ; Compare the new EBX value with EAX
    jl pirveli    ; Jump to pirveli if EBX is less than EAX

end456:
    ret           ; Return from the procedure
