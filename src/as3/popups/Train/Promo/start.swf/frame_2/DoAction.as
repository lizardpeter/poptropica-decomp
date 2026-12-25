function gotoURL()
{
   _root.trackCampaign(gCampaignName, "ClickToSponsor", gChoice, gSubChoice);
   getURL(gClickURL, "_blank");
}
function nextButtonClicked() /*: 4 */
{
   nextFrame();
   nextButton.onRelease = Delegate.create(this, nextButtonClicked);
   if(startButton)
   {
      startButton.onRelease = function()
      {
         _root.trackCampaign(gCampaignName, "Start", "Quest");
         _root.camera.scene.startGame();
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
   }
}
var gCampaignName = "TrainPromo";
var gClickURL = "http://www.poptropica.com/island-tour/mystery-train-island.html";
var gChoice = "Start";
clickURL.onRelease = Delegate.create(this, gotoURL);
clickURL.onRollOver = function()
{
   _root.useArrow();
};
nextButton.onRelease = Delegate.create(this, nextButtonClicked);
nextButton.onRollOver = function()
{
   _root.useArrow();
};
startButton.onRelease = function()
{
   _root.trackCampaign(gCampaignName, "Start", "Quest");
   _root.camera.scene.startGame();
   _root.popupClipPromo.removeMovieClip();
};
startButton.onRollOver = function()
{
   _root.useArrow();
};
