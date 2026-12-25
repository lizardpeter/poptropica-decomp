stop();
startX = this._x;
onRollOver = _root.useArrow;
onRelease = function()
{
   _parent.ringBell();
   gotoAndPlay(2);
   mag = 2;
   canMove = true;
   onEnterFrame = function()
   {
      this._x = startX;
      if(canMove)
      {
         this._x = startX + mag;
         mag -= 0.5;
         canMove = false;
         if(mag <= 0)
         {
            delete onEnterFrame;
         }
      }
      else
      {
         this._x = startX;
         canMove = true;
      }
   };
};
