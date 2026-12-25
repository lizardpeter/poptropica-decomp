var island = "Shrink";
var numWins = _root.avatar.getIslandCompletions(island);
if(numWins == 0 || numWins == undefined)
{
   backVector.fldWins._visible = false;
}
else
{
   backVector.fldWins.text = numWins + "-time Winner!";
}
if(_root.camera.scene.char.avatar.overshirtFrame == "medalMysteryTrain")
{
   btnPutOn._visible = false;
}
else
{
   btnTakeOff._visible = false;
}
btnPutOn.onRelease = function()
{
   _root.camera.scene.char.avatar.overshirtFrame = "medalMysteryTrain";
   _root.camera.scene.char.avatar.setParts();
   _root.camera.scene.char.avatar.savePartsToSO();
   this._visible = false;
   btnTakeOff._visible = true;
};
btnTakeOff.onRelease = function()
{
   _root.camera.scene.char.avatar.overshirtFrame = 1;
   _root.camera.scene.char.avatar.setParts();
   _root.camera.scene.char.avatar.savePartsToSO();
   this._visible = false;
   btnPutOn._visible = true;
};
btnReplay.onRelease = function()
{
   replayPop.gotoAndStop(2);
};
interactive = true;
