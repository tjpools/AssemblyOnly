includelib ucrt.lib
includelib legacy_stdio_definitions.lib

EXTERN printf: PROC

.DATA
fmtStr byte 'The sum is %d', 10, 0  ; Format string for printf

.CODE
main PROC
	sub rsp, 38h                    ; Allocate 56 bytes of shadow space plus alignment
	
	mov eax, 10                     ; Move 10 into eax
	mov ebx, 20                     ; Move 20 into ebx
	add eax, ebx                    ; Add ebx to eax (eax = 30)
	
	lea rcx, fmtStr                 ; First parameter (RCX): format string address
	mov edx, eax                    ; Second parameter (RDX): sum value (30)
	call printf                     ; Call printf
	
	xor eax, eax                    ; Return 0 (success)
	add rsp, 38h                    ; Deallocate shadow space
	ret                             ; Return from main
main ENDP
END