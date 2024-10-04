/// @description Atributo Base


var cam = instance_create_layer(x, y, layer,obj_camara);
cam.alvo = id;

event_inherited();

hspd = 0
vspd = 0

hspd_max = 10;
vspd_max = 18;

dash_spd = 45;

life_max = 5;
life_atual = life_max;

mostra_estado = true;

dano = noone;
ataque = 2;
posso = true;

pode_craftar = true;
pode_dash = true;
double_jump = true;
pode_magia = true;
magias_armazenadas = []; 

hit_timer = 0;
hit_duration = 20; 

cura_perseg = 1;
cura_total = 4;

estado_sobrecura = false;

pode_levar_dano = true;

com_barreira = false;