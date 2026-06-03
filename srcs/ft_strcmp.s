section	.text           	; start of the executable code
	global ft_strcmp		; so it can be used on other files

ft_strcmp:
	xor	rax, rax		; equivalent to rax = 0

.loop:
	movzx rax, byte[rdi]	; casting to unsigned char with movzx, and derefence with byte[]
    movzx rcx, byte[rsi]	; casting to unsigned char with movzx, and derefence with byte[]
    
	cmp rax, rcx
    jne .diff			; if the difference of s1 - s2 is not equal to 0, jump to .diff

	test rax, rax		; equivalent to cmp rax, 0. If *s1 == 0 go to .end
	je .diff

	inc rdi				; s1++
	inc rsi				; s2++
	jmp .loop

.diff:
	sub rax, rcx		; rax = rax - rbx (so *s1 - *s2)
	ret

;s1 (first argument) -> rdi & s2 (second argument) -> rsi
;movzx -> move and zero-extend. in this case is goint to copy the 8-bit of the string value,
;and then set the rest of high bits to zero, is a way to safely cast
;
;in C it will be:
;
;int	ft_strcmp(const char *s1, const char *s2)
;{
;   while (*s1 != '\0' && *s2 != '\0' && *s2 == *s1)
;	{
;		s1++;
;       s2++;
;	}
;   return (*s1 - *s2);
;}
