function createModel()
{
   outfit.model.createBackPlayer();
   createEmptyMovieClip("charWait", 1000);
   charWait.onEnterFrame = function()
   {
      outfit.model.avatar.removeAllSpecialAbilities();
      outfit.model.torch();
      this.wait = 0;
      this.onEnterFrame = function()
      {
         this.wait++;
         if(this.wait > 10)
         {
            delete this.onEnterFrame;
            recolorBitmapChar();
            waitForBitmap = false;
         }
      };
   };
}
char = _root.camera.scene.char;
waitForBitmap = true;
btnTurnOff._visible = false;
if(char.avatar.checkSpecialAbility("torched"))
{
   btnUse._visible = false;
   btnTurnOff._visible = true;
}
btnUse.onRelease = function()
{
   char.avatar.addSpecialAbility("torched", 0);
   char.avatar.setParts();
   char.avatar.savePartsToSO();
   _root.unPauseGame();
   _root.popupBack._visible = false;
   _root.popupClip.removeMovieClip();
};
btnTurnOff.onRelease = function()
{
   char.avatar.removeSpecialAbility("torched");
   char.avatar.setParts();
   char.avatar.savePartsToSO();
   _root.unPauseGame();
   _root.popupBack._visible = false;
   _root.popupClip.removeMovieClip();
};
interactive = true;
