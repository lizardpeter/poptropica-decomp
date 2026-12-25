class topDown.entities.Entity
{
   var deleted;
   var geom;
   var hitRound;
   var inst;
   var theta;
   var visible;
   var x;
   var y;
   static var Ctrl;
   static var Scene;
   static var View;
   static var DEG_PER_RAD = 57.29577951308232;
   static var RAD_PER_DEG = 0.017453292519943295;
   function Entity(nx, ny, angle, g)
   {
      this.x = nx;
      this.y = ny;
      this.geom = g;
      this.theta = angle;
      this.hitRound = -1;
      this.visible = false;
   }
   function update()
   {
   }
   function doShow()
   {
      this.inst._visible = true;
      this.visible = true;
   }
   function doHide()
   {
      this.visible = false;
   }
   function translate(dx, dy)
   {
      this.x += dx;
      this.y += dy;
      this.geom.x = this.x;
      this.geom.y = this.y;
      if(this.inst != null)
      {
         this.inst._x = this.x;
         this.inst._y = this.y;
      }
   }
   function getGeom()
   {
      return this.geom;
   }
   function setGeom(g)
   {
      this.geom = g;
   }
   function setClip(mc)
   {
      this.inst = mc;
      this.inst._x = this.x;
      this.inst._y = this.y;
      this.inst._rotation = DEG_PER_RAD * this.theta;
   }
   function drawRect(base)
   {
      if(!(this.geom instanceof topDown.euclid.Rect))
      {
         return undefined;
      }
      var _loc3_ = topDown.euclid.Rect(this.geom);
      var _loc2_ = base.createEmptyMovieClip("follow" + Math.random(),base.getNextHighestDepth());
      _loc2_.beginFill(14483456,30);
      _loc2_.moveTo(- _loc3_.halfW,- _loc3_.halfH);
      _loc2_.lineTo(_loc3_.halfW,- _loc3_.halfH);
      _loc2_.lineTo(_loc3_.halfW,_loc3_.halfH);
      _loc2_.lineTo(- _loc3_.halfW,_loc3_.halfH);
      _loc2_.endFill();
      _loc2_._x = this.geom.x;
      _loc2_._y = this.geom.y;
      _loc2_._rotation = DEG_PER_RAD * this.theta;
      return _loc2_;
   }
   function kill()
   {
      this.deleted = true;
      delete this.geom;
      if(this.inst != null)
      {
         this.inst.removeMovieClip();
      }
   }
   function getClip()
   {
      return this.inst;
   }
}
