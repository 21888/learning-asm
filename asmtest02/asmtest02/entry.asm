.586
.MODEL flat, stdcall

includelib user32.lib
includelib kerne132.lib

ExitProcess PROTO, dwExitCode:DWORD
MessageBoxA PROTO hWnd:DWORD, lpText:PTR BYTE, lpCaption:PTR BYTE, uType:DWORD

.data
Number DWORD 0
text db "shellcode",0
.code

main proc
	mov eax,5
	mov ebx,6
	add eax,ebx
	add eax,Number
	push 0
	push offset text
	push offset text
	push 0
	call MessageBoxA
	add esp,16
	call ExitProcess
main ENDP
END main