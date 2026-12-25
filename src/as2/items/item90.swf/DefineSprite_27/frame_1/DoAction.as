btnUse.onRelease = function()
{
   _root.camera.scene.char.avatar.head.mouth.gotoAndPlay("gum");
   _root.unPauseGame();
   _root.popupBack._visible = false;
   _root.popupClip.removeMovieClip();
};
interactive = true;
