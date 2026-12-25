btnBeginQuest.onRollOver = _root.useArrow;
btnBeginQuest.onRollOut = function()
{
   _root.pointer.gotoAndStop("arrow");
};
btnBeginQuest.onRelease = function()
{
   _root.trackCampaign(gCampaignName, "Started", "Bonus Quest");
   _root.camera.scene.startDay2();
   _root.closePopup();
};
