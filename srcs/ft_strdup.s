section	.text           	; start of the executable code
	global ft_strdup		; so it can be used on other files
	extern ft_strlen		; so we can call it on ft_strdup
	extern ft_strcpy		; so we can call it on ft_strdup
	extern malloc			; so we can call it on ft_strdup

ft_strdup:
	call ft_strlen		; value is stored in rax, ft_strlen uses rdi as input and rax as output
	inc rax				; rax = ft_strlen(s) + 1

	push rdi			; store source pointer on the stack
	mov rdi, rax		; put a copy of rax in rdi, the register that malloc will call for knowing the length of memory to allocate
	call malloc			; rax = malloc(rdi)
	
	cmp rax, 0
	je	.error


	pop rsi				; retrieve from the stack the original string as the source (2nd argument)
	mov rdi, rax		; copy the 
	call ft_strcpy		; ft_strcpy(dest(rdi), src(rsi))
	
	ret

.error:
	xor rax, rax		; return NULL
	ret

;in C it will be:
;
;char *ft_strdup(const char *s)
;{
;	size_t len = ft_strlen(s);
;	char *dup = malloc(len + 1);
;	if (!dup)
;		return (NULL);
;	for (size_t i = 0; i <= len; i++)
;		dup[i] = s[i];
;	return (dup);
;}