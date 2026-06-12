// Verifica colisão com o chão
var chao = place_meeting(x, y + 1, obj_wall);
var player = instance_nearest(x, y, obj_player);

if place_meeting(x, y, obj_player) && pode_atacar && estado != "morto" {
    obj_player.estado = "hit";
    pode_atacar = false;
    alarm[0] = 120;
}

if (!chao) {
    vspd += GRAVIDADE * massa;
}

// Gerencia os estados do Golem
 switch (estado) {
    case "parado": {
        hspd = 0;
        timer_estado++;
        
        // Configura sprite para estado "parado"
        if (sprite_index != spr_golem_idle) {
            sprite_index = spr_golem_idle;
            image_index = 0;
        }

        // Transição para outro estado
        if (irandom(timer_estado) > 200) {
            estado = "andando";
            timer_estado = 0;
        }

        // Verifica se o jogador está dentro do alcance
        if (player != noone && point_distance(x, y, player.x, player.y) < alcance && posso && pode_atacar) {
            estado = "atacando";
			alarm [0] = 120;
        }
        break;
    }

    case "atacando": {
   
   hspd = 0;
    image_xscale = (player.x < x) ? 1 : -1; // Golem vira para o jogador
    
    // Configura sprite para estado "atacando" se necessário
    if (sprite_index != spr_golem_atacando) {
        sprite_index = spr_golem_atacando;
        image_index = 0;
		image_speed = 0.2;
    }

    // Cria a instância de dano durante o ataque
    if (image_index >= 1 && dano == noone && posso) {
        dano = instance_create_layer(x - sprite_width / 3, y - sprite_height / 2, layer, obj_dano);
        dano.dano = ataque;
        dano.pai = id;
        posso = false; // Evita múltiplas instâncias de dano
    }

    // Verifica se a animação terminou
    if (image_index >= image_number - 1) {
        estado = "parado"; // Retorna ao estado "parado" após a animação
        posso = true;      // Permite futuros ataques
        pode_atacar = false; // Evita novo ataque imediato
        alarm[0] = 120;     // Tempo de recarga para próximo ataque

        // Destroi a instância de dano caso ainda exista
        if (dano != noone) {
            instance_destroy(dano, false);
            dano = noone;
        }
    }

    break;
}

    case "andando": {
        timer_estado++;
        posso = true;

        // Configura sprite para estado "andando"
        if (sprite_index != spr_golem_walk) {
            sprite_index = spr_golem_walk;
            image_index = 0;
            hspd = choose(1, -1); // Define uma direção inicial
        }

        // Movimenta o Golem
        x += hspd;

        // Condição para saída do estado "andando"
        if (irandom(timer_estado) > 300) {
            estado = choose("parado", "andando");
            timer_estado = 0;
        } 
        // Verifica colisão com paredes ou outros Golems
        else if (place_meeting(x + hspd, y, obj_wall) || place_meeting(x + hspd, y, obj_golem)) {
            hspd = -hspd; // Inverte a direção ao bater
            x += hspd;    // Ajusta a posição
        } 
        // Verifica se o jogador está dentro do alcance
        else if (player != noone && point_distance(x, y, player.x, player.y) < alcance && pode_atacar) {
            estado = "atacando";
            pode_atacar = false;
            alarm[0] = 120;
        }
        break;
    }

    case "hit": {
        // Configurar direção do impulso com base no dano
        var direcao = (obj_dano or obj_dano_projetio) < 0 ? -1 : 1;
        var impulso_h = 20 * direcao; // Controle do impulso horizontal
        var impulso_v = -5;           // Impulso vertical

        // Configura sprite para estado "hit"
        if (sprite_index != spr_golem_hit) {
            sprite_index = spr_golem_hit;
            image_index = 0;
            hspd = impulso_h;
            vspd = impulso_v;
        }

        // Incrementa o timer de hit
        hit_timer++;

        // Verifica se a vida acabou
        if (life_atual <= 0) {
            estado = "morto";
            hit_timer = 0;
            hspd = 0;
            vspd = 0;
            break;
        }

        // Verifica se o tempo do hit acabou
        if (hit_timer >= hit_duration) {
            estado = "parado";
            hit_timer = 0;
            hspd = 0;
            vspd = 0;
        } else {
            // Aplica gravidade e movimentação
            vspd += 0.5;

            if (!place_meeting(x + hspd, y, obj_wall)) {
                x += hspd;
            } else {
                hspd = 0;
            }

            if (!place_meeting(x, y + vspd, obj_wall)) {
                y += vspd;
            } else {
                vspd = 0;
            }
        }
        break;
    }

    case "morto": {
        // Configura sprite para estado "morto"
        if (sprite_index != spr_golem_morto) {
            sprite_index = spr_golem_morto;
            image_index = 0;
        }

        // Animação de desaparecer
        if (image_index > image_number - 1) {
            image_speed = 0;
            image_alpha -= 0.01;

            // Destrói a instância quando invisível
            if (image_alpha <= 0) {
                instance_destroy();
            }
        }
        break;
    }
}

// Verifica se a vida do Golem acabou
if (life_atual < 1) {
    estado = "morto";
}
