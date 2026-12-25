stop();
back_btn.enabled = false;
back_btn._visible = false;
this.onEnterFrame = function()
{
   if(_currentframe == 1)
   {
      back_btn.enabled = false;
      back_btn._visible = false;
   }
   else
   {
      back_btn.enabled = true;
      back_btn._visible = true;
   }
   if(_currentframe == _totalframes)
   {
      next_btn.enabled = false;
      next_btn._visible = false;
   }
   else
   {
      next_btn.enabled = true;
      next_btn._visible = true;
   }
};
back_btn.onPress = function()
{
   prevFrame();
};
next_btn.onPress = function()
{
   nextFrame();
};
back_btn.onRollOver = next_btn.onRollOver = _root.useArrow;
