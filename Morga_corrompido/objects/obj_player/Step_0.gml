/// @description Onde a Magia acontence

#region Controles

var right, left, jump, attack, dash, craft, armazenar, roda_dir, roda_esq, canalizar; //Variaveis de controle
var chao = place_meeting(x, y + 1, obj_wall); // Verifica se há colisão com o objeto de chão

right		=	keyboard_check(vk_right) or gamepad_axis_value(global.gamepad_id, gp_axislh) > AXIS_DEADZONE; // Direita
left		=	keyboard_check(vk_left) or gamepad_axis_value(global.gamepad_id, gp_axislh) < -AXIS_DEADZONE; // Esquerda
jump		=	keyboard_check_pressed(vk_space) or gamepad_button_check_pressed(global.gamepad_id, gp_face1); // Pular 
attack		=	keyboard_check_pressed(ord("Z")) or gamepad_button_check_pressed(global.gamepad_id, gp_face3); // Atacar
dash		=	keyboard_check_pressed(ord("X")) or gamepad_button_check_pressed(global.gamepad_id, gp_face2); // Dash
craft		=	keyboard_check(ord("A")) or gamepad_button_check_pressed(global.gamepad_id, gp_shoulderl); // craftar
armazenar	=	keyboard_check_pressed(ord("S"));// Armazenar magias
roda_esq	=	keyboard_check_pressed(ord("Q"));
roda_dir	=	keyboard_check_pressed(ord("E"));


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

#region Vida

// Verificar se a vida chega a zero
if (life_atual <= 0) {
    // Adicione lógica para quando a vida chegar a zero
}

// Verificar se o personagem pode levar dano e está no estado "hit"
if (pode_levar_dano && estado == "hit") {
    life_atual--;           // Reduz um ponto de vida
    pode_levar_dano = false; // Impede dano até que o tempo de invulnerabilidade termine
    timer_invulneravel = tempo_invulneravel; // Inicia o timer de invulnerabilidade
}

// Controle de invulnerabilidade fora do estado "hit"
if (timer_invulneravel > 0) {
    timer_invulneravel -= 1;  // Reduz o contador de invulnerabilidade a cada frame
    pode_levar_dano = false;  // Impede dano enquanto o timer está ativo
	image_alpha = 0.5
} else {
    pode_levar_dano = true;   // Permite dano quando o tempo de invulnerabilidade termina
	image_alpha = 1;
}

#endregion

#region Estados

switch (estado)
{
	
#region Hit

 case "hit":
        // Definir direção de movimento baseado no estado anterior
        direcao = image_xscale < 0 ? -1 : 1;

        // Aplicar impulso para trás com base na direção
        hspd = -30 * direcao; // Ajuste este valor conforme necessário para a força do impulso
        vspd = -5;            // Velocidade vertical inicial para criar um pequeno salto
        sprite_index = spr_dash;
        hspd_max = 0;
        double_jump = false;

        // Incrementar o timer de hit
        hit_timer += 1;

        // Verificar se o tempo do hit acabou
        if (hit_timer >= hit_duration) {
            estado = "parado";  // Retornar ao estado normal
            hit_timer = 0;      // Resetar o timer
            hspd = 0;           // Parar a movimentação horizontal
            vspd = 0;           // Parar a movimentação vertical
            hspd_max = 10;
            double_jump = false;
        } else {
            // Aplicar gravidade enquanto está no estado hit
            vspd += GRAVIDADE;

            // Mover e verificar colisão usando move_and_collide
            var colisao = move_and_collide(hspd, vspd, obj_wall, 200);

            // Verificar se houve colisão
            if (colisao != noone) {
                // Inverter a direção horizontal para simular o quique
                hspd = -hspd * 0.9;
                vspd = -vspd * 0.9;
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
        
        if (abs(hspd) < 0.8)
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

    var _custo = 70;
    var _custo_reservada = 40;

    // Definir as variáveis para os direcionais
    var right_key = vk_right;
    var left_key = vk_left;
    var up_key = vk_up;
    var down_key = vk_down;
    var confirmar = keyboard_check_pressed(vk_space);
  
  
    // Sequências para criar as magias
    var fire_ball_sequence = [right_key, right_key, down_key];
    var water_ball_sequence = [left_key, down_key, up_key];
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
    if (check_magic_sequence(fire_ball_sequence) && confirmar && mana >= _custo) {
        show_debug_message("Craft: Bola de Fogo!");
        current_sequence = []; // Reseta a sequência após criar a magia
        instance_create_layer(x + sprite_width / 3, y - sprite_height / 2, layer, obj_base_projetio);
        mana -= _custo;

    } else if (check_magic_sequence(fire_ball_sequence) && armazenar && mana >= _custo_reservada) {
        if (array_length(magias_armazenadas) >= quantidade_magias_reserva) { // Limite de 2 magias armazenadas
            array_shift(magias_armazenadas); // Remove a magia mais antiga
            show_debug_message("Removida a magia mais antiga.");
        }
        array_push(magias_armazenadas, "Bola de Fogo");
        show_debug_message("Magia armazenada: Bola de Fogo");
        current_sequence = [];
        mana -= _custo_reservada;
		navegacao_max++;

    #endregion

    #region Vortex/Gota saltitante

    } else if (check_magic_sequence(water_ball_sequence) && confirmar && mana >= _custo) {
        show_debug_message("Craft: Bola de Água!");
        current_sequence = [];
        instance_create_layer(x + sprite_width * 1.3, y - sprite_height / 2, layer, obj_agua_vortex);
        mana -= _custo;

    } else if (check_magic_sequence(water_ball_sequence) && armazenar && mana >= _custo_reservada) {
        if (array_length(magias_armazenadas) >= quantidade_magias_reserva) {
            array_shift(magias_armazenadas);
            show_debug_message("Removida a magia mais antiga.");
        }
        array_push(magias_armazenadas, "Bola de Água");
        show_debug_message("Magia armazenada: Bola de Água");
        current_sequence = [];
        mana -= _custo_reservada;
		navegacao_max++;
		
    #endregion

    #region Barreira/Barreira instantanea

    // Verificar a sequência de magias
    } else if (check_magic_sequence(barreira_sequence) && confirmar && mana >= _custo) {
        show_debug_message("Craft: Barreira");
        current_sequence = []; // Reseta a sequência após criar a magia
        instance_create_layer(x, y - 100, layer, obj_barreira);
        com_barreira = true;
        mana -= _custo;

        if (com_barreira) {
            pode_levar_dano = false;
            alarm[4] = 200;
        }

    } else if (check_magic_sequence(barreira_sequence) && armazenar && mana >= _custo_reservada) {
        if (array_length(magias_armazenadas) >= quantidade_magias_reserva) { 
            array_shift(magias_armazenadas); // Remove a magia mais antiga
            show_debug_message("Removida a magia mais antiga.");
        }
        array_push(magias_armazenadas, "Barreira instantanea");
        show_debug_message("Magia armazenada: Barreira Instantanea");
        current_sequence = [];
        mana -= _custo_reservada;
		navegacao_max++;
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

#region Mana

mana_feedback = approach(mana_feedback, mana, 1);
 
 if mana <= mana_max {
	mana += 0.3;
	} else {
	mana = 100;
 }

/*if mana < _custo {
	//Inserir sprite sem mana
}*/	

#endregion

#region Tambor de Magias

var num_magias = array_length(magias_armazenadas);

if (pode_magia && num_magias > 0 && estado != "craft" && armazenar) 
{
    // Itera sobre todas as magias armazenadas
    for (var i = 0; i < array_length(magias_armazenadas); i++) 
    {
        // Usa a magia no índice atual
        if (atual == i) 
        {
            var magia = magias_armazenadas[i];

            // Impede o uso da mesma magia até que o cooldown termine
            if (alarm[2] <= 0) 
            {
                pode_magia = false; // Impede o uso de magia até o cooldown
                alarm[2] = 20;      // Define um cooldown de 20 passos
                // Chama a função para criar a magia com base no índice atual
                create_magic(magia);
                
                // Remove a magia usada do array
                array_delete(magias_armazenadas, i, 1);
				navegacao_max--;
                 
                break; // Sai do loop após encontrar e usar a magia no índice atual
            }
        }
    }
}


#endregion

#region rotação do tambor

// Definindo o ângulo de cada passo e a velocidade de rotação
var step = 180;        // Ângulo entre as pontas da estrela
var rot_speed = 12;    // Velocidade de rotação em graus por frame
 // Variáveis de controle
var can_rotate_again = true; // Define se a rotação pode ser reiniciada

// Verifica se pode iniciar uma nova rotação à esquerda
if (roda_esq && pode_magia && can_rotate_again && !rotating && array_length(magias_armazenadas) > 1)
{
    atual--;
    target_rotation = rotacao - step;
    rotating = true;
    can_rotate_again = false; // Bloqueia nova rotação até a atual ser concluída

    if (atual < navegacao_min)
    {
        atual = navegacao_max;
    }
}
// Verifica se pode iniciar uma nova rotação à direita
else if (roda_dir && pode_magia && can_rotate_again && !rotating && array_length(magias_armazenadas) > 1)
{
    atual++;
    target_rotation = rotacao + step;
    rotating = true;
    can_rotate_again = false; // Bloqueia nova rotação até a atual ser concluída

    if (atual > navegacao_max)
    {
        atual = navegacao_min;
    }
}

// Executa a rotação suave em direção ao ângulo alvo
if (rotating)
{
    if (abs(target_rotation - rotacao) <= rot_speed)
    {
        rotacao = target_rotation;
        rotating = false;  // Conclui a rotação quando o alvo é alcançado

        // Normaliza o ângulo para mantê-lo entre -180 e 180 graus
        if (rotacao > 180)
        {
            rotacao -= 360;
        }
        else if (rotacao < -180)
        {
            rotacao += 360;
        }

        // Libera nova rotação apenas se o ângulo estiver em -180 ou 180
        if (rotacao == -180 || rotacao == 180)
        {
            can_rotate_again = true;
        }
    }
    else
    {
        rotacao += rot_speed * sign(target_rotation - rotacao);
    }
	
}



if navegacao_max > 1
{
	navegacao_max = 1;
}
     
if atual < navegacao_min {
	atual = 0;
}

#endregion

#endregion

#endregion