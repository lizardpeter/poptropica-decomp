function gotoURL()
{
   _root.trackCampaign(gCampaignName, "ClickToSponsor", gChoice, gSubChoice);
   getURL(gClickURL, "_blank");
}
var gCampaignName = "TrainPromo";
var gClickURL = "http://www.poptropica.com/island-tour/mystery-train-island.html";
var gChoice = "Lose";
clickURL.onRelease = Delegate.create(this, gotoURL);
clickURL.onRollOver = function()
{
   _root.useArrow();
};
startButton.onRelease = function()
{
   _root.trackCampaign(gCampaignName, "Replay");
   _root.camera.scene.nextShift();
   _root.popupClipPromo.removeMovieClip();
};
startButton.onRollOver = function()
{
   _root.useArrow();
};
quitButton.onRelease = function()
{
   _root.loadSceneAS3("game.scenes.hub.town.Town");
   return;
   var _loc2_ = SharedObject.getLocal("char", "/");
   _loc2_.data.dontReturn = true;
   _loc2_.flush();
   _root.popup("travelmap.swf");
};
quitButton.onRollOver = function()
{
   _root.useArrow();
};
