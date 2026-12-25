function createModel()
{
   a = _root.camera.scene.char.avatar;
   outfit.model.createNPC(0, 0, 0, 0, "specific", a.gender, null, a.skinColor, a.hairColor, a.eyesFrame, a.mouthFrame, a.marksFrame, a.facialFrame, a.hairFrame, 1, a.pantsFrame, 1, 1, "ShrinkRayPromo4", a.overPants);
}
btnUse.onRelease = function()
{
   _root.popupBack._visible = false;
   _root.unPauseGame();
   _root.isModel = true;
   _root.modelLook = outfit.model.avatar.getLook().split(",");
   _root.popup("wardrobe.swf", false);
};
interactive = true;
