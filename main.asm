.586p
.model flat, stdcall
option casemap: none

include C:\masm32\include\windows.inc
include C:\masm32\include\kernel32.inc  
includelib C:\masm32\lib\kernel32.lib            
include C:\masm32\include\user32.inc        
includelib C:\masm32\lib\user32.lib         
include C:\masm32\include\masm32.inc  
includelib C:\masm32\lib\masm32.lib  
include C:\masm32\include\msvcrt.inc 
includelib C:\masm32\lib\msvcrt.lib  
include C:\masm32\macros\macros.asm
include C:\Users\muhab\Documents\shakersort.inc
includelib C:\Users\muhab\Documents\shakersort.lib

COOR STRUC
    X dw ?
    Y dw ?
COOR ends

.data
dwBytes dd 0
szAppName db "Shaker Sort Lab", 0
newline db 13, 10
fmt_1 db "%hd", 0
fmt_space db " ", 0
fmt_input db "Enter 20 elements:", 13, 10, 0
message2 db "Original array:", 13, 10, 0
message3 db "Sorted array:", 13, 10, 0
Mass_N equ 20

.data?
hStdOut HANDLE ?
hStdIn HANDLE ?
position LABEL DWORD
CursorPosition COOR <?>
Mass dd Mass_N dup(?)

.code
InputArray macro arrayLength:req, firstElementAddress:req
    local input_loop, input_end
    mov esi, 0
	input_loop:
        cmp esi, arrayLength
        jge input_end
        invoke crt_scanf, addr fmt_1, addr firstElementAddress[esi * 4]
        inc esi
        jmp input_loop
input_end:
endm

OutputArray proc uses esi eax arrayLength:dword, firstElementAddress:dword
    mov esi, 0
    output_loop:
        cmp esi, arrayLength
        jge output_end
        mov eax, firstElementAddress
        mov eax, [eax + esi * 4]
        invoke crt_printf, addr fmt_1, eax
        invoke crt_printf, addr fmt_space
        inc esi
        jmp output_loop
    output_end:
    ret

OutputArray endp

main proc
    invoke SetConsoleOutputCP, 1251
    invoke SetConsoleCP, 1251
    invoke SetConsoleTitleA, addr szAppName
    invoke GetStdHandle, STD_OUTPUT_HANDLE
    mov hStdOut, eax
    invoke GetStdHandle, STD_INPUT_HANDLE
    mov hStdIn, eax
    invoke WriteConsole, hStdOut, addr fmt_input, sizeof fmt_input - 1, addr dwBytes, 0
    InputArray Mass_N, Mass
    invoke WriteConsole, hStdOut, addr message2, sizeof message2 - 1, addr dwBytes, 0
    invoke OutputArray, Mass_N, addr Mass
    invoke ShakerSort, Mass_N, addr Mass
    invoke WriteConsole, hStdOut, addr newline, 2, addr dwBytes, 0
    invoke WriteConsole, hStdOut, addr message3, sizeof message3 - 1, addr dwBytes, 0
    invoke OutputArray, Mass_N, addr Mass
    invoke WriteConsole, hStdOut, addr newline, 2, addr dwBytes, 0
    inkey "Press any key to exit..."
    invoke ExitProcess, 0
main endp

end main