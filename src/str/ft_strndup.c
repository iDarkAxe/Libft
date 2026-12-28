/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   ft_strndup.c                                       :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: ppontet <ppontet@student.42lyon.fr>        +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2024/11/07 15:30:55 by ppontet           #+#    #+#             */
/*   Updated: 2026/12/28 23:10:54 by ppontet          ###   ########lyon.fr   */
/*                                                                            */
/* ************************************************************************** */

#include "libft.h"
#include <stddef.h>
#include <stdlib.h>

/**
 * @brief Create a copy of source into a new pointer of size len
 *	NEEDS to be freed

 * @param source string to copy
 * @param len size of the new string
 * @return char* pointer to the new string
 */
char	*ft_strndup(const char *source, size_t len)
{
	char	*pointer;
	size_t	count;

	count = ft_strlen(source);
	if (len > count)
		len = count;
	pointer = malloc(sizeof(char) * (len + 1));
	if (pointer == NULL)
		return (NULL);
	ft_memcpy(pointer, source, len);
	pointer[len] = '\0';
	return (pointer);
}
