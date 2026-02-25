randomize();
draw_set_font(fntPlain);
game_set_speed(30, gamespeed_fps);
state = State.play;

W = 41; H = 11;
xPix = 32; yPix = 48; sPix = 4;


instance_create_depth(0, 0, -1000, objTitle);

