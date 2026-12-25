btnBeginQuest.onRollOver = _root.useArrow;
btnBeginQuest.onRollOut = function()
{
   _root.pointer.gotoAndStop("arrow");
};
btnBeginQuest.onRelease = function()
{
   if(!_root.avatar.checkItem(402))
   {
      _root.avatar.getItem(402);
      _root.trackCampaign(gCampaignName, "Started", "Bonus Quest");
   }
   _root.camera.scene.showSub();
   _root.avatar.facialFrame = "SRhazmat";
   _root.avatar.pantsFrame = "SRhazmat";
   _root.avatar.overshirtFrame = "SRhazmat";
   _root.avatar.itemFrame = "SRhazmat";
   _root.avatar.packFrame = "SRhazmat";
   _root.avatar.setParts();
   _root.avatar.savePartsToSO();
   _root.closePopup();
};
var loader = new MovieClipLoader();
loader.addListener(this);
loader.loadClip("items/item402.swf", card);
cardOverlay.onRollOver = function()
{
};
