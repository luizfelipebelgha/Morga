function saiu_da_tela()
{
    // Obtém a posição e dimensões da câmera
    var cam_x = camera_get_view_x(view_camera[0]);
    var cam_y = camera_get_view_y(view_camera[0]);
    var cam_width = camera_get_view_width(view_camera[0]);
    var cam_height = camera_get_view_height(view_camera[0]);
    
    // Verifica se o objeto saiu dos limites da câmera
    if (x < cam_x - 300 || x > cam_x + cam_width + 300 || 
        y < cam_y - 300 || y > cam_y + cam_height + 300) 
    {
        instance_destroy();
    }
}

function dano_jogador() 
{
	
var pode_dano = true;
// Verificar colisão com o jogador
if (place_meeting(x, y, obj_player) && pode_dano)
{
    
    // Verifica se o jogador tem a barreira
    if (obj_player.com_barreira) {
        obj_player.com_barreira = false; // Remove a barreira
        instance_destroy(); // Destrói a instância
    }
    // Se a barreira não estiver ativa, permite dano ao jogador
    else if (!obj_player.com_barreira && obj_player.estado != "hit" && obj_player.timer_invulneravel = 0) {
        pode_dano = false; // Desativa a possibilidade de causar dano
        obj_player.estado = "hit"; // Define o estado do jogador como "hit"
        instance_destroy(); // Destrói a instância
    }
}

}

function create_magic(magia)
{
    if (magia == "Bola de Fogo") {
        instance_create_layer(x + sprite_width / 3, y - sprite_height / 1.5, layer, obj_granada_de_fogo);
    } 
	
	else if (magia == "Bola de Água") 
	{
        instance_create_layer(x + sprite_width / 3, y - sprite_height / 1.5, layer, obj_faca_gelo)
    } 
	else if (magia == "Barreira instantanea")
	{
        instance_create_layer(x, y - 100, layer, obj_barreira);
		com_barreira = true;
		if (com_barreira) {
			alarm [4] = 10;
		}
	}
		if array_length(magias_armazenadas) = 1
		{
	    target_rotation = rotacao_inicial;
	    rotating = true;  // Ativa a rotação do tambor
		atual--;
		}
		else
		{
		// Define rotação para próxima ponta a 90 graus
		    target_rotation = rotacao - 180;
		    rotating = true;  // Ativa a rotação do tambor
			atual--;
		}
}

function desenha_vida_hud()
{
    var _gui_height = display_get_gui_height();
    var _espaco = 220;

    for (var i = 0; i < life_max; i++)
    {
        // Define a cor e opacidade para pontos de vida ativos e perdidos
        var color = i < life_atual ? c_white : c_black;
        var opacity = i < life_atual ? 1 : 0.3;
        
        draw_sprite_ext(spr_pontos_de_vida, 0, _espaco, _gui_height / 15, .8, .8, 0, color, opacity);
        _espaco += 80;
    }
}

function cria_mana_hud() 
{
	mana = 100;
	mana_max = 100;
	
	view_w = 200
	view_h = display_get_gui_height();
	
	mana_bar_w = 350;
	mana_bar_h = 15;
	
	mana_feedback = mana_max;
	
	color_1 = make_color_rgb(77, 77, 255);
	color_2 = make_color_rgb(19, 19, 19);
	color_3 = c_white;
	
}

function desenha_mana_bar()
{
	var amount = (mana / mana_max) * mana_bar_w;
	var amount_fixed = (mana_max / mana_max) * mana_bar_w;
	var amount_feedback = (mana_feedback / mana_max) * mana_bar_w;
	var x1 = (view_w);
	var y1 = view_h / 9;
	var x2 = x1 + amount
	var x2_fixed = x1 + amount_fixed
	var x2_feedback = x1 + amount_feedback;
	var y2 = y1 + mana_bar_h
	
	//Background
	draw_set_color(color_2)
	draw_rectangle(x1, y1, x2_fixed, y2, false);
	
	//Feedback
	draw_set_color(color_3)
	draw_rectangle(x1, y1, x2_feedback, y2, false);
	
	//ManaBAR
	draw_set_color(color_1)
	draw_rectangle(x1, y1, x2, y2, false);
	
	//Outline
	draw_set_color(color_2)
	draw_rectangle(x1, y1, x2_fixed, y2, true);
	
	draw_set_color (c_white);
}

function cria_tambor_de_skill()
{
	rotacao_inicial = 90;
	rotacao = rotacao_inicial;
	rotacao_skill = 0;
	rotating = false;
	target_rotation = direction ; 
	quantidade_magias_reserva = 2;
	atual = navegacao_min;
}

function desenha_tambor_de_skill() 
{
    // Calcula as coordenadas centrais do tambor
    var _gui_height = display_get_gui_height();
    var _gui_width = display_get_gui_width();
    var tambor_x = _gui_width / 19;
    var tambor_y = _gui_height / 12;
    var magic_offset = 55;  // Distância do centro para as magias
    
    // Desenha o tambor
    draw_sprite_ext(spr_tambor_de_skill_2, 0, tambor_x, tambor_y, 0.8, 0.8, rotacao, c_white, 1);

    // Desenha as magias nas pontas do tambor
    var num_magias = min(array_length(magias_armazenadas), 2);
    
    // Loop para desenhar as magias na posição correta
    for (var i = 0; i < num_magias; i++) 
    { 
        // Redefine a cor para c_black antes de cada verificação
        var _cor = c_black;

        // Define o ângulo com base na rotação do tambor e na posição da magia
        var angle = rotacao + 180 * i; // Começa no topo e distribui 90 graus entre cada magia

        // Calcula a posição de cada magia
        var magic_x = tambor_x + lengthdir_x(magic_offset, angle);
        var magic_y = tambor_y + lengthdir_y(magic_offset, angle);
        
        // Verifica se a magia atual é a selecionada
	        if (i == atual) 
        {
            _cor = c_white;  // Define a cor para c_white se for a magia atual
        }
        
        // Acessa a magia armazenada na posição i
        var magia_atual = magias_armazenadas[i];
        
        // Desenha o ícone da magia
        switch (magia_atual) 
        {
            case "Bola de Fogo":
                draw_sprite_ext(spr_granada_de_fogo, 0, magic_x, magic_y, 0.6, 0.6, 0, _cor, 1);
                break;
            case "Bola de Água":
                draw_sprite_ext(spr_faca_gelo, 0, magic_x, magic_y, 0.3, 0.3, 0, _cor, 1);
                break;
            case "Barreira instantanea":
                draw_sprite_ext(spr_barreira_icon, 0, magic_x, magic_y, 0.6, 0.6, 0, _cor, 1);
                break;
        }
    }
}
