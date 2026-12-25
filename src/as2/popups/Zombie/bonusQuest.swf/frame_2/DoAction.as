btnBeginQuest.onRollOver = _root.useArrow;
btnBeginQuest.onRollOut = function()
{
   _root.pointer.gotoAndStop("arrow");
};
btnBeginQuest.onRelease = function()
{
   if(!_root.avatar.checkEvent("zombie_bonusStarted"))
   {
      _root.avatar.completeEvent("zombie_bonusStarted");
      if(_root.avatar.checkEvent("zombie_blockedFromBonus"))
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
_root.closePopupFunction = function()
{
   _root.camera.scene.closeFunction();
};
