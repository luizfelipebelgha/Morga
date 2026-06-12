draw_self();

if (mostra_estado)
{
draw_set_valign(fa_middle);
draw_set_halign(fa_center);
draw_text(x,y - sprite_height * 1, estado);
draw_text(x,y - sprite_height * 1 -10, life_atual);
draw_set_valign(-2);
draw_set_halign(-1);
}


