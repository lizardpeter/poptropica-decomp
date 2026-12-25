class code.gearPuzzle.Winch extends MovieClip
{
   var degrees;
   var disx;
   var disy;
   var hit;
   var onEnterFrame;
   var radians;
   function Winch()
   {
      super();
      this.onEnterFrame = this.enter;
      this.hit.onPress = function()
      {
         this._parent._parent.engaged = true;
         this._parent._parent.removeArrow();
      };
      this.hit.onReleaseOutside = this.hit.onRelease = function()
      {
         this._parent._parent.engaged = false;
      };
      this.hit.onRollOver = function()
      {
         _root.useArrow();
      };
      this.hit.onRollOut = function()
      {
         _root.pointer.gotoAndStop("arrow");
      };
   }
   function enter()
   {
      if(this._parent.engaged && !this._parent.won)
      {
         this.disx = _root._xmouse - this._x;
         this.disy = _root._ymouse - this._y;
         this.radians = Math.atan2(this.disy,this.disx);
         this.degrees = 360 * this.radians / 6.283185307179586;
         this._rotation = this.degrees - 270;
         this._parent.setRotation(this._rotation);
      }
   }
}
