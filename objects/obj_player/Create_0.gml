
var cam = instance_create_layer(x, y, layer,obj_camara);
cam.alvo = id;

event_inherited();

hspd = 0
vspd = 0

hspd_max = 10;
vspd_max = 18;

dash_spd = 50;

life_max = 100;
life_atual = life_max;

mostra_estado = true;

dano = noone;
ataque = 1;
posso = true;

pode_craftar = true;
pode_dash = true;
double_jump = true;
pode_magia = true;
magias_armazenadas = []; 