draw_self();

if (mostra_estado)
{
draw_set_valign(fa_middle);
draw_set_halign(fa_center);
draw_text(x,y - sprite_height * 0.6, estado);
draw_set_valign(-2);
draw_set_halign(-1);
}

