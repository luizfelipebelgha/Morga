/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

var outro = instance_place(x, y, obj_entidade);

// Se eu estou tocando em outro
if (outro)
{
    // Verifica se o objeto tocado não é o "pai" e não é o "obj_jogador"
    if (outro.id != pai && outro.object_index != obj_player)
    {
        if (outro.life_atual >= 1)
        {
            outro.estado = "hit";
            outro.image_index = 0;
            outro.life_atual -= dano;
            instance_destroy();
        } 
    }
}


// Verifica se o objeto está fora da tela
if (x < -32 || x > room_width + 32 || y < -32 || y > room_height + 32) {
    instance_destroy(); // Destrói o objeto se sair da tela
}
