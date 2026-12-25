btnBeginQuest.onRollOver = _root.useArrow;
btnBeginQuest.onRollOut = function()
{
   _root.pointer.gotoAndStop("arrow");
};
btnBeginQuest.onRelease = function()
{
   if(!_root.avatar.checkEvent("nightwatch_bonusStarted"))
   {
      _root.avatar.completeEvent("nightwatch_bonusStarted");
      if(_root.avatar.checkEvent("nightwatch_blockedFromBonus"))
      {
         _root.trackCampaign(gCampaignName, "Started", "Bonus Quest", "Converted");
      }
      else
      {
         _root.trackCampaign(gCampaignName, "Started", "Bonus Quest");
      }
   }
   _root.camera.scene.continueBonusQuest();
   _root.closePopup();
};
