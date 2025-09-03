#region // Singleplayer Mode
if (global.game_mode == "Singleplayer" or global.game_mode == "VersusIA") {
    if (obj_ball.y < y) {
        y -= vspd;
    }
    else if (obj_ball.y > y) {
        y += vspd;
    }
}
#endregion

#region // Versus Mode
if (global.game_mode == "Versus") {
	#region // Teclas
	
	var key_up = keyboard_check(vk_up)
	var key_down = keyboard_check(vk_down)
	
	#endregion
	
	#region // Movimentação
		if key_up {
			y -= vspd;
		}

		if key_down {
			y += vspd;
		}
	#endregion
	}
#endregion

#region // limite da tela
if (y - sprite_height / 2 < 0) {
    y = sprite_height / 2;
}

if (y + sprite_height / 2 > room_height) {
    y = room_height - sprite_height / 2;
}
#endregion