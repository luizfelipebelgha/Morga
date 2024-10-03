
// Encontra o objeto na posição atual
var outro = instance_place(x, y, Obj_entidade);

// Se estiver colidindo com outro objeto e ainda não causou dano
if (outro && !dano_aplicado) {
    // Verifica se o objeto não é o pai e não é o jogador
    if (outro.object_index != pai && outro.object_index != obj_player) {
        if (outro.life_atual >= 1) {
            outro.estado = "hit";
            outro.life_atual -= dano;
            dano_aplicado = true;
        }
    }
}

// Verifica se a animação atual terminou
if (image_index >= image_number - 1) {
    instance_destroy();
}
