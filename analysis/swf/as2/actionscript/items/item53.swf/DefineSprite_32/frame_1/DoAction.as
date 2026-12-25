i = 1;
while(i <= 6)
{
   this["sticker" + i]._visible = false;
   i++;
}
numStickers = _root.checkBossesBeat();
i = 1;
while(i <= numStickers)
{
   this["sticker" + i]._visible = true;
   i++;
}
interactive = true;
