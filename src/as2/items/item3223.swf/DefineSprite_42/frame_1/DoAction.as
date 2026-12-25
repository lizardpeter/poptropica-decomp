var gCampaignName = "BlimpGame";
btnUse.onRelease = function()
{
   _root.trackCampaign(gCampaignName, "Clicked", "Use Quest Card");
   if(_root.globalScene)
   {
      _root.char.avatar.FunBrain_so.data.lastRoom = _root.islandMain;
   }
   else
   {
      _root.char.avatar.FunBrain_so.data.lastRoom = _root.desc;
   }
   _root.char.loadScene("GlobalBlimpGame1", 0, 0);
};
interactive = true;
