function createModel()
{
   a = _root.camera.scene.char.avatar;
   outfit.model.createNPC(0, 0, 0, 0, "specific", a.gender, null, a.skinColor, a.hairColor, a.eyesFrame, "sponsorEC2", 1, "sponsorHypnotic", "sponsorHypnotic", "sponsorHypnotic", "pEinstein", 1, 1, 1, 1);
}
btnUse.onRelease = function()
{
   _root.trackCampaign("HiddenItem", "Clicked", "Hypnotic");
   _root.popupBack._visible = false;
   _root.unPauseGame();
   _root.isModel = true;
   _root.modelLook = outfit.model.avatar.getLook().split(",");
   _root.popup("wardrobe.swf", false);
};
interactive = true;
