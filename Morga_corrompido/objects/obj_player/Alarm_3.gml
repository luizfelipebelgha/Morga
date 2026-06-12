/// @description Cura por segundo -- Nao esta sendo usada


if (life_atual < life_max && cura_total > 0) {
    // Aplica a cura em pequenos incrementos até o valor desejado
    var incremento = min(cura_perseg, cura_total); // Cura o valor menor entre `cura_perseg` e `cura_total` restante
    life_atual += incremento;
    cura_total -= incremento;
	

    // Garante que a vida não ultrapasse o valor máximo permitido
    if (life_atual > life_max) {
        life_atual = life_max;
    }

    // Reinicia o alarme se ainda houver cura para aplicar
    if (cura_total > 0) {
        alarm[3] = 25; // Reinicia o alarme para continuar curando aos poucos
		cura_animacao = true;
    }
} else {
    cura_total = 0; // Finaliza o processo de cura
	cura_animacao = false;

}