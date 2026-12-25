btnContinue.onRelease = function()
{
   _root.camera.scene.yokoWalkToStart();
   _root.closePopup();
};
quitBtn.onRelease = function()
{
   _root.camera.scene.quitSumoContest();
   _root.closePopup();
};
