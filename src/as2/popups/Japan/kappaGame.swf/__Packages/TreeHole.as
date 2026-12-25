class TreeHole extends HoleBase
{
   var _beesDx = 0;
   var _beesDy = 0;
   function TreeHole(a)
   {
      super(a);
   }
   function init()
   {
      trace("[TreeHole] init");
      this._nest = this.__get__asset().mcNest;
      this._bees = this.__get__asset().mcBees;
      this._holeHit = this.__get__asset().mcHoleHit;
      var _loc2_ = this.__get__asset().btnFire;
      _loc2_.hole = this;
      _loc2_.onRelease = function()
      {
         trace("onRElease");
         this.hole.fire();
      };
      _loc2_.onRollOver = function()
      {
         this.hole.rollOverNest();
      };
      _loc2_.onRollOut = function()
      {
         this.hole.rollOutNest();
      };
      this.__get__asset().onEnterFrame = function()
      {
         this.hole.step();
      };
   }
   function rollOverNest()
   {
      var _loc2_ = new flash.filters.GlowFilter(16777028, 0.8, 6, 6, 10, 3, false);
      this._nest.filters = [_loc2_];
   }
   function rollOutNest()
   {
      this._nest.filters = [];
   }
   function step()
   {
      var _loc4_ = new flash.geom.Point(_root._xmouse, _root._ymouse);
      var _loc3_ = new flash.geom.Point(this._nest._x, this._nest._y);
      var _loc6_ = flash.geom.Point.distance(_loc4_, _loc3_);
      var _loc5_ = this.__get__asset().btnFire._width / 2;
      if(_loc6_ < _loc5_)
      {
         this._nest._rotation = geometry.Geometry.getDegrees(_loc4_, _loc3_);
      }
      this._bees._x += this._beesDx;
      this._bees._y += this._beesDy;
      if(!this.__get__blocked())
      {
         if(flash.geom.Point.distance(new flash.geom.Point(this._bees._x, this._bees._y), new flash.geom.Point(this._holeHit._x, this._holeHit._y)) < 50)
         {
            this._beesDx = 0;
            this._beesDy = 0;
            this._bees._x = this._holeHit._x;
            this._bees._y = this._holeHit._y;
            this.__set__blocked(true);
         }
      }
   }
   function fire()
   {
      trace("[TreeHole] fire");
      if(!this.__get__blocked())
      {
         _loc3_ = new flash.geom.Point(-50, 0);
         this._nest.localToGlobal(_loc3_);
         this.__get__asset().globalToLocal(_loc3_);
         this._bees._x = _loc3_.x;
         this._bees._y = _loc3_.y;
         _loc4_ = new flash.geom.Point(_root._xmouse - this._nest._x, _root._ymouse - this._nest._y);
         _loc4_.normalize(20);
         this._beesDx = _loc4_.x;
         this._beesDy = _loc4_.y;
      }
   }
}
