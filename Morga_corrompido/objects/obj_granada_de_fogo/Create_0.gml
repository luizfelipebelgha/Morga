event_inherited();

// Configurações iniciais da granada
vel_x = 30 * obj_player.image_xscale; // Velocidade horizontal inicial, mais lenta que o dash
vel_y = -5; // Velocidade vertical inicial
gravidade = 0.6; // Gravidade um pouco maior para fazer cair mais rápido
coeficiente_de_restituicao = 0.4; // Coeficiente baixo para quicar pouco
pode_explodir = false;