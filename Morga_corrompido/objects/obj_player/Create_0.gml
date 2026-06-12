/// @description Atributo Base

var cam = instance_create_layer(x, y, layer,obj_camara);
cam.alvo = id;

event_inherited();

//Base
hspd = 0
vspd = 0
hspd_max = 10;
vspd_max = 18;
dash_spd = 45;

//Vida
life_max = 5;
life_atual = life_max;

hit_timer = 0;
hit_duration = 10; 
pode_levar_dano = true;

timer_invulneravel = 0;
tempo_invulneravel = 120; 


//Maquina_de_estado

mostra_estado = true;
dano = noone;
ataque = 2;

posso = true;
pode_craftar = true;

pode_dash = true;
double_jump = true;

pode_magia = true;
magias_armazenadas = []; 


//Magias
cura_perseg = 1;
cura_total = 4;

estado_sobrecura = false;
com_barreira = false;

navegacao_max = -1;
navegacao_min = 0;


//Functions
cria_mana_hud();
cria_tambor_de_skill();


