image_xscale = 4;
image_yscale = 4;

xSpot = floor(x / ww.xPix);
ySpot = floor(y / ww.yPix);
depth = ww.layerEff;

aly = 1;
passWall = false;
pow = 1;

firstFrame = true;

moveSpeed = 4;

xx = x + (ww.xPix / 2);
yy = y + (ww.yPix / 2);

moveType = "right";