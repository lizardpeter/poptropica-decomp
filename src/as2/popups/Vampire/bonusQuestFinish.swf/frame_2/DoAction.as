_root.trackCampaign(gCampaignName, "Won", "Bonus Quest");
btnBeginQuest.onRollOver = _root.useArrow;
btnBeginQuest.onRollOut = function()
{
   _root.pointer.gotoAndStop("arrow");
};
btnBeginQuest.onRelease = function()
{
   if(!_root.avatar.checkEvent("vampire_day2Start"))
   {
      _root.avatar.completeEvent("vampire_day2Start");
      _root.trackCampaign(gCampaignName, "Started", "Bonus Quest");
   }
   _root.camera.scene.continueBonusQuest();
   _root.closePopup();
};
