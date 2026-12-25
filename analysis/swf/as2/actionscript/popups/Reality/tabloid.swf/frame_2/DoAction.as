back_btn._visible = false;
next_btn._visible = true;
back_btn.onPress = function()
{
   prevFrame();
};
next_btn.onPress = function()
{
   nextFrame();
};
back_btn.onRollOver = next_btn.onRollOver = _root.useArrow;
bgHit.onRollOver = function()
{
   _root.pointer.gotoAndStop("arrow");
};
