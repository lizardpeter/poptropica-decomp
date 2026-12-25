emailButton.onRollOver = function()
{
   emailMC.gotoAndStop(2);
};
emailButton.onRollOut = function()
{
   emailMC.gotoAndStop(1);
};
emailButton.onRelease = function()
{
   _parent.gotoAndPlay("email");
};
controlButton.onRollOver = function()
{
   controlMC.gotoAndStop(2);
};
controlButton.onRollOut = function()
{
   controlMC.gotoAndStop(1);
};
controlButton.onRelease = function()
{
   if(_root.camera.scene.char.avatar.checkEvent("moon_computerRebooted"))
   {
      _parent.gotoAndStop("controlAccess");
   }
   else
   {
      _parent.gotoAndStop("control");
   }
};
