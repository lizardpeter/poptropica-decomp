class Magnet extends Entity
{
   var _width;
   var _x;
   var _y;
   var hittable;
   var onEnterFrame;
   static var CharTalk = false;
   static var SLIDE_SPEED = 4;
   static var MAX_Y = 1520;
   function Magnet()
   {
      super();
   }
   function init()
   {
      this.hittable = true;
   }
   function doHit(char)
   {
      if(Entity.Char.vSpeed < 0)
      {
         return false;
      }
      var _loc4_ = char._x - (this._x + this._width / 2);
      if(Math.abs(_loc4_) > this._width / 2)
      {
         return false;
      }
      var _loc2_ = char._y - this._y;
      if(_loc2_ < 0)
      {
         return false;
      }
      if(_loc2_ > char.maxVSpeed)
      {
         return false;
      }
      char.currentHit = Entity.CurHit = this;
      return true;
   }
   function doSlide()
   {
      this._y += SLIDE_SPEED;
      if(this._y > MAX_Y)
      {
         this._y = MAX_Y;
         if(CharTalk == false)
         {
            CharTalk = true;
            _root.manualSay(Entity.Char,"I\'ve got to find another\nway to the top of the\nrefrigerator!");
         }
      }
      Entity.Char._y = this._y;
   }
   function endSlide()
   {
      delete this.onEnterFrame;
   }
}
