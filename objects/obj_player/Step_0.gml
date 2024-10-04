/// @description Onde a Magia acontence

#region Controles

var right, left, jump, attack, dash, craft, armazenar; //Variaveis de controle
var chao = place_meeting(x, y + 1, obj_wall); // Verifica se há colisão com o objeto de chão

right = keyboard_check(vk_right) or gamepad_axis_value(global.gamepad_id, gp_axislh) > AXIS_DEADZONE; // Direita
left = keyboard_check(vk_left) or gamepad_axis_value(global.gamepad_id, gp_axislh) < -AXIS_DEADZONE; // Esquerda
jump = keyboard_check_pressed(vk_space) or gamepad_button_check_pressed(global.gamepad_id, gp_face1); // Pular 
attack = keyboard_check_pressed(ord("Z")) or gamepad_button_check_pressed(global.gamepad_id, gp_face3); // Atacar
dash = keyboard_check_pressed(ord("X")) or gamepad_button_check_pressed(global.gamepad_id, gp_face2); // Dash
craft = keyboard_check(ord("A")) or gamepad_button_check_pressed(global.gamepad_id, gp_shoulderl); // craftar
armazenar = keyboard_check_pressed(ord("S")) // Armazenar magias
 

// Reiniciar a sala ao pressionar "T"
if (keyboard_check(ord("T"))) {
    room_restart();
}

#endregion

#region Movimentacao

//Movimentacao horizontal
var move = right - left; 
hspd = move * hspd_max;

// Aplicando gravidade
if (!chao)
{
    if (vspd < vspd_max * 2)
    {
        vspd += GRAVIDADE * massa; // Aplica a força de gravidade
    }
}
// Movimento horizontal
hspd = move * hspd_max;

// Verifica se o alarme terminou e o jogador está no chão
if (alarm[1] <= 70 && chao) {
    pode_dash = true;
}

#endregion

#region Estados

switch (estado) {
	
#region Hit

case "hit":
 
	// Aplicar impulso para trás
	hspeed = -5 * image_xscale; // Ajuste este valor conforme necessário para a força do impulso
    vspeed = -3; // Velocidade vertical inicial para criar um pequeno salto
    sprite_index = spr_dash;
    hspd_max = 0;
	double_jump = false;

    // Verificar se o timer de hit ainda está ativo
    hit_timer += 1; // Incrementar o timer

    // Verificar se o tempo do hit acabou
    if (hit_timer >= hit_duration) {
        estado = "parado"; // Retornar ao estado normal
        hit_timer = 0; // Resetar o timer
        hspeed = 0; // Parar a movimentação horizontal
        vspeed = 0; // Parar a movimentação vertical
        hspd_max = 10;
		pode_levar_dano = true;
		double_jump = false;
		
		
    } else {
        // Aplicar gravidade enquanto está no estado hit
        vspeed += 0.5; // Ajuste a gravidade conforme necessário

        // Mover horizontalmente e verificar colisão
        var novo_x = x + hspeed; // Calcular nova posição x
        if (!place_meeting(novo_x, y, obj_wall)) {
            x = novo_x; // Mover se não houver colisão
        } else {
            // Ajustar a posição horizontal se houver colisão
            while (!place_meeting(x + sign(hspeed), y, obj_wall)) {
                x += sign(hspeed); // Ajustar até não colidir mais
            }
        }

        // Mover verticalmente e verificar colisão
        var novo_y = y + vspeed; // Calcular nova posição y
        if (!place_meeting(x, novo_y, obj_wall)) {
            y = novo_y; // Mover se não houver colisão
        } else {
            // Ajustar a posição vertical se houver colisão
            while (!place_meeting(x, y + sign(vspeed), obj_wall)) {
                y += sign(vspeed); // Ajustar até não colidir mais
            }
            vspeed = 0; // Parar a velocidade vertical se colidir
        }
    }
    break;

#endregion
	
#region Parado
	
    case "parado": //<--------------------------------------------------------------------------------------------------- Estado Parado
	
        sprite_index = sp_morga_idle;
		instance_destroy(obj_barra_de_craft);
        
        if (abs(hspd) > 0.1 && chao)
        {
            estado = "movendo";
        }
        else if (jump || vspd != 0)
        {
            estado = "pulando";
            image_index = 0;
            vspd = (-vspd_max * jump);
        }
        else if (attack)
        {
            estado = "ataque";
            hspd = 0;
            image_index = 0;
        }
		else if (dash && pode_dash)
		{
			estado = "dash";
			image_index = 0;
		} 
		else if (craft && pode_craftar)
		{
			estado = "craft";
			image_index = 0;
		}

		
        break;
		
		#endregion
		
#region Movendo
		
   case "movendo": //<--------------------------------------------------------------------------------------------------- Estado Movendo
   
        sprite_index = sp_running;
        
        if (abs(hspd) < 0.1)
        {
            estado = "parado";
            hspd = 0;
        }
		else if (jump || vspd != 0)
        {
            estado = "pulando";
            image_index = 0;
            vspd = (-vspd_max * jump);
        }
        else if (attack)
        {
            estado = "ataque";
            hspd = 0;
            image_index = 0;
        }
		
		else if (dash && pode_dash)
		{
			estado = "dash";
			image_index = 0;
		} 
		else if (craft && pode_craftar)
		{
			estado = "craft"
			hspd = 0;
			image_index = 0;
		}
		 
        break;
		
		#endregion
 		
#region Pulando
		
  case "pulando": //<--------------------------------------------------------------------------------------------------- Estado Pulando
  
    if (vspd > 0)
    {
        sprite_index = sp_fall; // Caindo    
    }
    else
    {
        sprite_index = sp_jump; // Subindo
        
        if (image_index >= image_number - 1)
        {
            image_index = image_number - 1;    
        }
    }
    
    // Verificar se o jogador está no chão
    if (chao)
    {
        estado = "parado";
        hspd = 0;
        double_jump = true; // Permite o double jump novamente
    }
    
    // Verificar se o jogador pode dar um dash
    else if (dash && pode_dash)
    {
        estado = "dash";
        image_index = 0;
    }
    
		   // Verificar se o jogador pode usar o double jump
		if (double_jump && !chao && jump) { // Adiciona uma condição para verificar o input do pulo
		  
		    estado = "pulando";
		    image_index = 0;
		    vspd = (-vspd_max * double_jump); // Aplica o segundo pulo
		    double_jump = false; // Desabilita o double jump
		}

break;

#endregion
		
#region Dash
		
	case "dash":
	
	    sprite_index = spr_dash;
	    pode_dash = false;
	    hspd = image_xscale * dash_spd;
		alarm [1] = 80;
		vspd = 0;
		hspd_max = 0;
	
	
	    if (image_index >= image_number - 1) {
	        estado = "pulando";
			hspd_max = 10;
		    }
		    else if (jump && double_jump) { // Verifica se o double_jump ainda está ativo
		        estado = "pulando";
		        image_index = 0;
		        vspd = (-vspd_max * double_jump);
				hspd_max = 10;
				
					if (!chao) 
					{
						double_jump = false;
						pode_dash = false;
					}
			
		    }
	    break;

#endregion

#region Ataque
		
    case "ataque": //<--------------------------------------------------------------------------------------------------- Estado Atacando 
      
	  hspd = 0;
      sprite_index = sp_melee;
	  
	  	if (image_index >= 2 && dano == noone && posso) //Dano <-------------------------------------------------------------
		{
			dano		= instance_create_layer(x + sprite_width/3, y - sprite_height/ 2, layer, obj_dano);
			dano.dano	= ataque;
			dano.pai	= id;
			posso		= false;
		}  
        if (image_index > image_number-1)
        {
            estado	= "parado";
			posso	= true;
			
			if (dano)
			{
				instance_destroy(dano, false);
				dano = noone;
			}
		
		}
			if (dash)
		{
			estado = "dash";
			image_index = 0;
			posso = true;
			
			if (dano)
			{
				instance_destroy(dano, false);
				dano = noone;
			}
		}	
		 
		else if (jump || vspd != 0)
        {
            estado = "pulando";
            image_index = 0;
            vspd = (-vspd_max * jump);
			posso = true;
			
			if (dano)
			{
				instance_destroy(dano, false);
				dano = noone;
			}
			
        }
        break;
		
		#endregion

#region Craft

case "craft":

    hspd = 0;

    // Definir as variáveis para os direcionais
    var right_key = vk_right;
    var left_key = vk_left;
    var up_key = vk_up;
    var down_key = vk_down;
    var confirmar = keyboard_check_pressed(vk_space);

    // Sequências para criar as magias
    var fire_ball_sequence = [right_key, right_key, down_key];
    var water_ball_sequence = [left_key, down_key, up_key];
    // var heal_sequence = [left_key, up_key, right_key];
	var barreira_sequence = [up_key, down_key, up_key];

    // Inicializa as variáveis se não existirem
    if (!variable_instance_exists(id, "current_sequence")) {
        current_sequence = [];
    }
    if (!variable_instance_exists(id, "sequence_timeout")) {
        sequence_timeout = 0;
    }
    if (!variable_instance_exists(id, "magias_armazenadas")) {
        magias_armazenadas = [];
    }

    sprite_index = spr_craft;
    instance_create_layer(x, y - sprite_height - 30, "Craft", obj_barra_de_craft);

    // Função para verificar as combinações de magia
    function check_magic_sequence(sequence) {
        if (array_length(current_sequence) == array_length(sequence)) {
            for (var i = 0; i < array_length(sequence); i++) {
                if (current_sequence[i] != sequence[i]) {
                    return false;
                }
            }
            return true;
        }
        return false;
    }

    // Função para resetar a sequência se passar do tempo limite
    function reset_sequence_if_timeout() {
        var timeout_limit = 60; // Número de frames (1 segundo)
        if (sequence_timeout >= timeout_limit) {
            current_sequence = [];
            show_debug_message("Sequência resetada por inatividade.");
            sequence_timeout = 0;
        }
    }

    // Verifica se as setas foram pressionadas e adiciona à sequência
    if (keyboard_check_pressed(right_key)) {
        array_push(current_sequence, right_key);
        show_debug_message("right");
    } else if (keyboard_check_pressed(left_key)) {
        array_push(current_sequence, left_key);
        show_debug_message("left");
    } else if (keyboard_check_pressed(up_key)) {
        array_push(current_sequence, up_key);
        show_debug_message("up");
    } else if (keyboard_check_pressed(down_key)) {
        array_push(current_sequence, down_key);
        show_debug_message("down");
    }


	#region Fireball/Granada
	
    // Verificar a sequência de magias
    if (check_magic_sequence(fire_ball_sequence) && confirmar) {
        show_debug_message("Craft: Bola de Fogo!");
        current_sequence = []; // Reseta a sequência após criar a magia
        instance_create_layer(x + sprite_width / 3, y - sprite_height / 2, layer, obj_base_projetio);
    
	} else if (check_magic_sequence(fire_ball_sequence) && armazenar) {
        if (array_length(magias_armazenadas) >= 2) { // Limite de 2 magias armazenadas
            array_shift(magias_armazenadas); // Remove a magia mais antiga
            show_debug_message("Removida a magia mais antiga.");
        }
        array_push(magias_armazenadas, "Bola de Fogo");
        show_debug_message("Magia armazenada: Bola de Fogo");
        current_sequence = [];
		#endregion

	#region Vortex/Gota saltitante
	
    } else if (check_magic_sequence(water_ball_sequence) && confirmar) {
        show_debug_message("Craft: Bola de Água!");
        current_sequence = [];
        instance_create_layer(x + sprite_width * 1.3, y - sprite_height / 2, layer, obj_agua_vortex);

    } else if (check_magic_sequence(water_ball_sequence) && armazenar) {
        if (array_length(magias_armazenadas) >= 2) {
            array_shift(magias_armazenadas);
            show_debug_message("Removida a magia mais antiga.");
        }
        array_push(magias_armazenadas, "Bola de Água");
        show_debug_message("Magia armazenada: Bola de Água");
        current_sequence = [];
		
		#endregion

	// #region Sobrecura/Cura perseg
	
    //} else if (check_magic_sequence(heal_sequence) && confirmar) {
    //    show_debug_message("Craft: Sobrecura!");
    //    current_sequence = [];
	//	cura_total = 4;  // Definindo o valor total da cura que queremos
    //    cura_perseg = 0.2;  // Definindo a quantidade de cura por tick
    //    alarm[3] = 5;  // Definindo um alarme para acionar a cura em intervalos
		
    //} else if (check_magic_sequence(heal_sequence) && armazenar) {
    //    if (array_length(magias_armazenadas) >= 2) {
    //        array_shift(magias_armazenadas);
    //        show_debug_message("Removida a magia mais antiga.");
    //}
    //    array_push(magias_armazenadas, "Cura instantânea");
    //    show_debug_message("Magia armazenada: Cura instantânea");
    //    current_sequence = [];
	
	//#endregion 
	
	#region Barreira/Barreira instantanea
	
    // Verificar a sequência de magias
	} else if (check_magic_sequence(barreira_sequence) && confirmar) {
        show_debug_message("Craft: Barreira");
        current_sequence = []; // Reseta a sequência após criar a magia
        instance_create_layer(x, y-100, layer, obj_barreira);
		com_barreira = true;
			
			if (com_barreira) {
				pode_levar_dano = false;
				alarm [4] = 200;
			}
    
	} else if (check_magic_sequence(barreira_sequence) && armazenar) {
        if (array_length(magias_armazenadas) >= 2) { // Limite de 2 magias armazenadas
           array_shift(magias_armazenadas); // Remove a magia mais antiga
           show_debug_message("Removida a magia mais antiga.");
       }
       array_push(magias_armazenadas, "Barreira instantanea");
      show_debug_message("Magia armazenada: Barreira Instantanea");
      current_sequence = [];
	}
		
		#endregion

    // Limitar o tamanho da sequência
    if (array_length(current_sequence) > array_length(fire_ball_sequence)) {
        current_sequence = [];
        show_debug_message("Sequência resetada.");
        estado = "parado";
        pode_craftar = false;
        alarm[0] = 120;
    }

    // Incrementar o contador do timeout
    if (keyboard_check_pressed(right_key) || keyboard_check_pressed(left_key) ||
        keyboard_check_pressed(up_key) || keyboard_check_pressed(down_key)) {
        sequence_timeout = 0;
    } else {
        sequence_timeout++;
    }

    // Chamar a função que reseta a sequência se o tempo estourar
    reset_sequence_if_timeout();

    // Sair do estado de Craft ao pressionar "A" ou o botão do gamepad
    if (keyboard_check_released(ord("A")) || gamepad_button_check_released(global.gamepad_id, gp_shoulderl)) {
        estado = "parado";
        current_sequence = [];
    }

    break;

#endregion
 
}

#region Mecanicas 

#region Tambor de Magias

if (pode_magia && array_length(magias_armazenadas) > 0 && estado != "craft" && armazenar) {
    var magia = array_pop(magias_armazenadas); // Remove a última magia armazenada
    show_debug_message("Usando magia armazenada: " + magia);

    pode_magia = false; // Impede o uso de magia até o cooldown
    alarm[2] = 10; // Define um cooldown de 10 passos

    if (magia == "Bola de Fogo") {
        instance_create_layer(x + sprite_width / 3, y - sprite_height / 1.5, layer, obj_granada_de_fogo);
    } else if (magia == "Bola de Água") {
        instance_create_layer(x + sprite_width / 3, y - sprite_height / 1.5, layer, obj_bolha_saltitante);
    } else if (magia == "Barreira instantanea") {
        instance_create_layer(x, y - 100, layer, obj_barreira);
		com_barreira = true;
		if (com_barreira) {
			alarm [4] = 10;
		}
    //}	else if (magia == "Cura instantânea") {
    //    hspd_max = 25;
	//}
	}
}



#endregion

#region Vida


if (life_atual <= 0) {
    // Adicione lógica para quando a vida chegar a zero
}

	if (pode_levar_dano && estado = "hit") {
		life_atual--
		pode_levar_dano = false;
	}

#endregion

#region Mana



#endregion

#endregion

#endregion
