stop();
_parent.onEnterFrame = function()
{
   if(this._x > -200)
   {
      this._x -= 20;
   }
   else
   {
      delete this.onEnterFrame;
      _root.camera.scene.char.exitRoom(this.reader);
   }
};
