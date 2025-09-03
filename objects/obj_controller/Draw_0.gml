draw_set_font(fnt_menu);
draw_set_halign(fa_center);
draw_set_valign(fa_top);

var centerX = room_width / 2;

draw_set_color(c_black);
draw_text(centerX - 100 + 2, 0 + 2, "Player 1: " + string(global.point_ball_player1));

draw_set_color(c_white);
draw_text(centerX - 100, 0, "Player 1: " + string(global.point_ball_player1));

draw_set_color(c_black);
draw_text(centerX + 100 + 2, 0 + 2, "Player 2: " + string(global.point_ball_player2));

draw_set_color(c_white);
draw_text(centerX + 100, 0, "Player 2: " + string(global.point_ball_player2));

