function fnFlip()
{
   if(vItem._parent._parent._xscale < 0)
   {
      vItem.mcDollar._xscale = -100;
      vItem.mcDollar._rotation = -90;
   }
   else
   {
      vItem.mcDollar._xscale = 100;
      vItem.mcDollar._rotation = 0;
   }
}
var vItem = this;
var vClip = vItem.createEmptyMovieClip("loop", 0);
vClip.onEnterFrame = Delegate.create(vItem, fnFlip);
