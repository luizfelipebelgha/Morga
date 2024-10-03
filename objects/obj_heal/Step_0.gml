switch (estado) {
    case "normal":
        // Atualiza a posição horizontal
        x += vel_x;

        // Verifica colisão horizontal com a parede (obj_wall)
        if (place_meeting(x, y, obj_wall)) {
            while (place_meeting(x, y, obj_wall)) {
                x -= sign(vel_x); // Corrige a posição
            }
            // Inverte a velocidade horizontal
            vel_x *= -coeficiente_de_restituicao; // Perde energia ao colidir
        }

        // Atualiza a posição vertical
        y += vel_y;

        // Aplica a gravidade
        vel_y += gravidade;

        // Verifica colisão com o chão (obj_wall)
        if (place_meeting(x, y, obj_wall)) {
            while (place_meeting(x, y, obj_wall)) {
                y -= 1; // Corrige a posição
            }
            // Inverte a velocidade vertical para quicar
            vel_y *= -coeficiente_de_restituicao;

            // Incrementa o contador de quiques
            quiques += 1;

            // Aumenta o valor da cura com cada quique, limitado a um máximo de 7
            valor_cura = min(1 + quiques, 7);

            // Se a velocidade for muito pequena ou se já quicou várias vezes, para de quicar
            if (abs(vel_y) < 1 || quiques > 3) {
                vel_y = 0;
                vel_x = 0;
            }
        }

      

    case "hit":
        // Verifica se a esfera de cura alcançou o jogador
        if (distance_to_object(alvo) < 3) {
            // Verifica se o jogador está no estado "hit"
            if (estado == "hit" && valor_cura > 0) {
                alvo.life_atual += valor_cura; // Cura o jogador com o valor acumulado
                show_debug_message("Cura aplicada ao jogador no estado 'hit'. Valor de cura: " + string(valor_cura));
                instance_destroy(); // Destrói a esfera após curar
            } else {
                show_debug_message("O jogador não está no estado 'hit', cura não aplicada.");
            }
        }
        break;
}

// Verifica se o objeto está fora da tela
if (x < -32 || x > room_width + 32 || y < -32 || y > room_height + 32) {
    instance_destroy(); // Destrói o objeto se sair da tela
}