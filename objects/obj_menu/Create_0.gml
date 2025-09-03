actual_menu = "Main";

options_menu_main = ["Jogar", "Como Funciona?", "Sair"];
options_menu_mode = ["Singleplayer", "Versus","IA Versus IA", "voltar"];
text_menu_Horks = [
    "Use W/S para mover o jogador 1",
    "Use ↑/↓ para mover o jogador 2",
    "faça a bola passar pela raquete do adversario",
    "Primeiro a X pontos vence",
    "Pressione ESC para voltar"
];

global.game_mode = "";

index = 0;
time_oscillate = 0;

op_max_menu_main = array_length(options_menu_main);
op_max_menu_mode = array_length(options_menu_mode);
