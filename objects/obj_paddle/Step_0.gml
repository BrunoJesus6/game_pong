	#region // Jogando
if (global.game_mode == "Singleplayer") {
#region // Teclas
var key_up = keyboard_check(ord("W"));
var key_down = keyboard_check(ord("S"));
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

#region // IA Versus IA
if (global.game_mode == "VersusIA") {
    if (obj_ball.y < y) {
        y -= vspd;
    }
    else if (obj_ball.y > y) {
        y += vspd;
    }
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
