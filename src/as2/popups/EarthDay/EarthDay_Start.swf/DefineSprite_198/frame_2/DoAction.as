stop();
startButton.onRelease = function()
{
   _root.camera.scene.beginGame();
   _root.popupBack.btnClose.onRelease();
};
