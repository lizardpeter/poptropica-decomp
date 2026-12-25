class entity.VehicleBase extends entity.MapEntity
{
   var accelerating = false;
   static var LEFT = 0;
   static var RIGHT = 1;
   static var FRONT = 2;
   static var REAR = 3;
   static var LEFT_FRONT = 4;
   static var RIGHT_FRONT = 5;
   static var LEFT_REAR = 6;
   static var RIGHT_REAR = 7;
   var REVERSE_ACCELERATION = -0.5;
   var MIN_TURNING_VELOCITY = 1.5;
   var COLLISION_DECELERATION = 0.75;
   var COLLISION_SPEED = 4;
   var SIDE_IMPACT = 2;
   function VehicleBase(container, x, y, asset) /*: 6 4 5 3 2 */
   {
      super(container, x, y, asset);
   }
   function init()
   {
      this._target = new flash.geom.Point(0, 0);
      this._collisions = new Array(false, false, false, false);
      this._collisionPoints = new Array();
      this.LEFT_POINT = new flash.geom.Point(-20, 0);
      this.RIGHT_POINT = new flash.geom.Point(20, 0);
      this.FRONT_POINT = new flash.geom.Point(0, -30);
      this.REAR_POINT = new flash.geom.Point(0, 40);
      this.LEFT_FRONT_POINT = new flash.geom.Point(-25, -10);
      this.RIGHT_FRONT_POINT = new flash.geom.Point(25, -10);
      this.LEFT_REAR_POINT = new flash.geom.Point(-25, 30);
      this.RIGHT_REAR_POINT = new flash.geom.Point(25, 30);
      this.display();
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
   }
   function accelerate()
   {
      this._mover.accelerateByRotation(this._mover.__get__acceleration());
      this.accelerating = true;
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
      this._collisions[entity.VehicleBase.LEFT] = false;
      this._collisions[entity.VehicleBase.RIGHT] = false;
      this._collisions[entity.VehicleBase.FRONT] = false;
      this._collisions[entity.VehicleBase.REAR] = false;
      var _loc4_ = this._collisionPoints[entity.VehicleBase.LEFT];
      var _loc5_ = this._collisionPoints[entity.VehicleBase.RIGHT];
      var _loc3_ = this._collisionPoints[entity.VehicleBase.FRONT];
      var _loc2_ = this._collisionPoints[entity.VehicleBase.REAR];
      if(CollisionDetection.pointHitTest(terrain, _loc4_.x, _loc4_.y))
      {
         this._mover.applyFriction(this.COLLISION_DECELERATION);
         this._mover.__set__rotation(this._mover.__get__rotation() + this.SIDE_IMPACT);
         this._collisions[entity.VehicleBase.LEFT] = true;
      }
      if(CollisionDetection.pointHitTest(terrain, _loc5_.x, _loc5_.y))
      {
         this._mover.applyFriction(this.COLLISION_DECELERATION);
         this._mover.__set__rotation(this._mover.__get__rotation() - this.SIDE_IMPACT);
         this._collisions[entity.VehicleBase.RIGHT] = true;
      }
      if(CollisionDetection.pointHitTest(terrain, _loc3_.x, _loc3_.y))
      {
         this._mover.setVelocityByRotation(-this.COLLISION_SPEED);
         this._collisions[entity.VehicleBase.FRONT] = true;
      }
      if(CollisionDetection.pointHitTest(terrain, _loc2_.x, _loc2_.y))
      {
         this._mover.setVelocityByRotation(this.COLLISION_SPEED);
         this._collisions[entity.VehicleBase.REAR] = true;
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
      this._collisionPoints[entity.VehicleBase.LEFT] = this.LEFT_POINT.clone();
      this._collisionPoints[entity.VehicleBase.RIGHT] = this.RIGHT_POINT.clone();
      this._collisionPoints[entity.VehicleBase.FRONT] = this.FRONT_POINT.clone();
      this._collisionPoints[entity.VehicleBase.REAR] = this.REAR_POINT.clone();
      this._collisionPoints[entity.VehicleBase.LEFT_FRONT] = this.LEFT_FRONT_POINT.clone();
      this._collisionPoints[entity.VehicleBase.RIGHT_FRONT] = this.RIGHT_FRONT_POINT.clone();
      this._collisionPoints[entity.VehicleBase.LEFT_REAR] = this.LEFT_REAR_POINT.clone();
      this._collisionPoints[entity.VehicleBase.RIGHT_REAR] = this.RIGHT_REAR_POINT.clone();
      for(var _loc3_ = 0; _loc3_ < this._collisionPoints.length; _loc3_++)
      {
         super.__get__clip().localToGlobal(this._collisionPoints[_loc3_]);
         this._collisionPoints[_loc3_].x -= com.poptropica.models.PopModelConst.gameplayX;
         this._collisionPoints[_loc3_].y -= com.poptropica.models.PopModelConst.gameplayY;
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
   function set mover(mover)
   {
      this._mover = mover;
   }
}
