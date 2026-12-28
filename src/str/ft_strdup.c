/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   ft_strdup.c                                        :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: ppontet <ppontet@student.42lyon.fr>        +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2024/11/07 15:30:55 by ppontet           #+#    #+#             */
/*   Updated: 2026/12/28 23:12:26 by ppontet          ###   ########lyon.fr   */
/*                                                                            */
/* ************************************************************************** */

#include "libft.h"
#include <stddef.h>
#include <stdlib.h>

/**
 * @brief Create a copy of source into a new pointer
 *	NEEDS to be freed

 * @param source string to copy
 * @return char* pointer to the new string
 */
char	*ft_strdup(const char *source)
{
	char	*pointer;
	size_t	count;

	count = ft_strlen(source);
	pointer = malloc(sizeof(char) * (count + 1));
	if (pointer == NULL)
		return (NULL);
	ft_memcpy(pointer, source, count);
	pointer[count] = '\0';
	return (pointer);
}
