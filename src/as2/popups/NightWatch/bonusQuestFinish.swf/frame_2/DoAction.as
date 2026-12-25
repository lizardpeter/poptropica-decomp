if(_root.avatar.checkEvent("nightwatch_blockedFromBonus"))
{
   _root.trackCampaign(gCampaignName, "Won", "Bonus Quest", "Converted");
}
else
{
   _root.trackCampaign(gCampaignName, "Won", "Bonus Quest");
}
