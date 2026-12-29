# Karlink V5.3 — Mobile Status & Swipe

Cette version reste dans le thème officiel Karlink et est optimisée pour l'affichage mobile.

## Modifications principales

### Authentification fidèle aux maquettes V3
- Welcome, Connexion, Inscription 1/2 et 2/2 utilisent le **logo officiel vertical** :
  1. icône Karlink en haut ;
  2. texte `Karlink` en dessous ;
  3. `Drive Together` sous le nom.
- Fond officiel Karlink.
- Boutons violet → bleu cyan.
- Interface responsive et plein écran sur mobile.

### Discussions
Glissez une discussion horizontalement :

**Vers la droite**
- Non lu
- Épingler / Désépingler

**Vers la gauche**
- Archiver
- Bloquer / Débloquer
- Supprimer

Les boutons apparaissent directement derrière la discussion, comme sur une application de messagerie mobile.

Les discussions archivées vont dans **Archivées** et peuvent être restaurées.

### Statuts Karlink
- Présentation par grandes cartes horizontales, inspirée des applications de messagerie modernes.
- Statut photo depuis caméra ou galerie.
- Statut texte avec choix du fond.
- Suppression manuelle d'un statut.
- Chaque statut reçoit :
  - `createdAt`
  - `expiresAt = createdAt + 24 heures`
- Le statut est retiré automatiquement après 24 h lorsque l'application est ouverte.
- Si l'application était fermée au moment de l'expiration, les statuts expirés sont supprimés au prochain démarrage.
- Les statuts actifs sont conservés localement pour le prototype.

### Responsive
- Le background couvre toujours tout l'écran.
- Sur téléphone, les pages utilisent toute la largeur disponible.
- Sur grand écran/Edge, le contenu garde une largeur maximale pour éviter un étirement excessif.
- Les pages défilantes ont une hauteur minimale égale à la hauteur de l'écran.

## Dépendances

```yaml
provider: ^6.1.2
http: ^1.2.2
shared_preferences: ^2.3.2
flutter_secure_storage: ^9.2.2
image_picker: ^1.1.2
record: ^5.1.2
flutter_slidable: ^3.1.1
```

## Lancer dans Edge

```bash
flutter pub get
flutter run -d edge
```

## Backend

Le projet reste API-ready. Chaque feature conserve son fichier service :
- `features/auth/auth_service.dart`
- `features/discussions/discussions_service.dart`
- `features/status/status_service.dart`
- `features/contacts/contacts_service.dart`
- etc.

L'adresse de l'API Spring Boot reste centralisée dans :

```text
lib/core/config/api_config.dart
```

## Important pour les statuts côté backend

Quand le backend sera connecté, le serveur devra également appliquer la règle des 24 h.
Le téléphone ne doit pas être l'unique autorité de suppression.

Exemple côté API :

```text
createdAt = 2026-09-20T20:00:00
expiresAt = 2026-09-21T20:00:00
```

L'API ne doit renvoyer que les statuts dont `expiresAt > maintenant`.
