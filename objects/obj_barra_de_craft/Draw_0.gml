// Verificar se a variável current_sequence existe no obj_player
if (variable_instance_exists(obj_player, "current_sequence") && is_array(obj_player.current_sequence)) {
    // Coordenadas iniciais para desenhar as setas
    var start_x = x-60;
    var start_y = y;

    // Definir a distância entre as setas
    var arrow_spacing = 40;

    // Desenhar cada seta com base na sequência atual
    for (var i = 0; i < array_length(obj_player.current_sequence); i++) {
        var key = obj_player.current_sequence[i];

        // Verificar qual tecla foi pressionada e desenhar o sprite correspondente
        if (key == vk_right)  {
            draw_sprite(spr_arrow_right, 0, start_x + (i * arrow_spacing), start_y);
        } 
        else if (key == vk_left) {
            draw_sprite(spr_arrow_left, 0, start_x + (i * arrow_spacing), start_y);
        } 
        else if (key == vk_up) {
            draw_sprite(spr_arrow_up, 0, start_x + (i * arrow_spacing), start_y);
        } 
        else if (key == vk_down) {
            draw_sprite(spr_arrow_down, 0, start_x + (i * arrow_spacing), start_y);
        }
    }
}

// Desenha o próprio sprite do obj_barra_de_craft
