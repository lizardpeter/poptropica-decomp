stop();
t = 4.71238898038469;
startY = this._y;
startX = this._x;
onEnterFrame = function()
{
   t += 0.09817477042468103;
   this._y = 6 + 6 * Math.sin(t);
};
btnPower.onRollOver = function()
{
   this.gotoAndStop("over");
};
btnPower.onRollOut = function()
{
   this.gotoAndStop("up");
};
btnPower.onPress = function()
{
   _root.takeClick._visible = true;
   bg.onPress = function()
   {
   };
   this.gotoAndPlay("down");
   delete this.onRollOver;
   delete this.onRollOut;
   delete this.onPress;
   current.onEnterFrame = function()
   {
      this._xscale *= 0.7;
      if(this._xscale < 2)
      {
         delete this.onEnterFrame;
         this._visible = false;
      }
   };
   canMove = true;
   mag = 4;
   onEnterFrame = function()
   {
      if(canMove)
      {
         canMove = false;
         this._x = startX + mag;
      }
      else
      {
         canMove = true;
         this._x = startX;
         mag -= 0.5;
         if(mag <= 0)
         {
            delete this.onEnterFrame;
         }
      }
   };
};
