function placeMouse()
{
   scene.createEmptyMovieClip("mouse",scene.getNextHighestDepth());
   scene.mouse._x = -100;
   scene.mouse._y = -100;
   scene.mouse.loadMovie("popups/mouse.swf");
   scene.char.action("place");
   scene.placeFunction = function()
   {
      this.mouse.free = true;
      this.placeFunction = null;
      this.mouse._x = this.char._x;
      this.mouse._y = this.char._y;
      dir = this.char._xscale / this.char.charScale;
      this.mouse.tX = this.char._x - dir * 200;
      this.createEmptyMovieClip("checkMouse",this.getNextHighestDepth());
      this.checkMouse.wait = 0;
      this.checkMouse.onEnterFrame = function()
      {
         this.wait = this.wait + 1;
         if(wait == 20)
         {
            this._parent.mouse.huh._visible = true;
         }
         if(wait == 45)
         {
            this._parent.char.action("place");
         }
         if(this.wait > 40)
         {
            this._parent.mouse.huh._visible = false;
            this._parent.mouse.tX = this._parent.char._x;
            if(this._parent.mouse.hitTest(this._parent.char.hit))
            {
               this._parent.mouse.removeMovieClip();
               this._parent.mouseCheck.removeMovieClip();
            }
         }
      };
   };
}
scene = _root.camera.scene;
btnUse.onRelease = function()
{
   if(!scene.char.jumping)
   {
      placeMouse();
   }
   _root.unPauseGame();
   _root.popupBack._visible = false;
   _root.popupClip.removeMovieClip();
};
interactive = true;
