/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   demo.c                                             :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: pierre <pierre@student.42lyon.fr>          +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2026/12/28 22:35:13 by pierre            #+#    #+#             */
/*   Updated: 2026/12/28 22:36:03 by pierre           ###   ########lyon.fr   */
/*                                                                            */
/* ************************************************************************** */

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
		i = 0;
		while (parts[i])
		{
			printf("part[%zu] = '%s'\n", i, parts[i]);
			free(parts[i]);
			i++;
		}
		free(parts);
	}
	free(joined);
	return (0);
}
