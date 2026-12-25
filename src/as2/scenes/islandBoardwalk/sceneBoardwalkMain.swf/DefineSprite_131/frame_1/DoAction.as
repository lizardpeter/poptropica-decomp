function switchLights()
{
   curNum++;
   if(curNum > 3)
   {
      curNum = 1;
   }
   for(i = 1; i <= 3; i++)
   {
      va = this["vectorArt" + i];
      va._visible = false;
   }
   this["vectorArt" + curNum]._visible = true;
}
for(i = 1; i <= 3; i++)
{
   va = this["vectorArt" + i];
   _root.convertToBitmap(va, false);
}
wait = 0;
curNum = 1;
onEnterFrame = function()
{
   wait++;
   if(wait > 3)
   {
      wait = 0;
      switchLights();
   }
};
