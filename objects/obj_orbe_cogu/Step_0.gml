// Aplicar gravidade
vel_y += gravidade;

// Atualizar posição do objeto
x += vel_x;
y += vel_y;

var pode_dano = true;

// Verificar colisão com o jogador
if (place_meeting(x, y, obj_player) && pode_dano && obj_player != "hit") {
    // Código para quando o projétil acertar o jogador
	pode_dano = false;
	obj_player.estado = "hit";
	instance_destroy();

	} else if place_meeting(x, y, obj_wall) 
		{
			instance_create_layer(x, y, layer, obj_fumaca_cogu);
		    instance_destroy();
		}

// Verificar se o projétil saiu da sala
if (y > room_height) {
    instance_destroy(); // Destruir o projétil se sair da tela pela parte de baixo
}
