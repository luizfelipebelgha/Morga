
// Evento Step do objeto

var outro = instance_place(x, y, Obj_entidade);

// Atualiza a posição horizontal
x += vel_x;

// Verifica colisão horizontal com a parede (obj_wall)
if (place_meeting(x, y, obj_wall)) {
    // Corrige a posição para evitar atravessar a parede
    while (place_meeting(x, y, obj_wall)) {
        x -= sign(vel_x); // Move na direção oposta à velocidade para sair da colisão
    }
	
    // Inverte a velocidade horizontal para "voltar para trás"
    vel_x *= -1;

    // Reduz a velocidade horizontal para simular perda de energia na colisão
    vel_x *= 0.8;
}

// Atualiza a posição vertical
y += vel_y;

// Aplica a gravidade
vel_y += gravidade;

// Verifica colisão com o chão (obj_chao)
if (place_meeting(x, y, obj_wall)) {
    // Corrige a posição do objeto para não atravessar o chão
    while (place_meeting(x, y, obj_wall)) {
        y -= 1;
    }
    
    // Inverte a velocidade vertical para quicar
    vel_y *= -coeficiente_de_restituicao;

    // Reduz a velocidade horizontal para simular perda de força no quique
    vel_x *= 0.8;

    // Se a velocidade vertical for muito pequena, para de quicar
    if (abs(vel_y) < 1) {
        vel_y = 0;
    }

    // Se a velocidade horizontal for muito pequena, para de se mover
    if (abs(vel_x) < 0.5) {
        vel_x = 0;
    }
}

// Verifica se a velocidade horizontal é zero para criar a explosão
if (outro || vel_x == 0) {

if (vel_x == 0 or (outro.object_index != obj_player && outro.life_atual >= 1)) {
	    instance_create_layer(x, y, layer, obj_explosao_granada);
	    instance_destroy();
	}
}