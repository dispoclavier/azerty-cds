# 7.1.0-beta.13 (2026-12-06) préversion

## AZERTY DCS

L’AZERTY zéro prise de tête est disponible en préversion : les pilotes sont pleinement fonctionnels, mais la documentation est encore en cours de rédaction, d’où ce statut de version beta (build 7.1.0+25).

DCS, c’est *débogué, complété, semi-automatique.*

* Ce qui est « débogué » :
  * C’est tout d’abord le verrouillage en Majuscule :
    * Il ne met plus en accès direct :
      * le point d’interrogation (moins utile que la virgule, autant avec les chiffres qu’avec les lettres)
      * le symbole livre (pour "$" et "£" c’est comme pour "<" et ">")
      * le symbole micro (moins utile que l’astérisque, même avec les chiffres)
      * la touche morte tréma (pour faciliter les accents circonflexes sur le tout-en-capitales)
    * Il met en Majuscule :
      * les capitales des minuscules diacritées
      * l’espace fine insécable sur la barre d’espace, car en français, c’est le séparateur des milliers (exemple : 1 234 567,89 ; point de code : U+202F)
  * C’est ensuite le fonctionnement des touches mortes, à commencer par la touche morte accent circonflexe.
    * La touche morte accent circonflexe sert de touche "ê" devant "k", "l", "m", "n", "p", "q", "r", "t" et "v".
    * Sa double frappe suivie de "a" ou "o" insère "æ" ou "œ" ; suivie de "c", "d", "e", "g", "k", "l", "n", "r", "s", "t" ou "z", c’est "č", "ď", "ě", "ǧ", "ǩ", "ľ", "ň", "ř", "š", "ť" ou "ž" ; suivie d’une autre lettre, "Ɖ" (B), "ɖ" (b), "Ƒ" (F), "ƒ" (f), "Ə" (H), "ə" (h), "Ɩ" (I), "ɩ" (i), "Ĳ" (J), "ĳ" (j), "ʿ" (M), "ʾ" (m), "Ɂ" (Q), "ɂ" (q), "Ʋ" (U), "ʋ" (u), "Ɔ" (V), "ɔ" (v), "Ɛ" (X), "ɛ" (x), "Ʊ" (Y), ou "ʊ" (y), "ʔ" (?), "℣" (ç), "℟" (à) ; et suivie d’un symbole, "☆" (%), "⧸" (_), "•" (&), "␣" ($), "✘" (/), "✗" (*), "✓" (<), "✔" (>), "¿" (?), "ː" (;), "⋅" (:), "¡" (!), "➜" (é), "➔" (è).
    * Le point médian s’obtient lui aussi par double frappe d’accent circonflexe suivie de "p" ou "P", même s’il est bien plus pratique sur AltGr + R.
    * Le chapeau "^" est déjà sur AltGr + ⟦9ç^⟧. Désormais, le tilde ASCII "~" à son tour a sa touche vive : AltGr + T. Tout comme le grave ASCII "`" : AltGr + G.
    * Ainsi, appuyer sur la barre d’espace après une touche morte devient le moyen d’insérer le diacritique.
  * La touche AltGr est elle aussi déboguée, en ce qu’elle n’est plus un raccourci de Ctrl + Alt (sous Windows). Fini les interférences avec des raccourcis clavier d’applications.
  * Enfin (et ce n’est pas le moins utile des débogages), la touche ⟦²⟧ insère "ᵉ" en Majuscule, "³" en AltGr, et "ʳ" en Maj + AltGr, et elle est sensible au verrouillage en Majuscule afin que l’indicateur ordinal "ᵉ" reste en synergie avec les chiffres. ("ᵈ" et "ˢ" sont dans la touche morte exposant sur AltGr + A.)
* « Complété » par la prise en charge de l’écriture latine, de symboles mathématiques et de quelques autres symboles.
  * L’écriture latine est au niveau d’Unicode 18.0.
  * Les 1 142 symboles mathématiques pris en charge sont tous dans la touche morte de composition sur AltGr + ⟦+=}⟧, et certains sont aussi dans d’autres touches mortes.
  * Parmi les autres symboles se trouvent 155 émojis, soit la plupart de ceux codés sur moins de 4 octets.
  * Les 26 lettres émojis (pour les sites et navigateurs qui affichent les drapeaux) sont en AltEm, la modificatrice ajoutée sur la touche de verrouillage en Majuscule :
    * Gardez VerrMaj enfoncée en saisissant le code ISO à 2 lettres en minuscules.
    * Ajoutez l’appui sur Maj pour écrire en lettres émojis isolées.
      * ⚠ Les touches ⟦Z⟧, ⟦S⟧ et ⟦X⟧ boguent à ce niveau ; ces positions sont dupliquées après ⟦P⟧, ⟦M⟧ et ⟦N⟧.
    * Saisissez directement :
      * le drapeau de la France sur Maj + VerrMaj + ⟦.;⟧
      * le drapeau de l’Europe sur Maj + VerrMaj + ⟦/:⟧
      * le drapeau des Nations Unies sur Maj + VerrMaj + ⟦§!⟧
* « Semi‑automatique » au sens où, en AltGr sur leurs touches, les grandes ponctuations "?", ";", ":" et "!" sont espacées par la fine insécable, et les guillemets "«", "»", "‹" et "›" le sont – ou pas – en AltGr ou Maj + AltGr sur les six touches qui restent à droite. 

« Zéro prise de tête » parce que :

* Ce qui est marqué sur les touches reste là où c’est marqué.
* Sur 30 des 31 touches mortes, on appuie plusieurs (2, 3 ou 4) fois pour voir le caractère mort de base.
* La touche morte groupe, en AltGr sur accent circonflexe/tréma et sur Maj + AltGr + Q (pour la synergie avec les touches mortes en Maj + AltGr), sous Windows, parcourt les 12 groupes indéfiniment, mais la faire suivre d’un chiffre de 0 à 9 permet d’abréger, avec 0 à 2 pour les groupes 10 à 12.
* Les caractères invisibles ou homoglyphes sont rendus visibles ou distinguibles quand ils sont précédés de la touche morte accent circonflexe :
  * "-" : le trait d’union conditionnel sur Maj + AltGr + 5, pour ajouter une possibilité de coupure de ligne
  * "+" : le signe plus invisible sur Maj + AltGr + T, entre la partie entière et le numérateur, suivi de la barre de fraction sur Maj + AltGr + Y et du dénominateur
  * "☺" : le sélecteur de variante émoji sur Maj + AltGr + I, après un symbole au format texte pour en faire un émoji
  * "A" : le sélecteur de variante texte sur Maj + AltGr + A, après un émoji pour en faire un symbole au format texte
  * "␣" : l’espace invisible sur Maj + AltGr + K, pour ajouter une possibilité de coupure de ligne sans trait d’union — ou, au besoin, pour insérer un demi-codet haut : "𐞥" ⇐ AltGr + ⟦A⟧ [touche morte exposant], Maj + AltGr + ⟦K⟧ [espace invisible], AltGr + ⟦A⟧ [touche morte exposant], ⟦Q⟧ [minuscule q]
  * "|" : l’antiliant sur AltGr + W, entre deux lettres pour éviter une ligature
  * "|" : le point médian "·" U+00B7 sur AltGr + R, pour le catalan
  * "-" : le point d’hyphénation "‧" U+2027 sur AltGr + Z, pour marquer les syllabes
  * "×" : l’opérateur point "⋅" U+22C5 sur AltGr + C, dans les unités de mesure
  * "⊝" : le trait d’union insécable sur Maj + AltGr + 6, pour éviter une coupure de ligne
  * "½" : le tiret demi-cadratin "–" sur AltGr + S et sur Maj + AltGr + 3, pour les incises
  * "1" : le tiret cadratin "—" sur AltGr + Q et sur Maj + AltGr + 4, pour les pauses
  * "¾" : le tiret trois-quarts-de-cadratin "―" U+2015 sur Maj + AltGr + S et sur Maj + AltGr + 8, le tiret de dialogue
  * "⁒" : le signe moins "−" sur AltGr + B, assorti au signe plus "+" sur Maj + ⟦+=}⟧

Une [vue d’ensemble en 2 tableaux synoptiques](https://dispoclavier.com/doc/azerty-dcs/) à base du classeur [azerty-dcs.ods](https://github.com/dispoclavier/azerty-dcs/tree/main/vues/dispositions) est plus facile à consulter que les [vues de disposition](https://github.com/dispoclavier/azerty-dcs/blob/main/vues/readme.md), d’autant plus que le marquage des touches est 100 % respecté. Ces images et feuilles de calcul ne sont pas incluses dans les paquets d’installateurs afin de ne pas les alourdir, car avec les 5 113 séquences de composition et les 7 048 séquences à touches mortes (plus 2 629 séquences en 4 temps avec demi-codet haut), les 4 drivers (dont 2 pour le commun des ordinateurs) pèsent déjà 1 Mo.

L’AZERTY DCS, rétrocompatible, a des variantes retouchées et une variante redisposée, encore plus faciles à utiliser. Certes au prix de quelques disruptions ; mais au moins, la virgule et toutes les lettres du français restent à leurs places, et les grandes ponctuations, sur leurs touches (⟦?,⟧, ⟦.;⟧, ⟦/:⟧, ⟦§!⟧), ou alors elles sont ajoutées à la place de "%" ("« "), "µ" (" »"), "£" (" ›"), et à la place de la touche morte tréma ("‹ "), qui prend la place de "(", qui va sur AltGr + D comme *début,* à côté de ")" sur AltGr + F comme *fin,* laissant sa place sur ⟦°)]⟧ à l’arobase, ainsi encore plus facile à saisir que sur le Mac, et aussi facile que la perluète sur l’AZERTY PC traditionnel et l’AZERTY DCS.


