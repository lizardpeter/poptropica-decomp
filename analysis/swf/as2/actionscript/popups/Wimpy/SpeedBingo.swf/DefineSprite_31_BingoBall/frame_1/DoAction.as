var ballSpeed = 100;
var ballArr = this._parent._parent.activeBalls;
var bounceLev = -5;
onEnterFrame = function()
{
   if(this._y < 0)
   {
      this._y += 3;
   }
   else
   {
      this._y = bounceLev;
      bounceLev >= 0 ? (bounceLev = 0) : (bounceLev += 5);
   }
   this._x += (1000 - this._x) / (ballSpeed + 30);
   this._rotation += (1000 - this._x) / ballSpeed;
   if(this._x > 120 && this._x < 200)
   {
      ballSpeed += 10;
   }
   var _loc3_;
   var _loc2_ = 0;
   while(_loc2_ < ballArr.length)
   {
      ballArr[_loc2_] !== this ? null : (_loc3_ = _loc2_);
      _loc2_ = _loc2_ + 1;
   }
   var _loc4_;
   if(ballArr[_loc3_ - 1])
   {
      _loc4_ = ballArr[_loc3_ - 1]._x - this._x;
      if(_loc4_ <= 58)
      {
         ballArr[_loc3_ - 1]._x = this._x + 58;
         ballArr[_loc3_ - 1].ballSpeed -= 50;
         this.ballSpeed += 50;
      }
   }
   if(this._x > 700)
   {
      delete onEnterFrame;
      this._parent._parent.removeFirstBall();
      this.removeMovieClip();
   }
};
