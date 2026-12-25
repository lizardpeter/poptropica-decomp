function createModel()
{
   a = _root.camera.scene.char.avatar;
   outfit.model.createNPC(0, 0, 0, 0, "specific", a.gender, null, a.skinColor, a.hairColor, a.eyesFrame, a.mouthFrame, "pMTHsumo3", 1, "MTHtownie03", "pMTHsumo3", "pMTHsumo3", 1, 1, 1, "pMTHsumo3");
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
