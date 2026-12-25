class HangingBlock extends MovieClip
{
   var onEnterFrame;
   var platform;
   var vx;
   var vy;
   var wall;
   var ymax;
   function HangingBlock()
   {
      super();
   }
   function init(p, w)
   {
      p.id = null;
      w.id = null;
      p._width = this._width;
      this.vx = this.vy = 0;
      this.platform = p;
      this.wall = w;
      this.ymax = this._parent.baseGround;
   }
   function doSwing()
   {
      this.platform._x = this._x;
      this.platform._y = this._y - this._height + 2;
   }
   function breakRope()
   {
      this.platform.id = "hit";
      this.wall.id = "hit";
      this.onEnterFrame = this.doFall;
   }
   function doFall()
   {
      this._x += this.vx;
      this._y += this.vy;
      this.vy += 1.5;
      if(this._y >= this.ymax)
      {
         this._y = this.ymax;
         delete this.onEnterFrame;
      }
      this.platform._x = this._x;
      this.platform._y = this._y - this._height + 2;
      this.wall._x = this._x;
      this.wall._y = this._y - this.wall._height / 2;
   }
}
