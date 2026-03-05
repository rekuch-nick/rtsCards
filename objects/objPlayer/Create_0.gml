input();


xSpot = floor(x / ww.xPix);
ySpot = floor(y / ww.yPix);
depth = ww.layerMob - 1;


aly = 1;
hp = 40; hpMax = 40;
mp = 1; mpMax = 40;
str = 2;
dex = 2;

waitTime = 0;
meleeTimeMax = 20;

deck = ["Mud Golem", "Channel"];
drawCD = 10;
drawCDMax = 30 * 7;
drawCDMax = 30;

bumpAly = true;
passWall = false;
reflectDmg = 0;

eDeck = variable_clone(deck);


autoShots = ["Fire", "Ice"];
autoShotIndex = 0;
shotCD = 30;

commonSummon = ["Golem", "Snake"];
commonSummonIndex = 0;
commonSummonCD = 90;