event_inherited();

dano = 3 // Dano no inimigo

// Inicializa a contagem de colisões com a parede
colisoes_parede = 0;


// Variáveis para movimento (inicializadas apenas uma vez)
if (!variable_instance_exists(id, "vel_y")) {
    vel_x = 13 * obj_player.image_xscale; // Definindo a direção inicial baseada no lado que o jogador está olhando
    vel_y = -7; // Velocidade vertical inicial (negativa para começar subindo)
    gravidade = 0.7; // Gravidade para puxar o objeto para baixo
    coeficiente_de_restituicao = 0.8; // Quanto o objeto "quica" ao bater no chão
}
