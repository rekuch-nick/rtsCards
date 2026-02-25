image_xscale = 4;
image_yscale = 4;

depth = -201;

cost = 0;


card = getCard(pc.eDeck[irandom_range(0, array_length(pc.eDeck) - 1)]);

cost = card.cost;
txt = card.nam;
img = card.img;