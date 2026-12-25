class Magnet extends Entity
{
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
      else if(_loc2_ > char.maxVSpeed)
      {
         return false;
      }
      char.currentHit = Entity.CurHit = this;
      return true;
   }
   function doSlide()
   {
      this._y += Magnet.SLIDE_SPEED;
      if(this._y > Magnet.MAX_Y)
      {
         this._y = Magnet.MAX_Y;
         if(Magnet.CharTalk == false)
         {
            Magnet.CharTalk = true;
            _root.manualSay(Entity.Char, "I've got to find another\nway to the top of the\nrefrigerator!");
         }
      }
      Entity.Char._y = this._y;
   }
   function endSlide()
   {
      delete this.onEnterFrame;
   }
}
