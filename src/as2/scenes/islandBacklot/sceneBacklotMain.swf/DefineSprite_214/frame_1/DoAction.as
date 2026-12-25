_root.convertToBitmap(vectorArt, false);
wait = 0;
onEnterFrame = function()
{
   wait++;
   if(wait > 30)
   {
      wait = 0;
      _visible = !_visible;
   }
};
