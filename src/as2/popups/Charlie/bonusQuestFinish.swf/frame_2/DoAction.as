if(_root.avatar.checkEvent("charlie_blockedFromBonus"))
{
   _root.trackCampaign(gCampaignName, "Won", "Bonus Quest", "Converted");
}
else
{
   _root.trackCampaign(gCampaignName, "Won", "Bonus Quest");
}
if(!_root.avatar.checkItem(3297))
{
   _root.avatar.getItem(3297);
}
card.loadMovie("items/item3297.swf");
