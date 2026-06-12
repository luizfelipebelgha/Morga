/// @description Onde a Magia acontece

#region Controles

var chao = place_meeting(x, y + 1, obj_wall); // Verifica se há colisão com o objeto de chão

// Variáveis de controle (Adicionado suporte ao D-pad na movimentação)
var right     = keyboard_check(vk_right) or gamepad_button_check(global.gamepad_id, gp_padr) or gamepad_axis_value(global.gamepad_id, gp_axislh) > AXIS_DEADZONE; 
var left      = keyboard_check(vk_left)  or gamepad_button_check(global.gamepad_id, gp_padl) or gamepad_axis_value(global.gamepad_id, gp_axislh) < -AXIS_DEADZONE; 
var jump      = keyboard_check_pressed(vk_space) or gamepad_button_check_pressed(global.gamepad_id, gp_face1); 
var attack    = keyboard_check_pressed(ord("Z")) or gamepad_button_check_pressed(global.gamepad_id, gp_face3); 
var dash      = keyboard_check_pressed(ord("X")) or gamepad_button_check_pressed(global.gamepad_id, gp_face2); 
var craft     = keyboard_check(ord("A"))         or gamepad_button_check_pressed(global.gamepad_id, gp_shoulderl); 
var armazenar = keyboard_check_pressed(ord("S")) or gamepad_button_check_pressed(global.gamepad_id, gp_shoulderr);
var roda_esq  = keyboard_check_pressed(ord("Q")) or gamepad_button_check_pressed(global.gamepad_id, gp_shoulderlb);
var roda_dir  = keyboard_check_pressed(ord("E")) or gamepad_button_check_pressed(global.gamepad_id, gp_shoulderrb);

// Reiniciar a sala ao pressionar "T" ou Select no controle
if (keyboard_check(ord("T")) or gamepad_button_check_pressed(global.gamepad_id, gp_select)) {
    room_restart();
}

#endregion

#region Movimentacao

// Movimentacao horizontal
var move = right - left; 
hspd = move * hspd_max;

// Aplicando gravidade
if (!chao) {
    if (vspd < vspd_max * 2) {
        vspd += GRAVIDADE * massa; // Aplica a força de gravidade
    }
}

// Verifica se o alarme terminou e o jogador está no chão
if (alarm[1] <= 70 && chao) {
    pode_dash = true;
}

#endregion

#region Vida

// Verificar se a vida chega a zero
if (life_atual <= 0) {
    // Adicione lógica para quando a vida chegar a zero (ex: room_restart(), estado = "morto")
}

// Verificar se o personagem pode levar dano e está no estado "hit"
if (pode_levar_dano && estado == "hit") {
    life_atual--;           // Reduz um ponto de vida
    pode_levar_dano = false; // Impede dano até que o tempo de invulnerabilidade termine
    timer_invulneravel = tempo_invulneravel; // Inicia o timer de invulnerabilidade
}

// Controle de invulnerabilidade
if (timer_invulneravel > 0) {
    timer_invulneravel -= 1;  // Reduz o contador
    pode_levar_dano = false;  // Impede dano
    image_alpha = 0.5;        // Feedback visual
} else {
    pode_levar_dano = true;   
    image_alpha = 1;
}

#endregion

#region Estados

switch (estado)
{
    #region Hit
    case "hit":
        // Definir direção de movimento baseado na escala da imagem
        direcao = image_xscale < 0 ? -1 : 1;

        // Aplicar impulso para trás
        hspd = -30 * direcao; 
        vspd = -5;            
        sprite_index = spr_dash;
        hspd_max = 0;
        double_jump = false;

        hit_timer += 1;

        if (hit_timer >= hit_duration) {
            estado = "parado";  
            hit_timer = 0;      
            hspd = 0;           
            vspd = 0;           
            hspd_max = 10;
            double_jump = false;
        } else {
            vspd += GRAVIDADE;
            var colisao = move_and_collide(hspd, vspd, obj_wall, 200);

            if (colisao != noone) {
                // Inverter a direção para simular o quique
                hspd = -hspd * 0.9;
                vspd = -vspd * 0.9;
            }
        }
        break;
    #endregion
    
    #region Parado
    case "parado": 
        sprite_index = sp_morga_idle;
        if (instance_exists(obj_barra_de_craft)) {
            instance_destroy(obj_barra_de_craft); // Destroi se existir
        }
        
        if (abs(hspd) > 0.1 && chao) {
            estado = "movendo";
        }
        else if (jump || vspd != 0) {
            estado = "pulando";
            image_index = 0;
            vspd = (-vspd_max * jump);
        }
        else if (attack) {
            estado = "ataque";
            hspd = 0;
            image_index = 0;
        }
        else if (dash && pode_dash) {
            estado = "dash";
            image_index = 0;
        } 
        else if (craft && pode_craftar) {
            estado = "craft";
            image_index = 0;
        }
        break;
    #endregion
        
    #region Movendo
    case "movendo": 
        sprite_index = sp_running;
        
        if (abs(hspd) < 0.8) {
            estado = "parado";
            hspd = 0;
        }
        else if (jump || vspd != 0) {
            estado = "pulando";
            image_index = 0;
            vspd = (-vspd_max * jump);
        }
        else if (attack) {
            estado = "ataque";
            hspd = 0;
            image_index = 0;
        }
        else if (dash && pode_dash) {
            estado = "dash";
            image_index = 0;
        } 
        else if (craft && pode_craftar) {
            estado = "craft";
            hspd = 0;
            image_index = 0;
        }
        break;
    #endregion
        
    #region Pulando
    case "pulando": 
        if (vspd > 0) {
            sprite_index = sp_fall; 
        } else {
            sprite_index = sp_jump; 
            if (image_index >= image_number - 1) {
                image_index = image_number - 1;    
            }
        }
        
        if (chao) {
            estado = "parado";
            hspd = 0;
            double_jump = true; 
        }
        else if (dash && pode_dash) {
            estado = "dash";
            image_index = 0;
        }
        
        // Double jump
        if (double_jump && !chao && jump) { 
            estado = "pulando";
            image_index = 0;
            vspd = (-vspd_max * 1); // Garante o pulo
            double_jump = false; 
        }
        break;
    #endregion
        
    #region Dash
    case "dash":
        sprite_index = spr_dash;
        pode_dash = false;
        hspd = image_xscale * dash_spd;
        alarm[1] = 80;
        vspd = 0;
        hspd_max = 0;
    
        if (image_index >= image_number - 1) {
            estado = "pulando";
            hspd_max = 10;
        }
        else if (jump && double_jump) { 
            estado = "pulando";
            image_index = 0;
            vspd = (-vspd_max * 1);
            hspd_max = 10;
                
            if (!chao) {
                double_jump = false;
                pode_dash = false;
            }
        }
        break;
    #endregion

    #region Ataque
    case "ataque": 
        hspd = 0;
        sprite_index = sp_melee;
          
        if (image_index >= 2 && dano == noone && posso) {
            dano = instance_create_layer(x + sprite_width/3, y - sprite_height/ 2, layer, obj_dano);
            dano.dano = ataque;
            dano.pai = id;
            posso = false;
        }  
        
        if (image_index > image_number-1) {
            estado = "parado";
            posso = true;
            if (dano) {
                instance_destroy(dano, false);
                dano = noone;
            }
        }
        
        if (dash) {
            estado = "dash";
            image_index = 0;
            posso = true;
            if (dano) {
                instance_destroy(dano, false);
                dano = noone;
            }
        }    
        else if (jump || vspd != 0) {
            estado = "pulando";
            image_index = 0;
            vspd = (-vspd_max * jump);
            posso = true;
            if (dano) {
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

        // Variaveis e sequências re-alinhadas com as originais do seu código (vk_*)
        var right_key = vk_right;
        var left_key  = vk_left;
        var up_key    = vk_up;
        var down_key  = vk_down;
        var confirmar = keyboard_check_pressed(vk_space) || gamepad_button_check_pressed(global.gamepad_id, gp_face1);
  
        var fire_ball_sequence  = [right_key, right_key, down_key];
        var water_ball_sequence = [left_key, down_key, up_key];
        var barreira_sequence   = [up_key, down_key, up_key];

        // Inicializa arrays se necessário
        if (!variable_instance_exists(id, "current_sequence")) current_sequence = [];
        if (!variable_instance_exists(id, "sequence_timeout")) sequence_timeout = 0;
        if (!variable_instance_exists(id, "magias_armazenadas")) magias_armazenadas = [];

        // Lógica à prova de falhas para o Analógico Baseada em Direção de Ângulo
        if (!variable_instance_exists(id, "last_analog_dir")) last_analog_dir = 0;
        var dir_none = 0, dir_r = 1, dir_l = 2, dir_u = 3, dir_d = 4;
        var analog_dir = dir_none;
        
        var ax = gamepad_axis_value(global.gamepad_id, gp_axislh);
        var ay = gamepad_axis_value(global.gamepad_id, gp_axislv);
        
        // Verifica se o analógico está fora da zona morta
        if (point_distance(0, 0, ax, ay) > 0.5) {
            var angle = point_direction(0, 0, ax, ay);
            if (angle >= 315 || angle < 45) analog_dir = dir_r;
            else if (angle >= 45 && angle < 135) analog_dir = dir_u;
            else if (angle >= 135 && angle < 225) analog_dir = dir_l;
            else if (angle >= 225 && angle < 315) analog_dir = dir_d;
        }

        // Isso garante que girar o analógico só registra uma tecla por direção cruzada
        var analog_press_r = (analog_dir == dir_r && last_analog_dir != dir_r);
        var analog_press_l = (analog_dir == dir_l && last_analog_dir != dir_l);
        var analog_press_u = (analog_dir == dir_u && last_analog_dir != dir_u);
        var analog_press_d = (analog_dir == dir_d && last_analog_dir != dir_d);

        last_analog_dir = analog_dir;

        // Combina as entradas de teclado, D-pad e a nova checagem de analógico
        var press_right = keyboard_check_pressed(right_key) || gamepad_button_check_pressed(global.gamepad_id, gp_padr) || analog_press_r;
        var press_left  = keyboard_check_pressed(left_key)  || gamepad_button_check_pressed(global.gamepad_id, gp_padl) || analog_press_l;
        var press_up    = keyboard_check_pressed(up_key)    || gamepad_button_check_pressed(global.gamepad_id, gp_padu) || analog_press_u;
        var press_down  = keyboard_check_pressed(down_key)  || gamepad_button_check_pressed(global.gamepad_id, gp_padd) || analog_press_d;

        sprite_index = spr_craft;
        if (!instance_exists(obj_barra_de_craft)) {
            instance_create_layer(x, y - sprite_height - 30, "Craft", obj_barra_de_craft);
        }

        var _check_magic_sequence = function(sequence) {
            if (array_length(current_sequence) == array_length(sequence)) {
                for (var i = 0; i < array_length(sequence); i++) {
                    if (current_sequence[i] != sequence[i]) return false;
                }
                return true;
            }
            return false;
        };

        var _reset_sequence_if_timeout = function() {
            var timeout_limit = 60; // 1 segundo a 60fps
            if (sequence_timeout >= timeout_limit) {
                current_sequence = [];
                sequence_timeout = 0;
            }
        };

        // Entradas adicionando à sequência exatamente como no seu projeto
        if (press_right)      { array_push(current_sequence, right_key); sequence_timeout = 0; }
        else if (press_left)  { array_push(current_sequence, left_key);  sequence_timeout = 0; }
        else if (press_up)    { array_push(current_sequence, up_key);    sequence_timeout = 0; }
        else if (press_down)  { array_push(current_sequence, down_key);  sequence_timeout = 0; }
        else                  { sequence_timeout++; }

        _reset_sequence_if_timeout();

        #region Magias e Combinações
        if (_check_magic_sequence(fire_ball_sequence) && confirmar && mana >= _custo) {
            current_sequence = [];
            instance_create_layer(x + sprite_width / 3, y - sprite_height / 2, layer, obj_base_projetio);
            mana -= _custo;
        } 
        else if (_check_magic_sequence(fire_ball_sequence) && armazenar && mana >= _custo_reservada) {
            if (array_length(magias_armazenadas) >= quantidade_magias_reserva) array_shift(magias_armazenadas);
            array_push(magias_armazenadas, "Bola de Fogo");
            current_sequence = [];
            mana -= _custo_reservada;
            navegacao_max++;
        }
        else if (_check_magic_sequence(water_ball_sequence) && confirmar && mana >= _custo) {
            current_sequence = [];
            instance_create_layer(x + sprite_width * 1.3, y - sprite_height / 2, layer, obj_agua_vortex);
            mana -= _custo;
        } 
        else if (_check_magic_sequence(water_ball_sequence) && armazenar && mana >= _custo_reservada) {
            if (array_length(magias_armazenadas) >= quantidade_magias_reserva) array_shift(magias_armazenadas);
            array_push(magias_armazenadas, "Bola de Água");
            current_sequence = [];
            mana -= _custo_reservada;
            navegacao_max++;
        }
        else if (_check_magic_sequence(barreira_sequence) && confirmar && mana >= _custo) {
            current_sequence = []; 
            instance_create_layer(x, y - 100, layer, obj_barreira);
            com_barreira = true;
            mana -= _custo;
            pode_levar_dano = false;
            alarm[4] = 200;
        } 
        else if (_check_magic_sequence(barreira_sequence) && armazenar && mana >= _custo_reservada) {
            if (array_length(magias_armazenadas) >= quantidade_magias_reserva) array_shift(magias_armazenadas);
            array_push(magias_armazenadas, "Barreira instantanea");
            current_sequence = [];
            mana -= _custo_reservada;
            navegacao_max++;
        }
        #endregion

        // Limite de sequência (reseta se errar o botão ou exceder) restaurado ao formato original
        if (array_length(current_sequence) > array_length(fire_ball_sequence)) {
            current_sequence = [];
            estado = "parado";
            pode_craftar = false;
            alarm[0] = 120;
        }

        // Sair do estado de Craft ao soltar o botão
        if (keyboard_check_released(ord("A")) || gamepad_button_check_released(global.gamepad_id, gp_shoulderl)) {
            estado = "parado";
            current_sequence = [];
        }

        break;
    #endregion
}

#endregion

#region Mecanicas 

#region Mana

mana_feedback = approach(mana_feedback, mana, 1);
 
if (mana <= mana_max) {
    mana += 0.1;
} else {
    mana = 100; // Aqui você pode querer trocar para = mana_max, dependendo de como você declara o limite.
}

#endregion

#region Tambor de Magias

var num_magias = array_length(magias_armazenadas);

if (pode_magia && num_magias > 0 && estado != "craft" && armazenar) 
{
    for (var i = 0; i < num_magias; i++) 
    {
        if (atual == i) 
        {
            var magia = magias_armazenadas[i];

            if (alarm[2] <= 0) 
            {
                pode_magia = false; 
                alarm[2] = 20;      
                create_magic(magia);
                
                array_delete(magias_armazenadas, i, 1);
                navegacao_max--;
                break; 
            }
        }
    }
}

#endregion

#region Rotacao do Tambor

var step = 180;        
var rot_speed = 12;    
var can_rotate_again = true; 

if (roda_esq && pode_magia && can_rotate_again && !rotating && num_magias > 1) {
    atual--;
    target_rotation = rotacao - step;
    rotating = true;
    can_rotate_again = false; 

    if (atual < navegacao_min) atual = navegacao_max;
}
else if (roda_dir && pode_magia && can_rotate_again && !rotating && num_magias > 1) {
    atual++;
    target_rotation = rotacao + step;
    rotating = true;
    can_rotate_again = false; 

    if (atual > navegacao_max) atual = navegacao_min;
}

if (rotating) {
    if (abs(target_rotation - rotacao) <= rot_speed) {
        rotacao = target_rotation;
        rotating = false;  

        if (rotacao > 180) rotacao -= 360;
        else if (rotacao < -180) rotacao += 360;

        if (rotacao == -180 || rotacao == 180) {
            can_rotate_again = true;
        }
    } else {
        rotacao += rot_speed * sign(target_rotation - rotacao);
    }
}

// Limites da navegação do tambor
if (navegacao_max > 1) {
    navegacao_max = 1;
}
     
if (atual < navegacao_min) {
    atual = 0;
}

#endregion

#endregion