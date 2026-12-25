class ForeObject extends MovieClip
{
   var init;
   var objType;
   var onEnterFrame;
   var sym;
   function ForeObject()
   {
      super();
      this.onEnterFrame = this.foreInit;
   }
   function foreInit()
   {
      delete this.onEnterFrame;
      if(this._parent == SledGame.CurGame)
      {
         this.init();
         return undefined;
      }
      var _loc2_ = SledGame.CurGame.makeHighObj(this.sym,this.objType);
      _loc2_._x = this._x + this._parent._x;
      _loc2_._y = this._y + this._parent._y;
      _loc2_.vx = _loc2_.vy = 0;
      this.swapDepths(1);
      this.removeMovieClip();
   }
}
