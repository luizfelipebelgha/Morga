// troca de lados 

if (hspd > 0) {
    image_xscale = 0.5;
} else if (hspd < 0) {
    image_xscale = -0.5;
}

// Exibir estado
if (position_meeting(mouse_x, mouse_y, id)) 
{
	if (mouse_check_button_released(mb_left))
	mostra_estado = !mostra_estado;
}

image_speed = (img_spd / room_speed);

