function init()
{
   onEnterFrame = checkForAmulet;
   buttonGlow._visible = false;
   if(_root.avatar.FunBrain_so.data.woodland_strengthEquipped)
   {
      btnStrength.onRelease();
   }
   else if(_root.avatar.FunBrain_so.data.woodland_flightEquipped)
   {
      btnFlight.onRelease();
   }
   else if(_root.avatar.FunBrain_so.data.woodland_speedEquipped)
   {
      btnSpeed.onRelease();
   }
}
function checkForAmulet()
{
   if(_root.avatar.overshirtFrame != "TTamulet")
   {
      delete onEnterFrame;
      sc.hideAmuletMenu();
   }
}
sc = _root.camera.scene.sharedContent;
buttonGlow.onRollOver = _root.useArrow;
buttonGlow.onRelease = function()
{
   this._visible = false;
   if(_root.avatar.FunBrain_so.data.woodland_strengthEquipped)
   {
      sc.removeStrength();
   }
   else if(_root.avatar.FunBrain_so.data.woodland_flightEquipped)
   {
      sc.removeFlight();
   }
   else if(_root.avatar.FunBrain_so.data.woodland_speedEquipped)
   {
      sc.removeSpeed();
   }
};
btnStrength.onRollOver = _root.useArrow;
btnFlight.onRollOver = _root.useArrow;
btnSpeed.onRollOver = _root.useArrow;
btnStrength.onRelease = function()
{
   sc.equipStrength();
   buttonGlow._visible = true;
   buttonGlow._x = this._x;
   buttonGlow._y = this._y;
};
btnFlight.onRelease = function()
{
   sc.equipFlight();
   buttonGlow._visible = true;
   buttonGlow._x = this._x;
   buttonGlow._y = this._y;
};
btnSpeed.onRelease = function()
{
   sc.equipSpeed();
   buttonGlow._visible = true;
   buttonGlow._x = this._x;
   buttonGlow._y = this._y;
};
init();
