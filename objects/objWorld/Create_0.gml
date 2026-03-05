randomize();
draw_set_font(fntPlain);
game_set_speed(30, gamespeed_fps);
state = State.play;
portal = noone;

W = 41; H = 11;
xPix = 32; yPix = 48; sPix = 4;

layerFloor = - 10;
layerBlock = -30;
layerMob = -100;
layerEff = -200;
layerScreen = -900;

instance_create_depth(0, 0, layerScreen, objTitle);

mobCD = 30;