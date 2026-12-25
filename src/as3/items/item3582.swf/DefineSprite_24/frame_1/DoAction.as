function createModel()
{
   a = _root.camera.scene.char.avatar;
   outfit.model.createNPC(0, 0, 0, 0, "specific", a.gender, null, a.skinColor, a.hairColor, a.eyesFrame, a.mouthFrame, a.marksFrame, a.facialFrame, partName, a.shirtFrame, a.pantsFrame, a.packFrame, a.itemFrame, a.overshirtFrame, a.overpantsFrame);
}
var partFrame = "hairFrame";
var partName = "magichat";
if(_root.avatar[partFrame] == partName)
{
   btnUse._visible = false;
}
else
{
   btnTakeOff._visible = false;
}
btnUse.onRelease = function()
{
   _root.trackCampaign("DinerDash", "Clicked", "Magician's hat");
   _root.avatar[partFrame] = partName;
   _root.avatar.setParts();
   _root.avatar.savePartsToSO();
   _root.closePopup();
};
btnTakeOff.onRelease = function()
{
   _root.avatar[partFrame] = 1;
   _root.avatar.setParts();
   _root.avatar.savePartsToSO();
   _root.char.action("pop");
   _root.closePopup();
};
interactive = true;
