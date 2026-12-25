function createModel()
{
   a = _root.camera.scene.char.avatar;
   outfit.model.createNPC(0, 0, 0, 0, "specific", a.gender, null, a.skinColor, a.hairColor, a.eyesFrame, a.mouthFrame, "promo_Nessie", 1, a.hairFrame, a.shirtFrame, a.pantsFrame, a.packFrame, a.itemFrame, a.overShirt, a.overPants);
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
