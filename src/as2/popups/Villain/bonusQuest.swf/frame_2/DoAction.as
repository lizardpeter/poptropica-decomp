btnBeginQuest.onRollOver = _root.useArrow;
btnBeginQuest.onRollOut = function()
{
   _root.pointer.gotoAndStop("arrow");
};
btnBeginQuest.onRelease = function()
{
   if(!_root.FunBrain_so.data.startedVillainDay2)
   {
      _root.FunBrain_so.data.startedVillainDay2 = true;
      _root.trackCampaign(gCampaignName, "Started", "Bonus Quest");
   }
   _root.camera.scene.continueBonusQuest();
   _root.closePopup();
};
_root.closePopupFunction = function()
{
   _root.camera.scene.closeFunction();
};
