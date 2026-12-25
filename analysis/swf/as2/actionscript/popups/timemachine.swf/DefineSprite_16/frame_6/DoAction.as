stop();
onRelease = function()
{
   gotoAndStop("down");
   play();
   _parent._parent.play();
};
onRollOver = function()
{
   highlight._alpha = 25;
};
onRollOut = function()
{
   highlight._alpha = 0;
};
wait = 0;
hint.onEnterFrame = function()
{
   wait++;
   if(wait > 31)
   {
      this._alpha += 5;
      if(this._alpha >= 50)
      {
         delete this.onEnterFrame;
      }
   }
};
