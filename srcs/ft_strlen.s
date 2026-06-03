section	.text           	; start of the executable code
	global ft_strlen		; so it can be used on other files

ft_strlen:
    xor rax, rax        ; equivalent to rax = 0

.loop:
    cmp byte[rdi + rax], 0  ; dereference the pointer to read the value
    je .end                 ; if the comparaison is equal to 0, jumps to the .end label
    inc rax                 ; equivalent to rax = rax + 1
    jmp .loop               ; iterative call so it acts as a while/for

.end:
    ret                     ; returns the rax register value

;--------------------------------
;in C it will be:
;
;size_t  ft_strlen(const char *s)
;{
;    size_t  len = 0;
;
;    while (*s + len != '\0')
;        len++;
;    return (len);
;}