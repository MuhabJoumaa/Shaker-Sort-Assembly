.586
.model flat, stdcall
option casemap:none

.code
ShakerSort proc uses esi edi ecx edx ebx eax arrayLength:dword, firstElementAddress:dword
    mov ecx, arrayLength
    dec ecx
    xor edx, edx
    mov ebx, 1
    mov eax, firstElementAddress
    sort_loop:
        test ebx, ebx
        jz sort_done
        mov ebx, 0
        mov esi, edx
        forward_pass:
            cmp esi, ecx
            jge forward_done
            mov edi, [eax + esi * 4]
            mov ebx, [eax + esi * 4 + 4]
            cmp edi, ebx
            jle no_swap_forward
            mov dword ptr [eax + esi * 4], ebx
            mov dword ptr [eax + esi * 4 + 4], edi
            mov ebx, 1
            no_swap_forward:
                inc esi
                jmp forward_pass
            forward_done:
                dec ecx
                test ebx, ebx
                jz sort_done
                mov ebx, 0
                mov esi, ecx
        backward_pass:
            cmp esi, edx
            jle backward_done
            mov edi, [eax + esi * 4 - 4]
            mov ebx, [eax + esi * 4]
            cmp edi, ebx
            jle no_swap_backward
            mov dword ptr [eax + esi * 4 - 4], ebx
            mov dword ptr [eax + esi * 4], edi
            mov ebx, 1
            no_swap_backward:
                dec esi
                jmp backward_pass
            backward_done:
                inc edx
                jmp sort_loop
        sort_done:
    ret
ShakerSort endp

end