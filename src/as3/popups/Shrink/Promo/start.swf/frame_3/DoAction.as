startButton.onRelease = function()
{
   _root.trackCampaign(gCampaignName, "Start");
   _root.camera.scene.startGame();
   _root.closePopup();
};
startButton.onRollOver = function()
{
   _root.useArrow();
};
