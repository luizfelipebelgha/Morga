/// @description Comportamento do cogumelo

var chao = place_meeting(x, y + 1, obj_wall);

if (!chao) {
    vspd += GRAVIDADE * massa;
}

// Pega a instância do jogador mais próxima
var player = instance_nearest(x, y, obj_player);

switch (estado) {
    case "parado": {
        if (sprite_index != sp_cogumelo_idle) {
            image_index = 0;
        }
        sprite_index = sp_cogumelo_idle;

        // Verifica se o jogador está dentro do alcance
        if (player != noone && point_distance(x, y, player.x, player.y) < alcance && pode_atacar) {
            estado = "ataque";
			pode_atacar = false;
			alarm [0] = 120;
            break;
        }

        if (position_meeting(mouse_x, mouse_y, self)) {
            if (mouse_check_button(mb_right)) {
                estado = "hit";
            }
        }
			
        break;
    }

    case "hit": {
        if (sprite_index != sp_cogumelo_dead) {
            image_index = 0;
        }
        sprite_index = sp_cogumelo_dead;

        if (image_index > image_number - 1) {
            if (life_atual > 0) {
                estado = "ataque";
            } else if (life_atual <= 0) {
                estado = "dead";
            }
            break;
        }
    }

    case "dead": {
        if (sprite_index != sp_cogumelo_dead) {
            image_index = 0;
        }

        sprite_index = sp_cogumelo_dead;
        if (image_index > image_number - 1) {
            image_speed = 0;
            image_alpha -= .01;

            if (image_alpha <= 0) {
                instance_destroy();
            }
        }

        break;
    }

    case "ataque": {
        // Cria o projétil ou orbe de ataque
        instance_create_layer(x, y, layer, obj_orbe_cogu);
        // Após atacar, volta para o estado parado
        estado = "parado";
        break;
    } 
}
