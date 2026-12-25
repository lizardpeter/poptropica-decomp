function setTvs()
{
   var _loc3_ = 0;
   var _loc2_;
   while(_loc3_ <= 7)
   {
      _loc2_ = this["tv" + _loc3_];
      _loc2_.cnt = 0;
      _loc2_.gotoAndStop(random(3) + 1);
      _loc2_.onEnterFrame = function()
      {
         this.cnt = this.cnt + 1;
         var _loc2_;
         if(this.cnt > 60)
         {
            _loc2_ = random(2);
            if(_loc2_ == 1)
            {
               this.gotoAndStop(random(3) + 1);
            }
            this.cnt = 0;
         }
      };
      _loc3_ = _loc3_ + 1;
   }
}
function spinBalls()
{
   var _loc3_ = 0;
   var _loc4_;
   var _loc2_;
   while(_loc3_ < 2)
   {
      _loc4_ = this["globe" + _loc3_].globe;
      _loc2_ = this["glow" + _loc3_];
      _loc2_._alpha = random(60) + 40;
      _loc2_.speed = _loc4_.speed = (random(5) + 3) / 10;
      if(random(2) == 1)
      {
         _loc2_.dir = _loc4_.dir = 1;
      }
      else
      {
         _loc2_.dir = _loc4_.dir = -1;
      }
      _loc3_ = _loc3_ + 1;
   }
}
function createLamp()
{
   glow = new flash.filters.GlowFilter(5720995,100,30,30,8,2,false,false);
   glow2 = new flash.filters.GlowFilter(9655484,50,40,40,2,2,true);
   blur = new flash.filters.BlurFilter(2,2,1);
   bmp0 = new flash.display.BitmapData(72,191,true);
   bmp1 = new flash.display.BitmapData(72,191,true);
   var _loc3_ = 0;
   var _loc4_;
   var _loc2_;
   while(_loc3_ < 2)
   {
      this["lava" + _loc3_].cont.attachMovie("gradient","gradient",99,{_x:100,_y:100,_visible:false});
      this["lava" + _loc3_].cont.createEmptyMovieClip("balls",10);
      this["lava" + _loc3_].cont.balls._visible = false;
      _loc4_ = 0;
      while(_loc4_ < numBalls)
      {
         _loc2_ = this["lava" + _loc3_].cont.balls.attachMovie("ball","b" + _loc4_,_loc4_,{_x:Math.random() * _w,_y:_h * Math.random()});
         _loc2_._xscale = _loc2_._yscale = Math.random() * 40 + 40;
         _loc2_.vx = 1 * (Math.random() - Math.random());
         _loc2_.speed = Math.random();
         if(_loc2_.speed >= 0.5)
         {
            _loc2_.dir = 1;
         }
         else
         {
            _loc2_.dir = -1;
         }
         _loc4_ = _loc4_ + 1;
      }
      this["lava" + _loc3_].cont.balls.filters = [glow];
      this["lava" + _loc3_].cont.attachBitmap(this["bmp" + _loc3_],2);
      _loc3_ = _loc3_ + 1;
   }
}
var counter = 0;
var numBalls = 6;
var _w = 72;
var _h = 191;
setTvs();
spinBalls();
createLamp();
this.onEnterFrame = function()
{
   counter++;
   var _loc2_ = 0;
   var _loc3_;
   while(_loc2_ < 2)
   {
      _loc3_ = numBalls;
      while(_loc3_ >= 0)
      {
         curBall = this["lava" + _loc2_].cont.balls["b" + _loc3_];
         curBall._x += curBall.vx;
         curBall._y += curBall.speed * curBall.dir;
         if(curBall._x < 0 || curBall._x > _w)
         {
            curBall.vx *= -1;
         }
         if(curBall._y < 0 || curBall._y > _h)
         {
            curBall.dir = - curBall.dir;
            curBall.speed = Math.random();
         }
         _loc3_ = _loc3_ - 1;
      }
      this["bmp" + _loc2_].fillRect(this["bmp" + _loc2_].rectangle,0);
      this["bmp" + _loc2_].draw(this["lava" + _loc2_].cont.balls);
      this["bmp" + _loc2_].threshold(this["bmp" + _loc2_],this["bmp" + _loc2_].rectangle,new flash.geom.Point(0,0),"<",5720995,0);
      this["bmp" + _loc2_].applyFilter(this["bmp" + _loc2_],this["bmp" + _loc2_].rectangle,new flash.geom.Point(0,0),glow2);
      this["bmp" + _loc2_].applyFilter(this["bmp" + _loc2_],this["bmp" + _loc2_].rectangle,new flash.geom.Point(0,0),blur);
      _loc2_ = _loc2_ + 1;
   }
   var _loc6_ = 0;
   var _loc4_;
   var _loc5_;
   while(_loc6_ < 2)
   {
      _loc4_ = this["globe" + _loc6_].globe;
      _loc5_ = this["glow" + _loc6_];
      if(Math.floor(_loc4_._rotation) == 0)
      {
         _loc5_.dir = _loc4_.dir = - _loc4_.dir;
         _loc5_.speed = _loc4_.speed = (random(5) + 3) / 10;
         _loc5_.alphaTo(random(40) + 40,1);
      }
      _loc5_._rotation += _loc5_.dir * _loc5_.speed;
      _loc4_._rotation += _loc4_.dir * _loc4_.speed;
      _loc6_ = _loc6_ + 1;
   }
};
