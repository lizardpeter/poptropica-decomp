function createModel()
{
   outfit.model.createBackPlayer();
   createEmptyMovieClip("charWait", 1000);
   charWait.onEnterFrame = function()
   {
      outfit.model.flames._visible = false;
      outfit.model.avatar.removeAllSpecialAbilities();
      outfit.model._xscale = -50;
      outfit.model._yscale = 50;
      outfit.model._y -= 40;
      delete this.onEnterFrame;
   };
}
char = _root.camera.scene.char;
btnTurnOff._visible = false;
if(char.avatar.checkSpecialAbility("shrunk"))
{
   btnUse._visible = false;
   btnTurnOff._visible = true;
}
btnUse.onRelease = function()
{
   char.avatar.addSpecialAbility("shrunk", 0);
   char.avatar.setParts();
   char.avatar.savePartsToSO();
   _root.unPauseGame();
   _root.popupBack._visible = false;
   _root.popupClip.removeMovieClip();
};
btnTurnOff.onRelease = function()
{
   char.avatar.removeSpecialAbility("shrunk");
   char.avatar.setParts();
   char.avatar.savePartsToSO();
   _root.unPauseGame();
   _root.popupBack._visible = false;
   _root.popupClip.removeMovieClip();
};
interactive = true;
