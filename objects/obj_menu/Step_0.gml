#region //keys
var key_up = keyboard_check_pressed(ord("W")) || keyboard_check_pressed(vk_up);
var key_down = keyboard_check_pressed(ord("S")) || keyboard_check_pressed(vk_down);
var key_active = keyboard_check_pressed(vk_space) || keyboard_check_pressed(vk_enter);
var key_back = keyboard_check_pressed(vk_escape);
#endregion

time_oscillate += 0.1;

// Menu Main
if (actual_menu == "Main") {
    if (key_up) {
        index--;
        if (index < 0) index = op_max_menu_main - 1;
    }

    if (key_down) {
        index++;
        if (index >= op_max_menu_main) index = 0;
    }

    if (key_active) {
        if (index == 0) {
            actual_menu = "Mode";
            index = 0;
        }
        if (index == 1) {
            actual_menu = "Works";
        }
        if (index == 2) {
            game_end();
        }
    }
}

// Menu Mode
else if (actual_menu == "Mode") {
    if (key_up) {
        index--;
        if (index < 0) index = op_max_menu_mode - 1;
    }

    if (key_down) {
        index++;
        if (index >= op_max_menu_mode) index = 0;
    }
	if (key_back) {
	actual_menu = "Main";
	index = 2;
	}

    if (key_active) {
        if (index == 0) {
            global.game_mode = "Singleplayer";
            room_goto_next();
        } 
        if (index == 1) {
            global.game_mode = "Versus";
            room_goto_next();
        }
		if (index == 2){
			global.game_mode = "VersusIA";
			room_goto_next();
		}
		if (index == 3) {
			actual_menu = "Main";
		}
    }
} else if (actual_menu == "Works") {
    if (key_back) {
        actual_menu = "Main";
        index = 0;
    }
}
