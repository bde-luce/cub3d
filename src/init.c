/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   init.c                                             :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: bde-luce <bde-luce@student.42.fr>          +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2026/01/07 16:46:58 by frteixei          #+#    #+#             */
/*   Updated: 2026/02/11 13:42:11 by bde-luce         ###   ########.fr       */
/*                                                                            */
/* ************************************************************************** */

#include "../inc/cub3d.h"

/**
 * Loads a texture from an XPM file into the given texture structure.
 */
static void	load_texture(t_game *game, t_tex *tex, char *path, t_config *config)
{
	tex->img = mlx_xpm_file_to_image(game->mlx, path,
			&tex->width, &tex->height);
	if (!tex->img)
		clean_free_exit(1, config);
	tex->data = mlx_get_data_addr(tex->img, &tex->bpp,
			&tex->size_line, &tex->endian);
	if (!tex->data)
		clean_free_exit(1, config);
}

/**
 * Loads all wall textures defined in the configuration.
 */
static void	load_all_textures(t_game *game, t_config *config)
{
	load_texture(game, &game->no, config->no, config);
	load_texture(game, &game->so, config->so, config);
	load_texture(game, &game->we, config->we, config);
	load_texture(game, &game->ea, config->ea, config);
}

/**
 * Initializes the game window, image buffer, and textures.
 */
void	init_game(t_game *game, t_config *config)
{
	game->map = config->map;
	game->mlx = mlx_init();
	if (!game->mlx)
		clean_free_exit(1, config);
	load_all_textures(game, config);
	game->win = mlx_new_window(game->mlx, WIN_W, WIN_H, "Cub3d");
	if (!game->win)
		clean_free_exit(1, config);
	game->img = mlx_new_image(game->mlx, WIN_W, WIN_H);
	if (!game->img)
		clean_free_exit(1, config);
	game->data = mlx_get_data_addr(game->img, &game->bpp,
			&game->size_line, &game->endian);
	if (!game->data)
		clean_free_exit(1, config);
	mlx_put_image_to_window(game->mlx, game->win, game->img, 0, 0);
}
