class Snowball extends MovieClip
{
   var vx;
   function Snowball()
   {
      super();
   }
   function testHit(mc)
   {
      if(this.hitTest(mc) == false)
      {
         return false;
      }
      var _loc4_ = SledGame.CurGame;
      mc.vx += this.vx / 4;
      mc.char.action("stomp");
      var _loc2_;
      var _loc3_ = 0;
      while(_loc3_ < 6)
      {
         _loc2_ = _loc4_.makeHighObj("Piff",SledGame.SCENERY);
         _loc2_._x = this._x - 8 + 16 * Math.random();
         _loc2_._y = this._y - 8 + 16 * Math.random();
         _loc2_.falling = true;
         _loc2_.vx = -2 + 4 * Math.random();
         _loc2_.vy = -2 + 4 * Math.random();
         _loc3_ = _loc3_ + 1;
      }
      this.removeMovieClip();
      return true;
   }
}
