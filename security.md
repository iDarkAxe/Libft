# Security

## Failles confirmées ou fortes suspects

| Priorité | Fonction / emplacement | Problème |
| --- | --- | --- |
| Haut | ft_strndup, src/str/ft_strdup.c:53-68 | Copie len octets sans s’arrêter au '\0': lecture hors limites si la source est plus courte. Si len == SIZE_MAX, len + 1 déborde, puis l’allocation et les écritures débordent du tas. Les deux cas ont été reproduits avec ASan. |
| Haut | ft_strlcat, src/str/ft_strlcat.c:31-40 | ft_strlen(dst) lit dst sans limite avant de tenir compte de size. Un buffer de 4 octets sans '\0' provoque un stack-buffer-overflow ASan. Un dst == NULL peut également aboutir à une écriture via NULL. |
| Haut | ft_strnstr, src/str/ft_strnstr.c:31-45 | Lecture non bornée de big malgré len, avec débordement ASan. De plus, l’absence de correspondance peut retourner &big[0] au lieu de NULL: ft_strnstr("a", "z", 10) retourne "a". |
| Haut | ft_putnstr_fd, src/print/ft_putstr_fd.c:39-46 | Appelle ft_strlen(s) alors que len est fourni. Sur un buffer non terminé de len octets, ASan confirme une lecture hors limites; même len == 0 peut déclencher ce scan. |
| Haut | ft_memset64, src/mem/ft_memset.c:88-109 | Aligne seulement sur 4 octets avant des stores uint64_t. UBSan confirme un store désaligné; cela peut planter sur une architecture strictement alignée. |
| Haut | ft_strmapi, src/str/ft_strmapi.c:31-39 | La garde est incorrecte et déréférence s. Avec s != NULL et f == NULL, le callback nul est appelé: segfault reproduit avec ASan. |
| Haut | ft_swap_nodes, src/lst/manipulation/ft_swap_nodes.c:26-40,50-78 | Ne vérifie pas que les nœuds appartiennent à la liste. find_prev retourne NULL à la fois pour la tête et pour un nœud introuvable. Un nœud étranger corrompt ou tronque la liste: reproduit. Les échanges entre nœuds valides testés fonctionnent. |
| Haut si OOM | ft_strjoins_va, src/str/ft_strjoins_va.c:37-52 | Le résultat de malloc n’est pas vérifié avant ft_memcpy: échec d’allocation → écriture via NULL. La somme des tailles n’est pas protégée contre le débordement. |
| Moyen | ft_memset et ft_memset64, src/mem/ft_memset.c:67,100 | (uint8_t)value * constante est fait en arithmetic signée. Pour value == 255, UBSan confirme un signed integer overflow dans les deux versions. |
| Moyen | ft_atoi, src/ft_atoi.c:38-47; ft_atoi_base, src/ft_atoi_base.c:44-50 | Accumulations signées sans détection fiable de débordement. UBSan confirme l’overflow de ft_atoi; le cast final vers int peut aussi tronquer silencieusement. |
| Moyen | ft_putnbr_fd, src/print/ft_putnbr_fd.c:31-38 | ft_putnbr_fd(LLONG_MIN, fd) fait -n en signed: UB UBSan, et sortie incorrecte (-( sur le test). |
| Moyen | ft_putpointer_fd, src/print/ft_putpointer_fd.c:21-26 | Convertit le pointeur en int, tronquant les adresses 64 bits. Test: 0x123456789 est affiché 0x23456789. Les erreurs d’écriture sont aussi masquées. |
| Moyen/portabilité | ft_printf / ft_dprintf, src/ft_printf/ft_printf.c:100-141 | va_list est transmis par valeur aux helpers alors que va_arg est utilisé: usage non portable/indéfini selon C. %p récupère aussi un argument comme long long au lieu de void *. |
| Moyen/API | ft_strchr, inc/libft.h:84 contre src/str/ft_strchr.c:15,24 | Le header déclare char *, l’implémentation const char *: types de fonction incompatibles entre unités de compilation. |
