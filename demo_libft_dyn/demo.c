#include <stdio.h>
#include <stdlib.h>
#include "libft.h"

int	main(void)
{
	char	*joined;
	char	**parts;
	size_t	i;

	joined = ft_strjoin("Hello, ", "dynamic world!");
	if (!joined)
		return (1);
	printf("ft_strlen(joined) = %zu\n", ft_strlen(joined));
	ft_putendl_fd(joined, 1);
	parts = ft_split(joined, ' ');
	if (parts)
	{
		for (i = 0; parts[i]; i++)
		{
			printf("part[%zu] = '%s'\n", i, parts[i]);
			free(parts[i]);
		}
		free(parts);
	}
	free(joined);
	return (0);
}
