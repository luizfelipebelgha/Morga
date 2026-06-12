event_inherited();

// Atualiza a posição horizontal

hspeed = lerp(hspeed, vel_x, .1)


if place_meeting(x, y, obj_wall)
{
	instance_destroy();
}


saiu_da_tela();