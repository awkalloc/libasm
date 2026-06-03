#ifndef LIBASM_H
# define LIBASM_H

# include <unistd.h>
# include <stdio.h>
# include <stdlib.h>
# include <string.h>
# include <fcntl.h>
# include <errno.h>

/* Learning labels, arguments, register. jump, mov, movzx, cmp and byte[] commands*/
size_t	ft_strlen(const char *s);
int     ft_strcmp(const char *s1, const char *s2);

/* Learning syscalls, errno_location amd push-pop in stack */
ssize_t  ft_write(int fd, const void *buf, size_t count);
ssize_t  ft_read(int fd, void *buf, size_t count);

/* Learning DF flag, and using global functions with rax register */
char    *ft_strcpy(char *dest, const char *src);
char    *ft_strdup(const char *s);

#endif