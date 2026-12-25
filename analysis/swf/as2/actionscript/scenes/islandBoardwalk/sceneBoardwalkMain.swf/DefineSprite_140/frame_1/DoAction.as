function switchLights()
{
   curNum++;
   if(curNum > 4)
   {
      curNum = 1;
   }
   i = 1;
   while(i <= 4)
   {
      va = this["vectorArt" + i];
      va._visible = false;
      i++;
   }
   this["vectorArt" + curNum]._visible = true;
}
i = 1;
while(i <= 4)
{
   va = this["vectorArt" + i];
   _root.convertToBitmap(va,false);
   i++;
}
wait = 0;
curNum = 1;
onEnterFrame = function()
{
   wait++;
   if(wait > 4)
   {
      wait = 0;
      switchLights();
   }
};
