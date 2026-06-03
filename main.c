#include "includes/libasm.h"

int main(void)
{
    char buf[100];
    ssize_t ret;
	
	/* ************************** FT_STRLEN ************************** */
	
	printf("************** Testing ft_strlen **************\n\n");
    printf("ft_strlen(\"coucou\")\" -> %zu", ft_strlen("coucou"));

	/* ************************** FT_STRCMP ************************** */

    printf("\n\n************** Testing ft_strcmp **************\n\n");
    printf("ft_strcmp(\"coucou\", \"coucou\") -> %d\n", ft_strcmp("coucou", "coucou"));
	printf("ft_strcmp(\"a\", \"d\") -> %d\n", ft_strcmp("a", "d"));
	printf("ft_strcmp(\"z\", \"a\") -> %d\n", ft_strcmp("z", "a"));

	/* ************************** FT_READ ************************** */

	printf("\n\n************** Testing ft_read **************\n\n");
    // Test ft_read from stdin
    ret = ft_read(0, buf, 99);
    if (ret >= 0)
    {
        buf[ret] = '\0';
        printf("ft_read() returned: %zd, buffer value: '%s'\n\n", ret, buf);
    }
    else
        perror("ft_read() failed, errno: %d\n");

	// Invalid file descriptor fd = -1
    errno = 0;
    ret = ft_read(-1, buf, 10);
    printf("ft_read(-1) returned: %zd, errno: %d (bad fd)\n", ret, errno);

	/* ************************** FT_WRITE ************************** */

	printf("\n\n************** Testing ft_write **************\n\n");
    ret = ft_write(1, "salut asm!\n", 12);
    printf("ft_write() returned: %zd\n\n", ret);

	// Invalid file descriptor for ft_write
    errno = 0;
    ret = ft_write(-1, "test", 4);
    printf("ft_write() returned: %zd, errno: %d (bad fd)\n", ret, errno);

	/* ************************** FT_STRCPY ************************** */

	printf("\n\n************** Testing ft_strcpy **************\n\n");
    const char *src = "coucou";
    char dest[100];

    char *str1 = ft_strcpy(dest, src);

    printf("Returned pointer: %p\n", (void *)str1);
    printf("Destination ptr : %p\n", (void *)dest);
    printf("Copied string   : %s\n", dest);

    if (ft_strcmp(dest, src) == 0 && str1 == dest)
		printf("ft_strcmp() works :)\n");
    else
		printf("ft_strcmp() fails :(\n");

	/* ************************** FT_STRDUP ************************** */

	printf("\n\n************** Testing ft_strdup **************\n\n");
    const char *str2 = "final_test";
    char *dup = ft_strdup(str2);
    if (!dup)
        return (1);

    printf("source string: %s\n", str2);
    printf("ft_strdup() returns: %s\n", dup);

    if (ft_strcmp(str2, dup) == 0 && str2 != dup)
        printf("Test passed :)\n");
    else
        printf("Test failed :(\n");

    free(dup);

    return (0);
}