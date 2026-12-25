# 7.1.0-beta.18 (2026-12-21)

## AZERTY CDS

L’AZERTY zéro prise de tête change la vie, pas le clavier : il complète la panoplie tout en s’effaçant discrètement derrière le marquage des touches de l’AZERTY PC. Pour simplifier la dactylographie, pas le français.

L’AZERTY CDS est en beta mais les pilotes sont pleinement fonctionnels (build 7.1.0+30), seule la documentation est en cours de complétion.

### L’essentiel en cinq points

1. L’**oe entrelacé** est dans la double frappe de la touche morte accent circonflexe, par "o" ou "O".
2. Quatre **majuscules diacritées** sont en Maj + AltGr sur les touches de leurs minuscules.
3. Pour le **tout-en-capitales diacrité,** cinq capitales diacritées sont en Maj sur ces touches.
4. **Touche "ê" virtuelle :** taper "e" est facultatif entre la touche morte accent circonflexe et "l", "m", "n", "p", "q", "r", "t" et "v".
5. **Aide-mémoires visuels :** En plus des deux [vues de disposition](https://dispoclavier.com/cds/#vue-azerty-cds), un [tableau synoptique](https://dispoclavier.com/doc/azerty-cds/) est à votre disposition.

### Pourquoi l’AZERTY CDS ?

CDS, c’est *complété, débogué, semi-automatique.* À part cela, la disposition des touches est 100 % rétrocompatible. Vous continuez d’écrire comme d’habitude tout en sachant que ce qu’il faut est désormais à portée de doigts, et que le clavier fonctionne enfin mieux.

* Ce qui est « débogué » :
  * C’est tout d’abord le verrouillage en Majuscule :
    * Il ne met plus en accès direct :
      * le point d’interrogation (moins utile que la virgule, autant avec les chiffres qu’avec les lettres)
      * le symbole livre (pour "$" et "£" c’est comme pour "<" et ">")
      * le symbole micro (moins utile que l’astérisque, même avec les chiffres)
      * la touche morte tréma (pour faciliter les accents circonflexes sur le tout-en-capitales)
    * Il met en accès direct, en plus des capitales de l’alphabet de base :
      * les chiffres, pour des ordinateurs sans pavé numérique et d’autres claviers compacts
      * l’indicateur ordinal "ᵉ" sur la touche E00 à gauche du ⟦1&⟧
      * le point, ainsi au même niveau que la virgule et les chiffres
      * le signe plus et la barre oblique, ainsi au même niveau que l’astérisque
      * les symboles degré, pour cent et paragraphe, très utiles avec les chiffres.
    * Il met en Majuscule :
      * les capitales des minuscules diacritées (assorties aux capitales de l’alphabet de base)
      * l’espace fine insécable sur la barre d’espace (le séparateur des milliers en français et dans une cinquantaine d’autres langues ; exemple : 1 234 567,89 ; point de code : U+202F)
  * C’est ensuite le fonctionnement des touches mortes, à commencer par la touche morte accent circonflexe.
    * La touche morte accent circonflexe sert de touche "ê" devant "l", "m", "n", "p", "q", "t" ou "v" : pour écrire "être", le "e" après la touche morte accent circonflexe devient facultatif.
    * Sa double frappe insère :
      * "œ" ou "Œ" quand elle est suivie de "o" ou "O"
      * "æ" ou "Æ" quand elle est suivie de "a" ou "A"
      * "č", "ď", "ě", "ǧ", "ǩ", "ľ", "ň", "ř", "š", "ť" ou "ž" quand elle est suivie de "c", "d", "e", "g", "k", "l", "n", "r", "s", "t" ou "z"
      * Quand elle est suivie d’une autre lettre ou d’une ponctuation (ici entre parenthèses), c’est "Ɖ" (B), "ɖ" (b), "Ƒ" (F), "ƒ" (f), "Ə" (H), "ə" (h), "Ɩ" (I), "ɩ" (i), "Ĳ" (J), "ĳ" (j), "ʿ" (M), "ʾ" (m), "Ɂ" (Q), "ɂ" (q), "Ʋ" (U), "ʋ" (u), "Ɔ" (V), "ɔ" (v), "Ɛ" (X), "ɛ" (x), "Ʊ" (Y), "ʊ" (y), "ʔ" (.), "℣" (ç), "℟" (à), "➜" (é), "➔" (è), "¿" (?), "¡" (!), "ː" (;), "☆" (%), "•" (&), "␣" ($), "✗" (*), "✘" (/), "✓" (<), "✔" (>).
      * Le point médian "·" s’obtient lui aussi par double frappe d’accent circonflexe, suivie de "p" ou "P", même s’il est bien plus pratique sur AltGr + R.
      * L’opérateur point "⋅", aussi (suivie du deux-points), même s’il est bien plus pratique sur AltGr + C.
      * Suivie du tiret du 8 "_", la double frappe d’accent circonflexe insère la grande oblique "⧸" U+29F8, utile dans les noms de fichier tout en s’affichant souvent comme un slash ordinaire "/".
    * Le chapeau "^" est déjà sur AltGr + ⟦9ç^⟧. Désormais :
      * le tilde ASCII "~" à son tour a sa touche vive : AltGr + T
      * tout comme le grave ASCII "`" : AltGr + G
      * Ainsi, appuyer sur la barre d’espace après une touche morte devient le moyen d’insérer le diacritique. Les diacritiques combinants ont le pouvoir de diacriter beaucoup plus de lettres que les touches mortes qui, elles, ne peuvent contenir (sous Windows) que les seules lettres précomposées (pourvu qu’elles se trouvent dans le plan multilingue de base).
    * La touche ⟦²⟧ insère :
      * "ᵉ" en Majuscule
      * "³" en AltGr
      * "ʳ" en Maj + AltGr
      * et elle est sensible au verrouillage en Majuscule afin que l’indicateur ordinal "ᵉ" reste en synergie avec les chiffres.
      * Les deux autres indicateurs ordinaux français "ᵈ" et "ˢ" sont dans la touche morte exposant sur AltGr + A.
  * La touche AltGr est elle-même déboguée (sous Windows) : elle a cessé d’être un raccourci de Ctrl + Alt.
    * 👍 Fini les interférences avec des raccourcis clavier d’applications.
* « Complété » par la prise en charge de l’écriture latine, de symboles mathématiques et de quelques autres symboles :
  * L’écriture latine est au niveau d’Unicode 18.0.
  * Les 1 142 symboles mathématiques pris en charge sont tous dans la touche morte de composition sur AltGr + ⟦+=}⟧, et certains sont aussi les groupes des symboles et dans d’autres touches mortes.
  * Parmi les autres symboles se trouvent 155 émojis, soit la plupart de ceux codés sur moins de 4 octets.
  * Les 26 lettres émojis (pour les sites et navigateurs qui affichent les drapeaux) sont en AltEm, la modificatrice ajoutée sur la touche de verrouillage en Majuscule :
    * Gardez VerrMaj enfoncée en saisissant le code ISO à 2 lettres en minuscules.
    * Ajoutez l’appui sur Maj pour écrire en lettres émojis isolées.
      * ⚠ Les touches ⟦Z⟧, ⟦S⟧ et ⟦X⟧ boguent à ce niveau ; ces positions sont dupliquées après ⟦P⟧, ⟦M⟧ et ⟦N⟧.
    * Saisissez directement :
      * le drapeau de la France sur Maj + VerrMaj + ⟦.;⟧
      * le drapeau de l’Europe sur Maj + VerrMaj + ⟦/:⟧
      * le drapeau des Nations Unies sur Maj + VerrMaj + ⟦§!⟧
* « Semi‑automatique » au sens où :
  * en AltGr sur leurs touches, les grandes ponctuations "?", ";", ":" et "!" sont espacées par la fine insécable
  * les guillemets "«", "»", "‹" et "›" le sont – ou pas – en AltGr ou Maj + AltGr sur les six touches qui restent à droite :
    * les guillemets espacés "« " et " »" sur AltGr + ⟦%ù⟧ et AltGr + ⟦µ*⟧
    * les guillemets isolés "«" et "»" sur Maj + AltGr + ⟦%ù⟧ et Maj + AltGr + ⟦µ*⟧
    * les guillemets simples espacés "‹ " et " ›" sur Maj + AltGr + ⟦¨^⟧ et Maj + AltGr + ⟦£$¤⟧
    * les guillemets simples isolés "‹" et "›" sur Maj + AltGr + ⟦°)]⟧ et Maj + AltGr + ⟦+=}⟧

« Zéro prise de tête » est une grande promesse… qui pourtant ne reste pas sans se réaliser, car :

* Ce qui est marqué sur les touches reste là où c’est marqué.
* Sur 30 des 31 touches mortes, on appuie plusieurs (2, 3 ou 4) fois pour voir le caractère mort de base.
* La touche morte groupe, en AltGr sur accent circonflexe/tréma et sur Maj + AltGr + Q (en synergie avec les touches mortes en Maj + AltGr), sous Windows, parcourt les 12 groupes indéfiniment, mais la faire suivre d’un chiffre de 0 à 9 permet d’abréger, avec 0 à 2 pour les groupes 10 à 12.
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

### Disposition

Une [vue d’ensemble en 2 tableaux synoptiques](https://dispoclavier.com/doc/azerty-cds/) à base du classeur [azerty-cds.ods](https://github.com/dispoclavier/azerty-cds/tree/main/vues/dispositions) est complémentaire des [vues de disposition](https://github.com/dispoclavier/azerty-cds/blob/main/vues/readme.md) et du marquage des touches, 100 % respecté.

Ces images ne sont pas incluses dans le paquet d’installateurs `kbfrcds_AZERTY-CDS_[version+build]_installation.zip` afin de ne pas l’alourdir, car avec les 5 113 séquences de composition et les 7 056 séquences à touches mortes (plus 2 629 séquences en 4 temps avec demi-codet haut), les 4 drivers (dont 2 pour le commun des ordinateurs) pèsent déjà 1 Mo.

À la place, les quatre images haute définition qui, même compressées, totalisent à elles seules un autre mégaoctet sont disponibles dans `AZERTY-CDS_images.zip`.

Le jour où vous déciderez de découvrir les nouvelles fonctionnalités, vous vous rendrez compte que ça change la vie. De plus, tout cela est gratuit à vie, parce que d’autres – même l’État français, donc vous aussi – ont déjà payé.

L’AZERTY CDS, rétrocompatible, a des variantes retouchées et une variante redisposée, encore plus faciles à utiliser. Certes au prix de quelques disruptions ; mais au moins, la virgule et toutes les lettres du français restent à leurs places, et les grandes ponctuations, sur leurs touches (⟦?,⟧, ⟦.;⟧, ⟦/:⟧, ⟦§!⟧), ou alors elles sont ajoutées à la place de "%" ("« "), "µ" (" »"), "£" (" ›"), et à la place de la touche morte tréma ("‹ "), qui prend la place de "(", qui va sur AltGr + D comme *début,* à côté de ")" sur AltGr + F comme *fin,* laissant sa place sur ⟦°)]⟧ à l’arobase, ainsi encore plus facile à saisir que sur le Mac, et aussi facile que la perluète sur l’AZERTY PC traditionnel et l’AZERTY CDS.

### Comment installer l’AZERTY CDS ?

1. Installer le [MSKLC](https://www.microsoft.com/en-us/download/details.aspx?id=102134) et faire compiler les drivers à partir du code source téléchargeable ci-dessous, ou télécharger le premier paquet dans cette liste :

| Variante        | Paquet téléchargeable                                         |
|:----------------|:--------------------------------------------------------------|
| Rétrocompatible | kbfrcds_AZERTY-CDS_[version+build]_installation.zip           |
| Retouchée       | kbfrFRs_AZERTY-CDS-retouché_[version+build]_installation.zip  |
| Bretonne        | kbbrFRs_Breton-AZERTY-CDS_[version+build]_installation.zip    |
| Africaine       | kbfrAFs_Afrique-AZERTY-CDS_[version+build]_installation.zip   |
| Polynésienne    | kbfrPFs_Polynésie-AZERTY-CDS_[version+build]_installation.zip |
| Redisposée      | kbfrFRr_AZERTY-CDS-redisposé_[version+build]_installation.zip |

2. Soumettre à l’antivirus puis extraire tout.
3. Ouvrir les propriétés du `setup.exe`, cocher la case « ☐ Débloquer » en bas à droite, puis valider « OK ».
4. Lancer le `setup.exe`, approuver dans le contrôle de compte d’utilisateur, fermer le message de confirmation.

Après le prochain démarrage, l’AZERTY CDS peut être choisi comme disposition de clavier par défaut dans « Plus de paramètres de clavier » qui s’ouvrent depuis la « barre de langues » dans l’icône de langue « FRA » près de l’horloge dans la barre des tâches. Retourner dans « Heure et langue » puis aller dans « Saisie » → « Paramètres avancés de clavier » pour choisir la disposition de clavier destinée à « Remplacer la méthode d’entrée par défaut ».

### Comment désinstaller l’AZERTY CDS ?

#### Méthode A

1. Aller dans les Paramètres → Applications → Applications installées.
2. Chercher « AZERTY CDS » dans la liste, cliquer sur les trois points puis sur « Désinstaller ».

#### Méthode B

1. Relancer le `setup.exe`.
2. Dans la boîte de dialogue qui s’ouvre, laisser le choix sur « Remove the keyboard layout » et valider « Finish ».
3. Aller chercher la boîte de dialogue « Contrôle de compte d’utilisateur » dans la barre des tâches et cliquer sur « Oui ».
4. Fermer le message de confirmation.


