function moveBG()
{
   this.dy = (- this._y) / 20;
   if(this.dy < this.vy)
   {
      this.dy = this.vy;
   }
   this._y += this.dy;
   if(this._y <= 0.1)
   {
      this._y = 0;
      delete this.onEnterFrame;
      if(this == bg3)
      {
         waitForClose();
      }
   }
}
function waitForClose()
{
   onEnterFrame = function()
   {
      logo._alpha += 2;
      if(logo._alpha >= 200)
      {
         doEnd();
      }
   };
}
function doEnd()
{
   delete onEnterFrame;
   _root.tribalSkipButton._visible = false;
   _root.camera.scene.finishOpeningCutScene();
}
gameHeight = 480;
logo._alpha = 0;
i = 1;
while(i <= 3)
{
   _root.convertToBitmap(this["bg" + i],false);
   bg = this["bg" + i];
   bg._y = gameHeight * i * 0.4;
   bg.vy = (- i) * 0.5;
   bg.onEnterFrame = moveBG;
   i++;
}
_root.createEmptyMovieClip("tribalSkipButton",_root.getNextHighestDepth());
_root.tribalSkipButton.loadMovie("scenes/islandTribal/assets/skipButton.swf");
_root.camera.scene.skipFunction = function()
{
   doEnd();
};
