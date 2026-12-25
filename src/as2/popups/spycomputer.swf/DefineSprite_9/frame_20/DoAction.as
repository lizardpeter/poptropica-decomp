stop();
_parent.darkScreen.onEnterFrame = function()
{
   if(this._alpha > 0)
   {
      this._alpha -= 10;
   }
   else
   {
      this._alpha = 0;
      delete this.onEnterFrame;
   }
};
