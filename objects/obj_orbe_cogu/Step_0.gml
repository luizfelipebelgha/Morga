// Aplicar gravidade
vel_y += gravidade;

// Atualizar posição do objeto
x += vel_x;
y += vel_y;

var pode_dano = true;

var pode_dano = true;

// Verificar colisão com o jogador
if (place_meeting(x, y, obj_player) && pode_dano) {
    
    // Verifica se o jogador tem a barreira
    if (obj_player.com_barreira) {
        obj_player.com_barreira = false; // Remove a barreira
        instance_destroy(); // Destrói a instância
    }
    // Se a barreira não estiver ativa, permite dano ao jogador
    else if (!obj_player.com_barreira) {
        pode_dano = false; // Desativa a possibilidade de causar dano
        obj_player.estado = "hit"; // Define o estado do jogador como "hit"
        instance_destroy(); // Destrói a instância
    }
}

// Verifica se colidiu com uma parede
if (place_meeting(x, y, obj_wall)) {
    instance_create_layer(x, y, layer, obj_fumaca_cogu); // Cria fumaça
    instance_destroy(); // Destrói a instância
}


// Verificar se o projétil saiu da sala
if (y > room_height) {
    instance_destroy(); // Destruir o projétil se sair da tela pela parte de baixo
}
