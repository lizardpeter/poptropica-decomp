stop();
this.onEnterFrame = function()
{
   if(_parent._parent._parent._parent._parent._xscale > 0)
   {
      gotoAndStop(1);
   }
   else
   {
      gotoAndStop(2);
   }
};
