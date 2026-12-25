function createModel()
{
   a = _root.camera.scene.char.avatar;
   outfit.model.createNPC(0, 0, 0, 0, "specific", a.gender, null, a.skinColor, a.hairColor, a.eyesFrame, "HunterGiveUp", 1, "MTHninjaBlue", 1, "MTHninjaBlue", "MTHninjaBlue", 1, 1, 1, "MTHninjaBlue");
}
btnColor1.onRelease = function()
{
   outfit.model.createNPC(0, 0, 0, 0, "specific", a.gender, null, a.skinColor, a.hairColor, a.eyesFrame, "HunterGiveUp", 1, "MTHninjaBlue", 1, "MTHninjaBlue", "MTHninjaBlue", 1, 1, 1, "MTHninjaBlue");
   outfit.model.action("pop");
   recolorBitmapChar();
};
btnColor2.onRelease = function()
{
   outfit.model.createNPC(0, 0, 0, 0, "specific", a.gender, null, a.skinColor, a.hairColor, a.eyesFrame, "HunterGiveUp", 1, "MTHninjaWhite", 1, "MTHninjaWhite", "MTHninjaWhite", 1, 1, 1, "MTHninjaWhite");
   outfit.model.action("pop");
   recolorBitmapChar();
};
btnUse.onRelease = function()
{
   _root.camera.scene.passNinjaSuitTraining();
   _root.popupBack._visible = false;
   _root.unPauseGame();
   _root.isModel = true;
   _root.modelLook = outfit.model.avatar.getLook().split(",");
   _root.popup("wardrobe.swf", false);
};
interactive = true;
