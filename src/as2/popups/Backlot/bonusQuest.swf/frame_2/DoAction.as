btnBeginQuest.onRollOver = _root.useArrow;
btnBeginQuest.onRollOut = function()
{
   _root.pointer.gotoAndStop("arrow");
};
btnBeginQuest.onRelease = function()
{
   if(!_root.avatar.checkEvent("backlot_day2Started"))
   {
      _root.avatar.completeEvent("backlot_day2Started");
      if(_root.avatar.checkEvent("backlot_blockedFromBonus"))
      {
         _root.trackCampaign(gCampaignName, "Started", "Bonus Quest", "Converted");
      }
      else
      {
         _root.trackCampaign(gCampaignName, "Started", "Bonus Quest");
      }
   }
   _root.camera.scene.gScene.continueBonusQuest();
   _root.closePopup();
};
