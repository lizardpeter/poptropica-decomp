_root.avatar.completeEvent("nightwatch_blockedFromBonus");
_root.trackCampaign(gCampaignName, "Started", "Bonus Quest Block");
btnMembership.onRollOver = _root.useArrow;
btnMembership.onRollOut = function()
{
   _root.pointer.gotoAndStop("arrow");
};
btnMembership.onRelease = function()
{
   _root.trackCampaign(gCampaignName, "ClickToSponsor", "Bonus Quest Block");
   getURL("about/membership-tour.html", "_blank");
   _root.closePopup();
};
