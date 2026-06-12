// Aplicar gravidade
vel_y += gravidade;

// Atualizar posição do objeto
x += vel_x;
y += vel_y;

dano_jogador();

// Verifica se colidiu com uma parede
if (place_meeting(x, y, obj_wall)) {
    instance_create_layer(x, y, layer, obj_fumaca_cogu); // Cria fumaça
    instance_destroy(); // Destrói a instância
}

// Verificar se o projétil saiu da sala
if (y > room_height) {
    instance_destroy(); // Destruir o projétil se sair da tela pela parte de baixo
}
