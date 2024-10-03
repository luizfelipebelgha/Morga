// Definir a posição do jogador como alvo
if (instance_exists(obj_player)) {
    var _jogador = obj_player; // Supondo que o jogador seja `obj_player`

    // Calcular a distância em x e y até o jogador
    var delta_x = _jogador.x - x;
    var delta_y = _jogador.y - y;

    // Definir número de steps desejado para atingir o jogador
    var _passos = irandom_range(60, 120); // Ajuste o intervalo de passos conforme necessário

    // Definir a gravidade
    gravidade = 0.7; // Definir a gravidade constante

    // Definir velocidade horizontal para alcançar o jogador
    vel_x = delta_x / _passos; // Velocidade horizontal necessária

    // Calcular a altura máxima que o projétil deve alcançar
    var altura_maxima = 200; // Altura máxima que o projétil deve atingir
    var altura_desejada = altura_maxima - delta_y; // Altura que o projétil deve atingir

    // Calcular a velocidade vertical inicial
    vel_y = (altura_desejada / _passos) - (0.5 * gravidade * _passos); // Ajuste considerando a gravidade
} else {
    // Caso o jogador não exista, destruir o projétil (opcional)
    instance_destroy();
}
