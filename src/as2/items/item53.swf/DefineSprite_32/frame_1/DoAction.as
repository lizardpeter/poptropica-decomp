for(i = 1; i <= 6; i++)
{
   this["sticker" + i]._visible = false;
}
numStickers = _root.checkBossesBeat();
for(i = 1; i <= numStickers; i++)
{
   this["sticker" + i]._visible = true;
}
interactive = true;
