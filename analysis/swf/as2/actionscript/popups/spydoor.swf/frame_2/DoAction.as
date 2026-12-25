if(_root.camera.scene.char.avatar.checkItem(66))
{
   haveGlass = true;
   glass.onEnterFrame = function()
   {
      this._x += (_xmouse - this._x) / 4;
      this._y += (_ymouse - this._y) / 4;
      this._rotation = (_xmouse - this._x) / 10;
      if(_ymouse > 45)
      {
         _root.pointer._visible = false;
         this._visible = true;
      }
      else
      {
         _root.pointer._visible = true;
         this._visible = false;
      }
   };
   door.reader.onPress = function()
   {
      delete this.onPress;
      delete this.onRollOver;
      delete this.onRollOut;
      this.gotoAndPlay("right");
   };
}
else
{
   glass._visible = false;
   door.reader.onPress = function()
   {
      delete this.onPress;
      delete this.onRollOver;
      delete this.onRollOut;
      this.gotoAndPlay("wrong");
   };
}
door.reader.onRollOver = function()
{
   this.gotoAndStop(2);
};
door.reader.onRollOut = function()
{
   this.gotoAndStop(1);
};
