class SnowBully extends ForeObject
{
   static var lastBully = 1;
   function SnowBully()
   {
      super();
      this.sym = "SnowBully";
      this.objType = SledGame.SCENERY;
      this.hittable = false;
   }
   function init()
   {
      this.timer = 20 * Math.random();
      SnowBully.lastBully = (SnowBully.lastBully + Math.floor(3 * Math.random())) % 4 + 1;
      var _loc2_ = "scenes/islandWimpy/assets/SnowballThrower" + SnowBully.lastBully + ".swf";
      this.char.loadMovie(_loc2_);
      this._visible = false;
      this.onEnterFrame = this.waitLoad;
   }
   function waitLoad()
   {
      if(this.char._framesloaded == this.char._totalframes)
      {
         this._visible = true;
         delete this.onEnterFrame;
         this.char.avatar.gotoAndPlay(Math.floor(this.char.avatar._totalframes * Math.random()) + 1);
      }
   }
   function throwSnowball(x, y) /*: 5 4 3 */
   {
      var _loc2_ = SledGame.CurGame.makeHighObj("Snowball", SledGame.OBSTACLE);
      _loc2_._x = this._x + x;
      _loc2_._y = this._y + y;
      _loc2_.vx = -16;
      _loc2_.vy = -16;
      _loc2_.falling = true;
   }
}
