section	.text           		; start of the executable code
	global ft_write				; so it can be used on other files
	extern __errno_location		; so we can set the error code set by syscall
ft_write:
	mov rax, 1		; setting rax = 1 is the code for write() syscall on x86_64 architecture
	syscall			; executes write()

	cmp rax, 0		; SF flag set if rax < 0 because rax = -errno
	jl .error		
	
	ret

.error:
	neg	rax			; rax = -rax

	push rax		; storing the value of rax in the stack (the code error)

	call __errno_location	; we call the __errno_location to store its pointer return on rax

	pop rdi			; retrieving the value stored in the stack in the rdi register
	mov [rax], edi	; we dereference rax (as it is a pointer) and we set it to the integer (32 bit so edi) of error code

	mov rax, -1
	ret				; return -1 as the normal behaviour in error case

;ssize_t  write(int fd, const void *buf, size_t count);
;
;fd -> rdi (1st arg), buf -> rsi (2nd arg), count -> rdx (3rd arg)
;
;When calling syscall:
;1 -> kernel checks rax value
;2 -> kernel reads rdi, rsi and rdx
;3 -> kernel executes write()
;4 -> kernel puts result in rax
;
; if rax >= 0 it was a succes
; if rax < 0 write() failed and rax = -errno