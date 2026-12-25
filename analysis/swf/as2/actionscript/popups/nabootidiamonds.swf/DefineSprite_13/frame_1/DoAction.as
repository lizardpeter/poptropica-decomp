wait = 0;
onEnterFrame = function()
{
   if(grabbed)
   {
      delX = _xmouse - shine._x;
      delY = _ymouse - shine._y;
      dist = Math.sqrt(delX * delX + delY * delY);
      if(dist < 7)
      {
         wait++;
         if(wait > 10)
         {
            delete onEnterFrame;
            _parent._parent._parent.win();
         }
      }
      else
      {
         wait = 0;
      }
   }
};
