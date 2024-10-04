
function dano_jogador() {
	
	if (place_meeting(x, y, obj_player) && pode_dano && obj_player.estado != "hit") {
    obj_player.life_atual -= dano;
	pode_dano = false;
	obj_player.estado = "hit";
	instance_destroy();
	}

}



function create_magic(magia) {
    if (magia == "Bola de Fogo") {
        instance_create_layer(x + sprite_width / 3, y - sprite_height / 1.5, layer, obj_granada_de_fogo);
    } else if (magia == "Bola de Água") {
        instance_create_layer(x + sprite_width / 3, y - sprite_height / 1.5, layer, obj_bolha_saltitante);
    } else if (magia == "Barreira Parry") {
        instance_create_layer(x, y - 100, layer, obj_barreira);
        com_barreira = true;
        if (com_barreira) {
            pode_levar_dano = false;
            alarm[4] = 200;
        }
    }
}
