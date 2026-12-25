numWins = _root.avatar.FunBrain_so.data.userData.realityTV.wins;
if(!numWins || numWins == undefined)
{
   numWins = 1;
}
backVector.fldWins.text = numWins + "-time Winner!";
if(_root.camera.scene.char.avatar.overshirtFrame == "medalReality")
{
   btnPutOn._visible = false;
}
else
{
   btnTakeOff._visible = false;
}
btnPutOn.onRelease = function()
{
   _root.camera.scene.char.avatar.overshirtFrame = "medalReality";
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
interactive = true;
