# Compose

Le fichier `Compose.yml` contient les chaînes de caractères pour touches vives et le contenu des touches mortes, dont celui de la touche morte de composition éponyme appelée `Multi_key`, pour les dispositions de clavier définies dans le dépôt [dispoclavier/azerty-cds](https://github.com/dispoclavier/azerty-cds/). Son nom avec majuscule est calqué sur des noms de fichier dans `/usr/share/X11/locale/` sous Linux.

Ce fichier n’est pas au format YAML. L’extension `.yml` sert à la coloration syntaxique, et sous Windows elle facilite l’ouverture.

Le contenu de `Compose.yml` est dupliqué dans les quatre fichiers `compose-1.yml`, `compose-2.yml`, `compose-3.yml` et `compose-4.yml`. Ces partiels ne dépassent pas 2 Mo afin de bénéficier des fonctionnalités de `github.com`.

* `compose-1.yml` : séquences de composition dédiées
* `compose-2.yml` : touches mortes jusqu’à grec-ou-cerclé sauf touche morte groupe
* `compose-3.yml` : touches mortes à partir d’indice-ou-petite-capitale sauf touche morte groupe
* `compose-4.yml` : touche morte groupe

## Versionnage

### Dans le code source

Dans `Compose.yml` et `compose-1.yml`, le numéro de version est inclus sous la forme d’une chaîne de caractères pour touche vive, parce que ces dispositions de clavier sortent leur numéro de version par AltGr + Échap.

Le numéro de version sur trois nombres est complété par le numéro de build, aussi pour Linux (depuis le build 6.0.7.03, sans zéro de remplissage depuis 6.0.9.6) parce que le fichier `Compose.yml` sert aussi de code source au contenu de touches mortes transpilé pour Windows.

### Sur GitHub

#### Résumés de commit

Un numéro de commit complète le numéro de build pour aboutir à un identifiant unique utilisable comme résumé de commit, depuis la version 7.1.0.0.1).

Le numéro complet est de la forme MAJEURE.MINEURE.PATCH+BUILD.COMMIT depuis la 7.1.0+0.3.

#### Historique

L’historique des versions v1.0.0 à 1.6.0 a été restauré de [c6c939f](https://github.com/dispoclavier/azerty-complet/commit/c6c939f1ec1a84dc4a1ec4aaf49df552b887e5dd) à [bebf6f8](https://github.com/dispoclavier/azerty-complet/commit/bebf6f8e44270b5623bf4eae95454b8b657497e2).

## Documentation

Les touches mortes sont documentées sur la page [Touches mortes](https://dispoclavier.com/cds/touches-mortes/) et ses 30 sous-pages, une par touche morte, et sur celle des [séquences de composition](https://dispoclavier.com/cds/composition/) et sa sous-page pour les [symboles mathématiques](https://dispoclavier.com/cds/composition/symboles-mathematiques/).

Les tableaux d’entrée/sortie affichés sur ces pages sont générés à partir du fichier `Compose.yml` par le [script](https://github.com/dispoclavier/azerty-cds/blob/main/linux/outils/) `generate-html-tables.pl`.
