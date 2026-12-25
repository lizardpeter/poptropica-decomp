function gotoURL()
{
   _root.trackCampaign(gCampaignName, "ClickToSponsor", gChoice, gSubChoice);
   getURL(gClickURL, "_blank");
}
function nextButtonClicked()
{
   container.nextFrame();
   container.nextButton.onRelease = Delegate.create(this, nextButtonClicked);
   if(container.startButton)
   {
      container.startButton.onRelease = function()
      {
         _root.trackCampaign(gCampaignName, "Start", "Quest");
         _root.camera.start();
         _root.closePopup();
      };
      container.startButton.onRollOver = function()
      {
         _root.useArrow();
      };
      container.quitButton.onRelease = function()
      {
         _root.popup("travelmap.swf");
      };
      container.quitButton.onRollOver = function()
      {
         _root.useArrow();
      };
   }
}
var gCampaignName = "GameShowPromo";
var gClickURL = "http://www.poptropica.com/island-tour/gameshow-island.html";
var gChoice = "Start";
container.clickURL.onRelease = Delegate.create(this, gotoURL);
container.clickURL.onRollOver = function()
{
   _root.useArrow();
};
container.nextButton.onRelease = Delegate.create(this, nextButtonClicked);
container.nextButton.onRollOver = function()
{
   _root.useArrow();
};
container.startButton.onRelease = function()
{
   _root.trackCampaign(gCampaignName, "Start", "Quest");
   _root.camera.start();
   _root.closePopup();
};
container.startButton.onRollOver = function()
{
   _root.useArrow();
};
