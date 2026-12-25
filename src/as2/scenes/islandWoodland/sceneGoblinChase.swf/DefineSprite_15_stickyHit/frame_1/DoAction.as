id = "hit";
funcName = "stickyHit";
onEnterFrame = function()
{
   if(hitTest(_parent.char.coordinates.x, _parent.char.coordinates.y, true))
   {
      _parent.char.speed *= 0.8;
      _parent.addMudSplash();
   }
};
