# 🧱 cub3d

A raycasting-based 3D maze exploration project in C using MiniLibX, developed collaboratively as part of the 42 curriculum.

## 📖 About

`cub3d` is a core project of the 42 curriculum. The goal of this project is to build a simple 3D engine inspired by classic games like *Wolfenstein 3D*, using raycasting to render a maze from a first-person perspective.

## 🎮 Gameplay & Controls

The program loads a valid `.cub` map file and renders the maze in a first-person view.

The player can move through the map while the engine handles wall rendering, collision detection, and camera rotation.

### Map Elements

- `1` — wall
- `0` — empty space
- `N`, `S`, `E`, `W` — player starting position and orientation

Maps must be closed and surrounded by walls.

### Controls

- `W` — move forward
- `S` — move backward
- `A` — move left
- `D` — move right
- `←` — rotate camera left
- `→` — rotate camera right
- `ESC` — exit the program

## 🧩 What’s Included

This project includes:

- raycasting-based 3D rendering
- map parsing and validation
- textured walls by orientation
- floor and ceiling colors
- player movement and collision detection
- camera rotation

## 🗂️ Project Structure

```text
cub3d/
├── Makefile
├── README.md
├── .gitignore
├── mlx_supp
├── inc/
│   └── cub3d.h
├── src/
│   ├── ...
├── maps/
│   └── ...
├── textures/
│   └── ...
├── libft/
│   └── ...
├── get_next_line/
│   └── ...
└── mlx_linux/
    └── ...
```

## 🚀 Usage

Clone the repository and move into the project folder:

```bash
git clone https://github.com/bde-luce/cub3d.git
cd cub3d
```

Compile the project:

```bash
make
```

After compilation, the project generates the `cub3D` executable.

Run the program with a valid `.cub`map file:

```bash
./cub3D maps/default.cub
```

## ⚙️ Makefile Rules

The Makefile supports the following commands:

- `make` or `make all` — compiles the project

- `make clean` — removes object files

- `make fclean` — removes object files and the executable

- `make re` — rebuilds everything from scratch

## 👥 Collaboration

This project was developed collaboratively as part of the 42 curriculum.

## 📝 Notes

This project is part of the 42 School curriculum. The repository was later reorganized for clearer structure and presentation.