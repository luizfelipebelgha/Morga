#region Controles

var right, left, jump, attack, dash, craft, armazenar; //Variaveis de controle
var chao = place_meeting(x, y + 1, obj_wall); // Verifica se há colisão com o objeto de chão

right = keyboard_check(vk_right) or gamepad_axis_value(global.gamepad_id, gp_axislh) > AXIS_DEADZONE; // Direita
left = keyboard_check(vk_left) or gamepad_axis_value(global.gamepad_id, gp_axislh) < -AXIS_DEADZONE; // Esquerda
jump = keyboard_check_pressed(vk_space) or gamepad_button_check_pressed(global.gamepad_id, gp_face1); // Pular 
attack = keyboard_check_pressed(ord("A")) or gamepad_button_check_pressed(global.gamepad_id, gp_face3); // Atacar
dash = keyboard_check_pressed(ord("S")) or gamepad_button_check_pressed(global.gamepad_id, gp_face2); // Dash
craft = keyboard_check(ord("Z")) or gamepad_button_check_pressed(global.gamepad_id, gp_shoulderl); // craftar
armazenar = keyboard_check_pressed(ord("C")) // Armazenar magias
 

// Reiniciar a sala ao pressionar "T"
if (keyboard_check(ord("T"))) {
    room_restart();
}

#endregion

#region Movimentacao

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

#endregion

#region Estados

switch (estado) {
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
	
	    sprite_index = sp_dash;
	    pode_dash = false;
	    hspd = image_xscale * dash_spd;
	    alarm[1] = 30;

	    if (image_index >= image_number - 1) {
	        estado = "pulando";
		    }
		    else if (jump && double_jump) { // Verifica se o double_jump ainda está ativo
		        estado = "pulando";
		        image_index = 0;
		        vspd = (-vspd_max * double_jump);
					if !chao 
					{
						double_jump = false;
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
			dano		= instance_create_layer(x + sprite_width/3, y - sprite_height/60, layer, obj_dano);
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

    // Definir as variáveis para os direcionais
    var right_key = vk_right;
    var left_key = vk_left;
    var up_key = vk_up;
    var down_key = vk_down;
    var confirmar = keyboard_check_pressed(ord("X"));
	
	
    // Sequências para criar as magias
    var fire_ball_sequence = [right_key, left_key, up_key, down_key];
    var water_ball_sequence = [up_key, down_key, left_key, right_key];

    // Inicializa current_sequence e magias_armazenadas se não existir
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
    instance_create_layer(x, y - 150, "Craft", obj_barra_de_craft);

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

    if (estado == "craft") {
        // Verifica se as setas foram pressionadas e adiciona à sequência
        if (keyboard_check_pressed(right_key)) {
            array_push(current_sequence, right_key);
            show_debug_message("right");
        } 
        else if (keyboard_check_pressed(left_key)) {
            array_push(current_sequence, left_key);
            show_debug_message("left");
        }
        else if (keyboard_check_pressed(up_key)) {
            array_push(current_sequence, up_key);
            show_debug_message("up");
        }
        else if (keyboard_check_pressed(down_key)) {
            array_push(current_sequence, down_key);
            show_debug_message("down");
        }

        // Verificar a sequência de magias
        if (check_magic_sequence(fire_ball_sequence) && confirmar) {
            show_debug_message("Craft: Bola de Fogo!");
            current_sequence = []; // Reseta a sequência após criar a magia
            instance_create_layer(x + sprite_width/3, y - sprite_height/60, layer, obj_base_projetio);
        } 
        else if (check_magic_sequence(fire_ball_sequence) && armazenar) { // Armazenar magia
            if (array_length(magias_armazenadas) >= 2) { //Aplicando o limite de 2 magias armazenadas
                array_shift(magias_armazenadas); // Remove a magia mais antiga
                show_debug_message("Removida a magia mais antiga.");
            }
            array_push(magias_armazenadas, "Bola de Fogo"); // indicando a magia armazenada
            show_debug_message("Magia armazenada: Bola de Fogo");
            current_sequence = []; // resetando a sequencia antiga
        }
        else if (check_magic_sequence(water_ball_sequence) && confirmar) {
            show_debug_message("Craft: Bola de Água!");
            current_sequence = []; // Reseta a sequência após criar a magia
        } 
        else if (check_magic_sequence(water_ball_sequence) && armazenar) {
            // Armazenar magia, respeitando o limite de 2
            if (array_length(magias_armazenadas) >= 2) {
                array_shift(magias_armazenadas); // Remove a magia mais antiga
                show_debug_message("Removida a magia mais antiga.");
            }
            array_push(magias_armazenadas, "Bola de Água");
            show_debug_message("Magia armazenada: Bola de Água");
            current_sequence = [];
        }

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
            sequence_timeout = 0; // Reseta o timeout
        } else {
            sequence_timeout++; // Incrementa o timeout
        }

        // Chamar a função que reseta a sequência se o tempo estourar
        reset_sequence_if_timeout();
    }

    // Sair do estado de Craft ao pressionar "Z"
    if (keyboard_check_released(ord("Z")) or gamepad_button_check_released(global.gamepad_id, gp_shoulderl)) {
        estado = "parado";
        current_sequence = [];
    }

    break;
	
#endregion

}

#region // Usar magias armazenadas
		if (pode_magia && array_length(magias_armazenadas) > 0 && estado != "craft" && armazenar) {
	    var magia = array_pop(magias_armazenadas);
	    show_debug_message("Usando magia armazenada: " + magia);
    
	    pode_magia = false;
	    alarm[2] = 30; // Define um cooldown

	    // Comparação corrigida para usar "=="
	    if (magia == "Bola de Fogo") {
		   instance_create_layer(x + sprite_width/3, y - sprite_height/60, layer, obj_base_projetio);
	    } else if (magia == "Bola de Água") {
	        instance_create_layer(x, y, "Instances", obj_bolaagua); // Certifique-se de ter o objeto "obj_bolaagua"
	    }
	}

#endregion

	#endregion