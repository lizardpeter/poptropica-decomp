btnContinue.onRelease = function()
{
   _root.FunBrain_so.data.dir = -1;
   _root.char.loadScene(_root.desc, 2070, 1375, _root.island);
};
btnLearnMore.onRelease = function()
{
   _root.trackCampaign("RedDragonPromo", "ClickToSponsor", "Lose Screen");
   _root.openStoreMemRenewAgain = true;
   _root.popup("stats.swf", true);
};
_root.trackCampaign("RedDragonPromo", "Lost", "Sumo Match");
