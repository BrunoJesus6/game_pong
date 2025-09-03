draw_set_font(fnt_menu);

var dist = 50;
var gui_largura = display_get_gui_width();
var gui_altura = display_get_gui_height();
var x1 = gui_largura / 2;
var y1 = gui_altura / 2;

if (actual_menu == "Main") {
    for (var i = 0; i < op_max_menu_main; i++) {
        var palavra = options_menu_main[i];
        var texto_x = x1 - (string_width(palavra) / 2);
        var texto_y = y1 + (dist * i);

        var cor_texto = (i == index) ? c_yellow : c_white;

        for (var j = 1; j <= string_length(palavra); j++) {
            var letra = string_char_at(palavra, j);
            var letra_x = texto_x;
            var letra_y = texto_y + sin(time_oscillate + j * 0.5) * 3;

            draw_set_color(c_black);
            draw_text(letra_x + 2, letra_y + 2, letra);

            draw_set_color(cor_texto);
            draw_text(letra_x, letra_y, letra);

            texto_x += string_width(letra);
        }
    }
}

else if (actual_menu == "Mode") {
    for (var i = 0; i < op_max_menu_mode; i++) {
        var palavra = options_menu_mode[i];
        var texto_x = x1 - (string_width(palavra) / 2);
        var texto_y = y1 + (dist * i);

        var cor_texto = (i == index) ? c_yellow : c_white;

        for (var j = 1; j <= string_length(palavra); j++) {
            var letra = string_char_at(palavra, j);
            var letra_x = texto_x;
            var letra_y = texto_y + sin(time_oscillate + j * 0.5) * 3;

            draw_set_color(c_black);
            draw_text(letra_x + 2, letra_y + 2, letra);

            draw_set_color(cor_texto);
            draw_text(letra_x, letra_y, letra);

            texto_x += string_width(letra);
        }
    }
}

else if (actual_menu == "Works") {
    for (var i = 0; i < array_length(text_menu_Horks); i++) {
        var linha = text_menu_Horks[i];
        var texto_x = x1 - (string_width(linha) / 2);
        var texto_y = y1 - dist * 2 + dist * i;

        for (var j = 1; j <= string_length(linha); j++) {
            var letra = string_char_at(linha, j);
            var letra_x = texto_x;
            var letra_y = texto_y + sin(time_oscillate + j * 0.5) * 3;

            draw_set_color(c_black);
            draw_text(letra_x + 2, letra_y + 2, letra);

            draw_set_color(c_white);
            draw_text(letra_x, letra_y, letra);

            texto_x += string_width(letra);
        }
    }
}
