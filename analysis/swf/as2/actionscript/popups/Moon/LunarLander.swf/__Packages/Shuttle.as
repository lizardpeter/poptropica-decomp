class Shuttle extends MovieClip
{
   var door;
   var dx;
   var lander;
   var onEnterFrame;
   var vx;
   function Shuttle()
   {
      super();
      this.lander = this._parent.lander;
      this.dx = this.lander._x - this._x;
      this.door._rotation = -90;
   }
   function doStart()
   {
      this.onEnterFrame = this.doMove;
   }
   function doMove()
   {
      var _loc2_ = this._parent.beam._x - this.lander._x;
      if(_loc2_ <= 1)
      {
         this._parent.beam.doPulse();
         this.onEnterFrame = this.doOpen;
         return undefined;
      }
      var _loc3_ = 8;
      if(_loc2_ < 40)
      {
         _loc3_ = _loc2_ * 8 / 40;
      }
      this._x += _loc3_;
      this.lander._x = this._x + this.dx;
   }
   function doOpen()
   {
      this.door._rotation += 2;
      if(this.door._rotation >= 0)
      {
         this.door._rotation = 0;
         this.onEnterFrame = this.doLower;
      }
   }
   function doLower()
   {
      this.lander._y += 2;
      if(this.lander._y - this._y > 210)
      {
         this._parent.introDone();
         this.vx = 0;
         this.onEnterFrame = this.doLeave;
      }
   }
   function doLeave()
   {
      this.vx += 1;
      if(this.vx > 20)
      {
         this.vx = 20;
      }
      this._x += this.vx;
      if(this._x >= 800)
      {
         this._visible = false;
         delete this.onEnterFrame;
      }
   }
}
