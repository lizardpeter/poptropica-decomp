class code.Frog extends MovieClip
{
   var onPress;
   var onRelease;
   var onRollOver;
   var left = false;
   function Frog()
   {
      super();
      this.enabled = true;
      this.onPress = function()
      {
         this.press();
      };
      this.onRelease = function()
      {
         this.release();
      };
      this.onRollOver = _root.useArrow;
   }
   function coordinateX()
   {
      if(this.left)
      {
         this.left = false;
         this._x += 224;
         this._xscale = 100;
      }
      else
      {
         this.left = true;
         this._x -= 224;
         this._xscale = -100;
      }
      this.enabled = true;
   }
   function press()
   {
      this.gotoAndStop("press");
   }
   function release()
   {
      this.enabled = false;
      this.nextFrame();
   }
}
