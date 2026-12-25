function gotoURL()
{
   _root.trackCampaign(gCampaignName, "ClickToSponsor", gChoice, gSubChoice);
   getURL(gClickURL, "_blank");
}
var gCampaignName = "GameShowPromo";
var gClickURL = "http://www.poptropica.com/island-tour/gameshow-island.html";
var gChoice = "Lose";
clickURL.onRelease = Delegate.create(this, gotoURL);
clickURL.onRollOver = function()
{
   _root.useArrow();
};
startButton.onRelease = function()
{
   _root.trackCampaign(gCampaignName, "Replay");
   _root.char.loadScene("Promo", 0, 0);
};
startButton.onRollOver = function()
{
   _root.useArrow();
};
quitButton.onRelease = function()
{
   _root.popup("travelmap.swf");
};
quitButton.onRollOver = function()
{
   _root.useArrow();
};
