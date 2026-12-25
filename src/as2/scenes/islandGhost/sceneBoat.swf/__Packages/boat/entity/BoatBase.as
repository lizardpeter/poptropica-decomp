class boat.entity.BoatBase extends entity.MapEntity
{
   static var LEFT = 0;
   static var RIGHT = 1;
   static var FRONT = 2;
   static var REAR = 3;
   var REVERSE_ACCELERATION = -0.5;
   var MIN_TURNING_VELOCITY = 1.5;
   var COLLISION_DECELERATION = 0.85;
   var COLLISION_SPEED = 2;
   function BoatBase(container, x, y, asset) /*: 7 4 5 3 6 */
   {
      super(container, x, y, asset);
      this._mover = new physics.Mover();
      this._mover.__set__rotationFriction(0.9);
      this._mover.__set__friction(0.95);
      this._mover.__set__rotationAcceleration(0.2);
      this._mover.__set__acceleration(0.2);
      this._mover.__set__maxVelocity(3.8);
      this._mover.__set__x(x);
      this._mover.__set__y(y);
      this._target = new flash.geom.Point(0, 0);
      this._collisions = new Array(false, false, false, false);
      this.display(container);
   }
   function display(container)
   {
      if(container == undefined)
      {
         container = super.container;
      }
      var _loc2_ = super.display(container);
      return _loc2_;
   }
   function update()
   {
      this._mover.rotateToPosition(this._target.x, this._target.y);
      this._mover.applyFriction();
      this._mover.updatePosition();
      this.sync();
   }
   function accelerate()
   {
      this._mover.accelerateByRotation(this._mover.__get__acceleration());
   }
   function reverse()
   {
      this._mover.accelerateByRotation(this.REVERSE_ACCELERATION);
   }
   function checkCurrentCollision(point)
   {
      return this._collisions[point];
   }
   function checkTerrainHits(terrain)
   {
      this.localizeCollisionPoints();
      this._collisions = new Array(false, false, false, false);
      var _loc5_ = this._collisionPoints[boat.entity.BoatBase.LEFT];
      var _loc6_ = this._collisionPoints[boat.entity.BoatBase.RIGHT];
      var _loc4_ = this._collisionPoints[boat.entity.BoatBase.FRONT];
      var _loc3_ = this._collisionPoints[boat.entity.BoatBase.REAR];
      if(CollisionDetection.pointHitTest(terrain, _loc5_.x + super.__get__container()._x, _loc5_.y + super.__get__container()._y))
      {
         this._mover.applyFriction(this.COLLISION_DECELERATION);
         this._collisions[boat.entity.BoatBase.LEFT] = true;
      }
      if(CollisionDetection.pointHitTest(terrain, _loc6_.x + super.__get__container()._x, _loc6_.y + super.__get__container()._y))
      {
         this._mover.applyFriction(this.COLLISION_DECELERATION);
         this._collisions[boat.entity.BoatBase.RIGHT] = true;
      }
      if(CollisionDetection.pointHitTest(terrain, _loc4_.x + super.__get__container()._x, _loc4_.y + super.__get__container()._y))
      {
         this._mover.setVelocityByRotation(-this.COLLISION_SPEED);
         this._collisions[boat.entity.BoatBase.FRONT] = true;
      }
      if(CollisionDetection.pointHitTest(terrain, _loc3_.x + super.__get__container()._x, _loc3_.y + super.__get__container()._y))
      {
         this._mover.setVelocityByRotation(this.COLLISION_SPEED);
         this._collisions[boat.entity.BoatBase.REAR] = true;
      }
   }
   function sync()
   {
      super.__set__x(this._mover.x);
      super.__set__y(this._mover.y);
      super.__get__clip()._rotation = this._mover.rotation;
   }
   function removeClip(clip)
   {
      clip.removeMovieClip();
   }
   function localizeCollisionPoints()
   {
      this._collisionPoints = new Array();
      this._collisionPoints[boat.entity.BoatBase.LEFT] = new flash.geom.Point(-15, 0);
      this._collisionPoints[boat.entity.BoatBase.RIGHT] = new flash.geom.Point(15, 0);
      this._collisionPoints[boat.entity.BoatBase.FRONT] = new flash.geom.Point(0, -30);
      this._collisionPoints[boat.entity.BoatBase.REAR] = new flash.geom.Point(0, 30);
      for(var _loc3_ = 0; _loc3_ < this._collisionPoints.length; _loc3_++)
      {
         super.__get__clip().localToGlobal(this._collisionPoints[_loc3_]);
         this._collisionPoints[_loc3_].x -= super.__get__container()._x + com.poptropica.models.PopModelConst.__get__gameplayX();
         this._collisionPoints[_loc3_].y -= super.__get__container()._y + com.poptropica.models.PopModelConst.__get__gameplayY();
      }
   }
   function set x(x)
   {
      super.__set__x(x);
      this._mover.__set__x(x);
   }
   function set y(y)
   {
      super.__set__y(y);
      this._mover.__set__y(y);
   }
   function set rotation(rotation)
   {
      super.__get__clip()._rotation = rotation;
      this._mover.__set__rotation(rotation);
   }
   function get mover()
   {
      return this._mover;
   }
}
