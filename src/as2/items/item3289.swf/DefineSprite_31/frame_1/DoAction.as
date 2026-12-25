function createModel()
{
   a = _root.camera.scene.char.avatar;
   outfit.model.createNPC(0, 0, 0, 0, "specific", a.gender, null, a.skinColor, a.hairColor, a.eyesFrame, 1, 1, "dreamguard", 1, "dreamguard", "dreamguard", "dreamguard", 1, 1, "dreamguard");
}
btnUse.onRelease = function()
{
   _root.trackCampaign("MembersOnlyCard", "Use Card");
   _root.popupBack._visible = false;
   _root.unPauseGame();
   _root.isModel = true;
   _root.modelLook = outfit.model.avatar.getLook().split(",");
   _root.popup("wardrobe.swf", false);
};
interactive = true;
