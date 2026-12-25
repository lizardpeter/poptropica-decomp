char = _parent._parent.char;
onEnterFrame = function()
{
   if(!char.hurting && hit.hitTest(char.coordinates.x, char.coordinates.y - 60, true))
   {
      char.hitChar(-8, -5, 20, "whack");
   }
};
