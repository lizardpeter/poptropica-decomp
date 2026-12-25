class Buffalo extends MovieClip
{
   var actor;
   var doneFunc;
   var onEnterFrame;
   var plat;
   var scareFunc;
   var vx;
   var vy;
   function Buffalo()
   {
      super();
   }
   function doStart(p, a)
   {
      this.plat = p;
      this.actor = a;
      this.vx = -12;
      this.vy = 0;
      this.onEnterFrame = this.doMove;
   }
   function doMove()
   {
      this._x += this.vx;
      this._y += this.vy;
      this.vy += 1.5;
      if(this.vy > 0)
      {
         if(!this.testPlat())
         {
         }
      }
      var _loc3_ = this.actor.getNpc();
      var _loc2_ = this._x - _loc3_._x;
      if(_loc2_ > 0)
      {
         if(_loc2_ < 130 && this.scareFunc != null)
         {
            this.actor.jump();
            this.scareFunc();
            this.scareFunc = null;
         }
      }
   }
   function update()
   {
      if(this._x < (- this._width) / 2)
      {
         this.doneFunc();
         this.doneFunc = null;
      }
   }
   function testPlat()
   {
      var _loc2_ = this._y - this.plat._y;
      if(_loc2_ < 0)
      {
         return false;
      }
      this._y = this.plat._y;
      this.vy = 0;
      return true;
   }
}
