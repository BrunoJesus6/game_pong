#region // Delay para começar a mover
if (!can_move) {
    move_delay -= 1;
    if (move_delay <= 0) {
        can_move = true;
    } else {
        exit;
    }
}
#endregion

#region // Timer do som
if (sound_timer > 0) {
    sound_timer -= 1;
}
#endregion

#region // Movimentação 
x += lengthdir_x(spd, direction);
y += lengthdir_y(spd, direction);
#endregion

#region // Limites superior e inferior (bounce)
if (y - sprite_height / 2 < 0) {
    y = sprite_height / 2;
    direction = 360 - direction;
    if (sound_timer == 0) {
        audio_play_sound(snd_boing, 1, false);
        sound_timer = 10;
    }
}

if (y + sprite_height / 2 > room_height) {
    y = room_height - sprite_height / 2;
    direction = 360 - direction;
    if (sound_timer == 0) {
        audio_play_sound(snd_boing, 1, false);
        sound_timer = 10;
    }
}
#endregion 

#region // Colisão com paddles
if (place_meeting(x, y, obj_paddle)) {
    direction = 180 - direction;
    spd += variationSpd;
    if (sound_timer == 0) {
        audio_play_sound(snd_boing, 1, false);
        sound_timer = 10;
    }
}

if (place_meeting(x, y, obj_paddle2)) {
    direction = 180 - direction;
    spd += variationSpd;
    if (sound_timer == 0) {
        audio_play_sound(snd_boing, 1, false);
        sound_timer = 10;
    }
}
#endregion

#region // Limite horizontal + gol
// Gol do Player 1
if (x + (sprite_width / 2) > room_width) {
    global.point_ball_player1 += 1;
    instance_destroy();
    instance_create_layer(room_width/2, room_height/2, "Gameplay", obj_ball);
}

// Gol do Player 2
if (x - (sprite_width / 2) < 0) {
    global.point_ball_player2 += 1;
    instance_destroy();
    instance_create_layer(room_width/2, room_height/2, "Gameplay", obj_ball);
}
#endregion
