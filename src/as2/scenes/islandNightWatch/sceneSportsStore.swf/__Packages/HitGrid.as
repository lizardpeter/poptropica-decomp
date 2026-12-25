class HitGrid
{
   static var RAD_PER_DEG = 0.017453292519943295;
   static var DEG_PER_RAD = 57.29577951308232;
   function HitGrid()
   {
      this.hits = [];
      this.objs = [];
   }
   function init(sc)
   {
      this.scene = sc;
      this.baseGround = this.scene.baseGround;
      this.initHits(sc);
   }
   function update()
   {
      var _loc2_ = undefined;
      var _loc5_ = undefined;
      for(var _loc4_ = this.objs.length - 1; _loc4_ >= 0; _loc4_--)
      {
         _loc2_ = this.objs[_loc4_];
         _loc2_.update();
         for(_loc3_ = this.hits.length - 1; _loc3_ >= 0; _loc3_--)
         {
            _loc5_ = this.hits[_loc3_];
            if(this.testHit(_loc2_, _loc5_))
            {
               _loc2_.vy *= 0.8;
               _loc2_.vx *= 0.8;
               if(Math.abs(_loc2_.vx) <= 1 && Math.abs(_loc2_.vy) <= 1)
               {
                  _loc2_.vx = _loc2_.vy = 0;
                  this.objs[_loc4_] = this.objs[this.objs.length - 1];
                  this.objs.pop();
               }
            }
         }
         if(_loc2_.vy > 0 && _loc2_._y + _loc2_.radius > this.baseGround)
         {
            _loc2_.bounce(0, -1, this.baseGround - _loc2_._y, -_loc2_.vy);
            _loc2_.vy *= 0.8;
            _loc2_.vx *= 0.8;
            if(Math.abs(_loc2_.vx) <= 1 && Math.abs(_loc2_.vy) <= 1)
            {
               _loc2_.vx = _loc2_.vy = 0;
               this.objs[_loc4_] = this.objs[this.objs.length - 1];
               this.objs.pop();
            }
         }
      }
   }
   function testHit(obj, h)
   {
      var _loc6_ = obj._x - h._x;
      var _loc5_ = obj._y - h._y;
      var _loc7_ = _loc6_ * h.dx + _loc5_ * h.dy;
      if(Math.abs(_loc7_) > h.radius)
      {
         return false;
      }
      var _loc2_ = _loc6_ * h.dy - _loc5_ * h.dx;
      if(Math.abs(_loc2_) > obj.radius)
      {
         return false;
      }
      var _loc3_ = obj.vx * h.dy - obj.vy * h.dx;
      if(h.isWall)
      {
         if(_loc2_ < 0 && _loc3_ < 0 || _loc2_ > 0 && _loc3_ > 0)
         {
            return false;
         }
         obj.bounce(h.dy, -h.dx, _loc2_, _loc3_);
      }
      else
      {
         if(_loc2_ < 0 || _loc3_ > 0)
         {
            return false;
         }
         obj.bounce(h.dy, -h.dx, _loc2_, _loc3_);
      }
      return true;
   }
   function getObjects()
   {
      return this.objs;
   }
   function addHit(h)
   {
      var _loc3_ = h._rotation * HitGrid.RAD_PER_DEG;
      if(h.funcName == "platformHit")
      {
         h.dx = Math.cos(_loc3_);
         h.dy = Math.sin(_loc3_);
      }
      else if(h.funcName == "wallHit")
      {
         h.isWall = true;
         h.dx = Math.sin(_loc3_);
         h.dy = -Math.cos(_loc3_);
      }
      else
      {
         return;
      }
      h.radius = Math.sqrt(h._width * h._width + h._height * h._height) / 2;
      this.hits.push(h);
   }
   function removeHit(h)
   {
      for(var _loc2_ = this.hits.length - 1; _loc2_ >= 0; _loc2_--)
      {
         if(this.hits[_loc2_] == h)
         {
            this.hits[_loc2_] = this.hits[this.hits.length - 1];
            this.hits.pop();
            return;
         }
      }
   }
   function initHits(scene)
   {
      var _loc2_ = undefined;
      for(var _loc4_ in scene)
      {
         _loc2_ = scene[_loc4_];
         if(typeof _loc2_ != "movieclip" || _loc2_.id != "hit")
         {
            continue;
         }
         this.addHit(_loc2_);
      }
   }
   function addObj(obj)
   {
      this.objs.push(obj);
   }
   function removeObj(obj)
   {
      for(var _loc2_ = this.objs.length - 1; _loc2_ >= 0; _loc2_--)
      {
         if(this.objs[_loc2_] == obj)
         {
            this.objs[_loc2_] = this.objs[this.objs.length - 1];
            this.objs.pop();
            return;
         }
      }
   }
}
