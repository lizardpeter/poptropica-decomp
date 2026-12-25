class Gopher extends Entity
{
   var _width;
   var _x;
   var _y;
   var attachMovie;
   var body;
   var dely;
   var down_y;
   var getNextHighestDepth;
   var goalAngle;
   var head;
   var nose;
   var onEnterFrame;
   var paws;
   var removeMovieClip;
   var t;
   var up_y;
   var vx;
   var vy;
   function Gopher()
   {
      super();
   }
   function init()
   {
      this.nose = this.head.nose;
      this.nose.x0 = this.nose._x;
      this.t = -60 + 120 * Math.random();
      this.up_y = this.body._y;
      this.down_y = this.body._y + 100;
      this.dely = this.head._y - this.body._y;
      this.body._y = this.down_y;
      this.head._y = this.down_y + this.dely;
      this.paws._visible = false;
      this.onEnterFrame = this.waitPop;
   }
   function waitPop()
   {
      if(++this.t >= 60)
      {
         this.t = 0;
         this.onEnterFrame = this.rumble;
      }
   }
   function rumble()
   {
      var _loc3_;
      var _loc2_;
      if(++this.t >= 30)
      {
         this.t = 0;
         this.paws._visible = true;
         this.onEnterFrame = this.popUp;
      }
      else if(this.t % 3 == 0)
      {
         _loc3_ = this.getNextHighestDepth();
         _loc2_ = this.attachMovie("Dirt","d" + _loc3_,_loc3_);
         _loc2_._x = this._width * (-0.2 + 0.4 * Math.random());
         _loc2_._y = -12 - 10 * Math.random();
         _loc2_.onEnterFrame = this.doDirt;
         _loc2_.vx = -4 + 8 * Math.random();
         _loc2_.vy = -3 - 3 * Math.random();
         _loc2_._rotation = 360 * Math.random();
         _loc2_._xscale = 80 + 30 * Math.random();
         _loc2_._yscale = 80 + 30 * Math.random();
      }
   }
   function doDirt()
   {
      this._x += this.vx;
      this._y += this.vy;
      this.vy += 0.5;
      if(this._y >= 20)
      {
         this.removeMovieClip();
      }
   }
   function popUp()
   {
      this.body._y += (this.up_y - this.body._y) / 4;
      this.head._y = this.body._y + this.dely;
      if(Math.abs(this.body._y - this.up_y) < 1)
      {
         this.goalAngle = -20 + 40 * Math.random();
         this.t = 0;
         this.onEnterFrame = this.shakeHead;
      }
   }
   function shakeHead()
   {
      var _loc2_ = this.goalAngle - this.head._rotation;
      if(Math.abs(_loc2_) > 1)
      {
         this.head._rotation += _loc2_ / 8;
      }
      else if(this.t < 12.566370614359172)
      {
         this.nose._x = this.nose.x0 + 1.5 * Math.sin(this.t);
         this.t += 0.5;
      }
      else
      {
         this.t = 0;
         this.paws._visible = false;
         this.onEnterFrame = this.popDown;
      }
   }
   function popDown()
   {
      this.body._y += (this.down_y - this.body._y) / 4;
      this.head._y = this.body._y + this.dely;
      if(Math.abs(this.body._y - this.down_y) < 1)
      {
         this.t = 0;
         this.onEnterFrame = this.waitPop;
      }
   }
   function doHit(p)
   {
      var _loc4_ = p._y - this._y;
      if(_loc4_ > 90 + p.radius)
      {
         return null;
      }
      var _loc2_ = p._x - this._x;
      if(Math.abs(_loc2_) < 1)
      {
         _loc2_ = 1;
      }
      if(this.onEnterFrame == this.popUp)
      {
         if(Math.abs(_loc2_) < 0.5 * this.body._width + p.radius)
         {
            return {fx:20 / _loc2_,fy:-5};
         }
      }
      else if(this.onEnterFrame == this.shakeHead)
      {
         return {fx:20 / _loc2_,fy:0};
      }
   }
}
