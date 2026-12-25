function createModel()
{
   if(a.gender == 1)
   {
      outfit.model.createNPC(0, 0, 0, 0, "specific", 1, 1, 13806194, 4536617, "squint", 5, 1, "nw_oldbball", 1, "nw_oldbball", "nw_oldbball", 1, "nw_oldbball", 1, "nw_oldbball");
   }
   else
   {
      outfit.model.createNPC(0, 0, 0, 0, "specific", 0, 1, 13806194, 4536617, "squint", 5, 1, "nw_oldbball02", 1, "nw_oldbball", "nw_oldbball", 1, "nw_oldbball", 1, "nw_oldbball");
   }
}
a = _root.camera.scene.char.avatar;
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
