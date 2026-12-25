btnBeginQuest.onRollOver = _root.useArrow;
btnBeginQuest.onRollOut = function()
{
   _root.pointer.gotoAndStop("arrow");
};
btnBeginQuest.onRelease = function()
{
   if(!_root.avatar.checkEvent("woodland_day2Start"))
   {
      _root.avatar.completeEvent("woodland_day2Start");
      _root.trackCampaign(gCampaignName, "Started", "Bonus Quest");
   }
   _root.camera.scene.continueBonusQuest();
   _root.closePopup();
};
_root.closePopupFunction = function()
{
   _root.camera.scene.closeFunction();
};
