draw_self();

draw_set_halign(fa_right);
draw_text(x + sprite_width - 8, y + 8, cost);
draw_set_halign(fa_left);

draw_sprite_stretched(card.img, 0, x + 24, y + 32, 48, 64);
