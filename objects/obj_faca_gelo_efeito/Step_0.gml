image_angle += 20;
hspeed = - 10 * obj_player.image_xscale;
vspeed = 10;

if place_meeting(x, y, obj_wall)
{
	/// Estilhaços
var num_estilhacos = 20; // Quantidade de fragmentos
for (var i = 0; i < num_estilhacos; i++) {
    // Criar estilhaço
    var estilhaco = instance_create_layer(x, y, layer, obj_faca_gelo_efeito_2);
    // Definir direção e velocidade aleatórias
    var dir = random(360); // Direção em graus
    var vel = random_range(2, 5); // Velocidade aleatória
    estilhaco.speed = vel;
    estilhaco.direction = dir;
    // Personalizar outros valores, como escala ou cor
    estilhaco.image_xscale = random_range(0.5, 1.5);
    estilhaco.image_yscale = estilhaco.image_xscale;
    estilhaco.image_alpha = 1; // Transparência inicial
}
}

saiu_da_tela();