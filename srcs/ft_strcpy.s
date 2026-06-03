section	.text           	; start of the executable code
	global ft_strcpy		; so it can be used on other files

ft_strcpy:
	cld				; set the DF (direction flag) at 0 to increment the pointer during the copy
	push rdi		; pushing the destination pointer to the stack to save a copy from the start of it

.loop:
	mov al, [rsi]	; copying the first byte of the string to the 8-bit register of rax
	mov [rdi], al	; copying it to the rdi (destination)
	inc rsi			; src++
	inc rdi			; dest++

	test al, al		; if al == '\0' we reach the en of source
	jne .loop		; if not continue the loop

	pop	rax			; we copy the destination string into rax
	ret

; dest -> rdi (1st arg), src -> rsi (2nd arg)
;
;in C it will be
;
;char *ft_strcpy(char *dest, const char *src);
;{
;	size_t i;

;	for (i = 0; i < n && src[i] != '\0'; i++)
;		dest[i] = src[i];
;	for ( ; i < n; i++)
;		dest[i] = '\0';
;	return (dest);
;}