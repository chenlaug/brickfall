# Brick Breaker — Godot 4

[English](#english) · [Français](#français)
 
---

## English

A small brick breaker game I made in **Godot 4** to get better at **GDScript**.
It's my second learning project, after *Collecteur*, a mini-game I built to learn classes, inheritance and setters/getters.

### Features

- Paddle control: where the ball hits the paddle sets its bounce angle
- The ball speeds up with every brick you break (up to a max speed)
- Two kinds of bricks: normal ones break in 1 hit, strong ones take 3 hits and change color
- 3 lives, a win screen, a game over screen, and Space to play again
- Some juice: particles when a brick breaks, screen shake, a squash animation on the paddle and a trail behind the ball

### Controls

| Action | Keys |
| --- | --- |
| Move | Q / D or arrow keys |
| Launch the ball / replay | Space |

### What I practiced

- **Classes and inheritance**: `StrongBrick` extends `Brick` and only overrides how it looks
- **Setters**: health, score and lives update the game when they change
- **Signals**: bricks and the death zone tell the game what happened ("call down, signal up")
- **Instancing scenes from code**: the brick grid is built by a script
- **Game states** with an `enum` (ready, playing, game over, victory)
- **Physics** with `CharacterBody2D` and `move_and_collide()`
- **Effects**: `CPUParticles2D`, `Camera2D` shake, `Line2D` trail, tweens

### Project structure

```text
res://
├── Objects/
│   ├── Ball/            ball.tscn, ball.gd, line_2d.gd (trail)
│   ├── Brick/           Brick.tscn, brick.gd
│   │   └── StrongBrick/ StrongBrick.tscn, strong_brick.gd
│   ├── Paddle/          Paddle.tscn, paddle.gd
│   └── Main/            main.tscn, main.gd (game logic)
├── Hud/                 Hud.tscn, Hud.gd
├── Effects/             brick_particles.tscn, shakeCamera.gd
├── Theme/               theme.tres
├── Front/               font
├── Icon/                game icon
├── Trailer/             trailer video
└── Build/               exported builds
```

### Download

Play it in your browser on [itch.io](https://lilshuriken.itch.io/brickfall), or grab the latest version for **Windows** or **macOS** on the [Releases page](https://github.com/chenlaug/brickfall/releases).

- **Windows**: if SmartScreen shows a warning, click *More info* then *Run anyway*.
- **macOS**: the app isn't signed, so macOS may block it the first time. Go to *System Settings > Privacy & Security* and click *Open Anyway*.
### Run from source

1. Install [Godot 4](https://godotengine.org/download)
2. Open `project.godot`
3. Press **F5**

### Ideas for later

- More levels
- Power-ups (bigger paddle, multi-ball)
- A start menu
- Saving the best score

### Credits

- Font: **Neuromax** by [UICreative](https://uicreative.net/products/neuromax-display-sans-serif-font), free for personal use

Follow my progress on Bluesky: [@lilshuriken.bsky.social](https://bsky.app/profile/lilshuriken.bsky.social)
 
---

## Français

Un petit casse-briques que j'ai fait avec **Godot 4** pour progresser en **GDScript**.
C'est mon deuxième projet d'apprentissage, après *Collecteur*, un mini-jeu que j'avais fait pour apprendre les classes, l'héritage et les setters/getters.

### Fonctionnalités

- Contrôle de la raquette : l'endroit où la balle la touche décide de l'angle de rebond
- La balle accélère à chaque brique cassée (jusqu'à une vitesse max)
- Deux types de briques : les normales cassent en 1 coup, les solides en 3 et changent de couleur
- 3 vies, un écran de victoire, un écran de défaite, et Espace pour rejouer
- Des effets : particules quand une brique casse, tremblement d'écran, raquette qui s'écrase à l'impact et traînée derrière la balle

### Contrôles

| Action | Touches |
| --- | --- |
| Se déplacer | Q / D ou flèches |
| Lancer la balle / rejouer | Espace |

### Ce que j'ai travaillé

- **Classes et héritage** : `StrongBrick` hérite de `Brick` et ne change que son apparence
- **Setters** : la vie, le score et les vies mettent le jeu à jour quand ils changent
- **Signaux** : les briques et la zone de mort préviennent le jeu (« on appelle vers le bas, on signale vers le haut »)
- **Instancier des scènes par le code** : la grille de briques est construite par un script
- **États du jeu** avec un `enum` (prêt, en jeu, perdu, gagné)
- **Physique** avec `CharacterBody2D` et `move_and_collide()`
- **Effets** : `CPUParticles2D`, tremblement de `Camera2D`, traînée en `Line2D`, tweens

### Structure du projet

```text
res://
├── Objects/
│   ├── Ball/            ball.tscn, ball.gd, line_2d.gd (traînée)
│   ├── Brick/           Brick.tscn, brick.gd
│   │   └── StrongBrick/ StrongBrick.tscn, strong_brick.gd
│   ├── Paddle/          Paddle.tscn, paddle.gd
│   └── Main/            main.tscn, main.gd (logique du jeu)
├── Hud/                 Hud.tscn, Hud.gd
├── Effects/             brick_particles.tscn, shakeCamera.gd
├── Theme/               theme.tres
├── Front/               police
├── Icon/                icône du jeu
├── Trailer/             vidéo de présentation
└── Build/               versions exportées
```

### Télécharger

Récupérez la dernière version pour **Windows** ou **macOS** sur la [page des Releases](../../releases/latest).

- **Windows** : si SmartScreen affiche un avertissement, cliquez sur *Informations complémentaires* puis *Exécuter quand même*.
- **macOS** : l'application n'est pas signée, macOS peut donc la bloquer la première fois. Allez dans *Réglages Système > Confidentialité et sécurité* et cliquez sur *Ouvrir quand même*.

### Lancer depuis les sources

1. Installer [Godot 4](https://godotengine.org/download)
2. Ouvrir `project.godot`
3. Appuyer sur **F5**

### Idées pour la suite

- Plus de niveaux
- Des bonus (raquette plus grande, multi-balles)
- Un menu de départ
- Sauvegarder le meilleur score

### Crédits

- Police : **Neuromax** par [UICreative](https://uicreative.net/products/neuromax-display-sans-serif-font), gratuite pour un usage personnel

Suivez mes progrès sur Bluesky : [@lilshuriken.bsky.social](https://bsky.app/profile/lilshuriken.bsky.social)
 