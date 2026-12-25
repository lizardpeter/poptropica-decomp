function createModel()
{
   a = _root.camera.scene.char.avatar;
   outfit.model.createNPC(0, 0, 0, 0, "specific", 0, "undefined", 16506827, 16724736, "open", 1, 1, "SRhazmat", 1, 1, "SRhazmat", "SRhazmat", "SRhazmat", "SRhazmat", 1);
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
