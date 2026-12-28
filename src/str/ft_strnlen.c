/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   ft_strnlen.c                                       :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: ppontet <ppontet@student.42lyon.fr>        +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2024/11/04 16:35:19 by ppontet           #+#    #+#             */
/*   Updated: 2026/12/28 22:59:50 by ppontet          ###   ########lyon.fr   */
/*                                                                            */
/* ************************************************************************** */

#include <string.h>

size_t	strnlen(const char *the_string, size_t maxlen);

/**
 * @brief Len of string without '\0' but with a max len
 *
 * @param the_string string to check
 * @param maxlen max len to check
 * @return size_t len of the string
 */
size_t	strnlen(const char *the_string, size_t maxlen)
{
	char	*found;

	found = memchr(the_string, '\0', maxlen);
	if (found == NULL)
		return (maxlen);
	return (found - the_string);
}
