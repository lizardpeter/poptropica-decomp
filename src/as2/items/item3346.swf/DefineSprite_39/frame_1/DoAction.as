var gCampaignName = "LandPrototypeV2";
btnLaunch.onRelease = function()
{
   _root.trackCampaign(gCampaignName, "Clicked", "Use Labs Card");
   _root.loadSceneAS3("game.scenes.lands.lab2.Lab2");
};
interactive = true;
