function createModel()
{
   a = _root.camera.scene.char.avatar;
   if(a.gender == 1)
   {
      outfit.model.createNPC(0, 0, 0, 0, "specific", a.gender, null, a.skinColor, a.hairColor, a.eyesFrame, 17, "pgwarrior", "pgwarrior", a.hairFrame, "bare", "pgwarrior", 1, 1, 1, 1);
   }
   else
   {
      outfit.model.createNPC(0, 0, 0, 0, "specific", a.gender, null, a.skinColor, a.hairColor, a.eyesFrame, 17, 1, "pgwarrior", a.hairFrame, 1, "pgwarrior", 1, 1, 1, 1);
   }
}
btnUse.onRelease = function()
{
   _root.popupBack._visible = false;
   _root.isModel = true;
   _root.modelLook = outfit.model.avatar.getLook().split(",");
   _root.popup("wardrobe.swf", false);
};
interactive = true;
