function createModel()
{
   outfit.model.createBackPlayer();
}
char = _root.camera.scene.char;
btnTurnOff._visible = false;
if(char.avatar.checkSpecialAbility("electrified"))
{
   btnUse._visible = false;
   btnTurnOff._visible = true;
}
newColor = 5949178;
btnColor1.eColor = 5949178;
btnColor2.eColor = 4125799;
btnColor3.eColor = 16750552;
btnColor4.eColor = 11635189;
btnColor5.eColor = 16318306;
i = 1;
while(i <= 5)
{
   this["btnColor" + i].onRelease = function()
   {
      outfit.model.electrify(this.eColor);
      newColor = this.eColor;
      btnTurnOff._visible = false;
      btnUse._visible = true;
      recolorBitmapChar();
   };
   i++;
}
btnUse.onRelease = function()
{
   var _loc2_ = new Array();
   _loc2_.push(newColor);
   char.avatar.addSpecialAbility("electrified",_loc2_);
   char.avatar.setParts();
   char.avatar.savePartsToSO();
   _root.unPauseGame();
   _root.popupBack._visible = false;
   _root.popupClip.removeMovieClip();
};
btnTurnOff.onRelease = function()
{
   char.avatar.removeSpecialAbility("electrified");
   char.avatar.setParts();
   char.avatar.savePartsToSO();
   _root.unPauseGame();
   _root.popupBack._visible = false;
   _root.popupClip.removeMovieClip();
};
interactive = true;
