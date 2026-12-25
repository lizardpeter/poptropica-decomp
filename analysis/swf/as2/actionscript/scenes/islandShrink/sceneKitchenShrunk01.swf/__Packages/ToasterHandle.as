class ToasterHandle extends Entity
{
   var _width;
   var _x;
   var _y;
   var hittable;
   var max_y;
   var min_y;
   var onEnterFrame;
   var timer;
   var vy;
   static var WAIT_TIME = 100;
   static var DEL_Y = 80;
   function ToasterHandle()
   {
      super();
      this.hittable = true;
   }
   function init()
   {
      super.init();
      this.timer = this.vy = 0;
      this.min_y = this._y;
      this.max_y = this._y + DEL_Y;
   }
   function doHit(char)
   {
      var _loc5_ = char._x - (this._x + this._width / 2);
      if(Math.abs(_loc5_) > this._width / 2)
      {
         return false;
      }
      var _loc4_ = char._y - this._y;
      if(_loc4_ < 0 || _loc4_ > char.maxVSpeed)
      {
         return false;
      }
      if(char.currentHit != this)
      {
         if(char.vSpeed < 0)
         {
            return false;
         }
         char.currentHit = Entity.CurHit = this;
         this.vy += char.vSpeed / 4;
         if(this.onEnterFrame == null && !Entity.CurScene.grape.isHeld)
         {
            _root.manualSay(char,"I don\'t have enough weight\nto push the handle down.");
         }
      }
      if(this.onEnterFrame == null)
      {
         this.onEnterFrame = this.doMove;
      }
      char._y = this._y;
      return true;
   }
   function doMove()
   {
      var _loc2_ = -1.2;
      if(Entity.CurHit == this)
      {
         _loc2_ += 0.5;
         if(Entity.CurScene.grape.isHeld || Entity.CurScene.grape.curHit == this)
         {
            _loc2_ += 1;
         }
      }
      this.vy += _loc2_;
      this._y += this.vy;
      if(this._y <= this.min_y)
      {
         this._y = this.min_y;
         this.vy = 0;
         delete this.onEnterFrame;
         return undefined;
      }
      if(this._y >= this.max_y)
      {
         this._y = this.max_y;
         this.vy = 0;
         if(Entity.CurScene.plug.isPlugged == true)
         {
            Entity.CurScene.heat.turnOn();
            this.onEnterFrame = this.doWait;
            return undefined;
         }
      }
      if(Entity.CurHit == this)
      {
         Entity.Char._y = this._y;
      }
   }
   function doWait()
   {
      if(this.timer++ >= WAIT_TIME)
      {
         if(Entity.CurHit == this)
         {
            Entity.CurScene.grape.doDrop();
         }
         this.timer = 0;
         Entity.CurScene.heat.turnOff();
         this.onEnterFrame = this.doPop;
      }
   }
   function doPop()
   {
      this.vy -= 8;
      this._y += this.vy;
      if(Entity.CurHit == this)
      {
         Entity.Char.vSpeed = this.vy;
         Entity.Char._y = this._y;
      }
      if(this._y <= this.min_y)
      {
         this._y = this.min_y;
         this.vy = 0;
         delete this.onEnterFrame;
      }
   }
}
