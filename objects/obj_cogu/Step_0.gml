/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

var chao = place_meeting(x, y + 1, obj_wall);

if (!chao) {
	vspd += GRAVIDADE * massa;
}

switch (estado) {
	 
	case "parado": {
		if (sprite_index != sp_cogumelo_idle) {
			image_index = 0;
		}
		sprite_index = sp_cogumelo_idle;
		
		if (position_meeting(mouse_x, mouse_y, self)) {
			if (mouse_check_button(mb_right)) {
				estado = "hit";
			}
		}
		
		break;
	}

	case "hit": {
		if (sprite_index != sp_cogumelo_dead) {
			image_index = 0;
		}
		sprite_index = sp_cogumelo_dead;
		
		if (image_index > image_number - 1) {
			if (life_atual > 0) {
				estado = "parado";
			} else if (life_atual <= 0) {
				estado = "dead";
			}
			break;
		}
	}

	case "dead": {
		if (sprite_index != sp_cogumelo_dead) {
			image_index = 0;
		}
		
		sprite_index = sp_cogumelo_dead;
		if (image_index > image_number - 1) {
			image_speed = 0;
			image_alpha -= .01;
			
			if (image_alpha <= 0) {
				instance_destroy();
			}
		}
		
		break;
	}
}
