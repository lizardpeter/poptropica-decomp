stop();
_root.useArrow();
var gResetDialog = this;
var islandDescriptiveNames = com.poptropica.models.PopModelConst.__get__avatar().getIslandDescriptiveNames();
var islandIndex = utils.ArrayUtils.getIndex(_root.island, com.poptropica.models.PopModelConst.__get__avatar().getIslandNames());
var gCurrentIslandName = islandDescriptiveNames[islandIndex];
gResetDialog.label.htmlText = "Are you sure you'd like to restart <FONT color=\"#ffe23d\">" + gCurrentIslandName + "</FONT>" + "?  Your items and progress for this island will be lost.";
gResetDialog.resetButton.onRelease = function()
{
   com.poptropica.models.PopModelConst.__get__avatar().resetIslandData(_root.island);
   delete resetIslandButton.onRelease;
   resetIslandButton._visible = false;
   _root.closePopup();
   gResetDialog.removeMovieClip();
};
gResetDialog.cancelButton.onRelease = function()
{
   gResetDialog.removeMovieClip();
};
