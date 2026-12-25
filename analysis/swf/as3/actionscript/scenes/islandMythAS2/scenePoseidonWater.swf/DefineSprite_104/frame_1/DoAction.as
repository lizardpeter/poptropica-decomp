function float()
{
   t += 0.1;
   _Y = by + 6 * Math.sin(t);
   if(this.hitTest(_parent.char.avatar.hit))
   {
      _parent.makeBubbles(_X,_Y,5);
      _parent.oxygen = 100;
      wait = 0;
      _alpha = 0;
      onEnterFrame = waiting;
      _visible = false;
   }
}
function waiting()
{
   wait++;
   if(wait > 240)
   {
      _visible = true;
      _alpha = _alpha + 10;
      if(_alpha >= 100)
      {
         onEnterFrame = float;
      }
   }
}
t = 0;
by = _Y;
onEnterFrame = float;
