function addScore()
{
   score++;
   if(score >= 4)
   {
      _root.camera.scene.char.avatar.completeEvent("cutBars");
      _root.camera.scene.openWindow();
      _root.unPauseGame();
      _root.popupBack._visible = false;
      this.removeMovieClip();
   }
}
score = 0;
Mouse.hide();
pen._x = _xmouse;
pen._y = _ymouse;
pen._rotation = (pen._x - stageWidth / 2) / 8;
onEnterFrame = function()
{
   if(_ymouse < 50)
   {
      _root.pointer._visible = true;
   }
   else
   {
      _root.pointer._visible = false;
   }
   pen._x += (_xmouse - pen._x) / 3;
   pen._y += (_ymouse - pen._y) / 3;
   pen._rotation = (pen._x - stageWidth / 2) / 8;
};
onMouseDown = function()
{
   burning = true;
   pen.laser._visible = true;
};
onMouseUp = function()
{
   burning = false;
   pen.laser._visible = false;
};
