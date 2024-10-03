
function dano_jogador() {
	
	if (place_meeting(x, y, obj_player) && pode_dano && obj_player.estado != "hit") {
    obj_player.life_atual -= dano;
	pode_dano = false;
	obj_player.estado = "hit";
	instance_destroy();
	}

}