/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

var outro = instance_place(x, y,obj_entidade);

// Se eu estou tocando em outro
if (outro)
{
	if (outro.id != pai)
	{	
		if (outro.life_atual > 0)
		{
			outro.estado = "hit";
			outro.image_index = 0;
			outro.life_atual -= dano;
			pai.mana += 20;
			instance_destroy(); 
		}
	}
} 