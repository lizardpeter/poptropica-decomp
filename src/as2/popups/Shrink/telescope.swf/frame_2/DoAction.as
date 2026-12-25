spaceX = scene.sky._width - 640;
spaceY = scene.sky._height - 480;
scene._x = (0 - _root.camera.scene.telescopeX / 100) * spaceX;
scene._y = _root.camera.scene.telescopeY / 100 * spaceY - spaceY;
if(!_root.avatar.checkEvent("shrink_readBlankPaper") && _root.camera.scene.telescopeX == 87 && _root.camera.scene.telescopeY == 16)
{
   _root.closePopupFunction = function()
   {
      delete _root.closePopupFunction;
      _root.manualSay(_root.char, "That looked like the\nschool's science classroom.");
   };
}
else if(_root.avatar.checkEvent("shrink_readBlankPaper"))
{
   _root.closePopupFunction = function()
   {
      delete _root.closePopupFunction;
      _root.manualSay(_root.char, "I don't see C.J. I must not\nhave the right coordinates.");
   };
}
_root.convertToBitmap(scene, false);
