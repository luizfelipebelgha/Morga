event_inherited();

// Atualiza a posição horizontal
x += vel_x;

// Verifica colisão horizontal com a parede (obj_wall)
if (place_meeting(x, y, obj_wall)) {
    // Corrige a posição para evitar atravessar a parede
    while (place_meeting(x, y, obj_wall)) {
        x -= sign(vel_x); // Move na direção oposta à velocidade para sair da colisão
    }

    // Incrementa a contagem de colisões com a parede
    colisoes_parede += 1;

    // Se colidiu pela terceira vez, destrói o objeto
    if (colisoes_parede >= 3) {
        instance_destroy();
        exit; // Sai da execução deste passo, pois o objeto não existe mais
    } else {
        // Inverte a velocidade horizontal para "voltar para trás"
        vel_x *= -1;

        // Reduz a velocidade horizontal levemente para manter mais da energia
        vel_x *= 0.95; // Apenas 5% de redução na velocidade
    }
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

    // Mantém o coeficiente de restituição próximo de 1 para manter a altura do quique
    coeficiente_de_restituicao = 0.9; // Valor próximo de 1 para manter a altitude estável

    // Se a velocidade vertical for muito pequena, para de quicar
    if (abs(vel_y) < 1) {
        vel_y = 0;
    }
}

saiu_da_tela();