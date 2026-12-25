function showResetDialog()
{
   gResetDialog = this.attachMovie("ResetIslandPopup", "ResetIslandPopup", this.getNextHighestDepth());
   gResetDialog.label.htmlText = "Are you sure you'd like to restart <FONT color=\"#ffe23d\">" + gCurrentIslandName + "</FONT>" + "?  Your items and progress for this island will be lost.";
   gResetDialog.resetButton.onRelease = function()
   {
      com.poptropica.models.PopModelConst.__get__avatar().resetIslandData(_parent.island);
      delete resetIslandButton.onRelease;
      resetIslandButton._visible = false;
      _root.closePopup();
      gResetDialog.removeMovieClip();
   };
   gResetDialog.cancelButton.onRelease = function()
   {
      gResetDialog.removeMovieClip();
   };
}
stop();
_root.useArrow();
islandMap.gotoAndStop(_root.island);
var hasLogin = com.poptropica.models.PopModelConst.__get__avatar().FunBrain_so.data.login != "";
var isRegistered = com.poptropica.models.PopModelConst.__get__avatar().FunBrain_so.data.Registred;
if(hasLogin && isRegistered && !_root.camera.scene.common)
{
   resetIslandButton.onRelease = Delegate.create(this, showResetDialog);
}
else
{
   resetIslandButton._visible = false;
}
var gResetDialog;
var islandDescriptiveNames = com.poptropica.models.PopModelConst.__get__avatar().getIslandDescriptiveNames();
var islandIndex = utils.ArrayUtils.getIndex(_root.island, com.poptropica.models.PopModelConst.__get__avatar().getIslandNames());
var gCurrentIslandName = islandDescriptiveNames[islandIndex];
