class Gravity
{
   var _rotation;
   var _x;
   var _y;
   static var _cnt = -16000;
   function Gravity(wObject, $vars)
   {
      _cnt++;
      var _loc4_ = "grw" + _cnt;
      var gGround = this.getGround(wObject);
      var _loc2_ = 1.5;
      var speedx = 0;
      var speedy = 0;
      var fallY = _loc2_ * $vars._weight;
      var sign;
      var _loc3_ = random(2);
      if(_loc3_ == 0)
      {
         sign = -1;
      }
      else
      {
         sign = 1;
      }
      wObject.onEnterFrame = function()
      {
         speedy += fallY;
         this._x += speedx / 5;
         this._y += speedy / 5;
         if($vars._rot)
         {
            this._rotation += sign * 10 + speedy / 75;
         }
         if(this._y > gGround + 5)
         {
            this._y = gGround + 5;
            if($vars._divergeCnst)
            {
               speedx = speedy / 10 * sign;
            }
            speedy *= - $vars._bounceIndex;
         }
         if(this._y == wObject.lastY && this._y > gGround + 4)
         {
            delete wObject.onEnterFrame;
         }
         wObject.lastY = this._y;
      };
   }
   static function pull(wObject, $vars)
   {
      return new Gravity(wObject,$vars);
   }
   function getGround(wObject)
   {
      var _loc1_ = 460 - wObject._height - Math.round(Math.random() * 5);
      return _loc1_;
   }
}
