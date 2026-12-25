class boat.entity.BoatBase extends entity.MapEntity
{
   var _collisionPoints;
   var _collisions;
   var _mover;
   var _target;
   static var LEFT = 0;
   static var RIGHT = 1;
   static var FRONT = 2;
   static var REAR = 3;
   var REVERSE_ACCELERATION = -0.5;
   var MIN_TURNING_VELOCITY = 1.5;
   var COLLISION_DECELERATION = 0.85;
   var COLLISION_SPEED = 2;
   function BoatBase(container, x, y, asset)
   {
      super(container,x,y,asset);
      this._mover = new physics.Mover();
      this._mover.rotationFriction = 0.9;
      this._mover.friction = 0.95;
      this._mover.rotationAcceleration = 0.2;
      this._mover.acceleration = 0.2;
      this._mover.maxVelocity = 3.8;
      this._mover.x = x;
      this._mover.y = y;
      this._target = new flash.geom.Point(0,0);
      this._collisions = new Array(false,false,false,false);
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
      this._mover.rotateToPosition(this._target.x,this._target.y);
      this._mover.applyFriction();
      this._mover.updatePosition();
      this.sync();
   }
   function accelerate()
   {
      this._mover.accelerateByRotation(this._mover.acceleration);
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
      this._collisions = new Array(false,false,false,false);
      var _loc5_ = this._collisionPoints[LEFT];
      var _loc6_ = this._collisionPoints[RIGHT];
      var _loc4_ = this._collisionPoints[FRONT];
      var _loc3_ = this._collisionPoints[REAR];
      if(CollisionDetection.pointHitTest(terrain,_loc5_.x + super.container._x,_loc5_.y + super.container._y))
      {
         this._mover.applyFriction(this.COLLISION_DECELERATION);
         this._collisions[LEFT] = true;
      }
      if(CollisionDetection.pointHitTest(terrain,_loc6_.x + super.container._x,_loc6_.y + super.container._y))
      {
         this._mover.applyFriction(this.COLLISION_DECELERATION);
         this._collisions[RIGHT] = true;
      }
      if(CollisionDetection.pointHitTest(terrain,_loc4_.x + super.container._x,_loc4_.y + super.container._y))
      {
         this._mover.setVelocityByRotation(- this.COLLISION_SPEED);
         this._collisions[FRONT] = true;
      }
      if(CollisionDetection.pointHitTest(terrain,_loc3_.x + super.container._x,_loc3_.y + super.container._y))
      {
         this._mover.setVelocityByRotation(this.COLLISION_SPEED);
         this._collisions[REAR] = true;
      }
   }
   function sync()
   {
      super.x = this._mover.x;
      super.y = this._mover.y;
      super.clip._rotation = this._mover.rotation;
   }
   function removeClip(clip)
   {
      clip.removeMovieClip();
   }
   function localizeCollisionPoints()
   {
      this._collisionPoints = new Array();
      this._collisionPoints[LEFT] = new flash.geom.Point(-15,0);
      this._collisionPoints[RIGHT] = new flash.geom.Point(15,0);
      this._collisionPoints[FRONT] = new flash.geom.Point(0,-30);
      this._collisionPoints[REAR] = new flash.geom.Point(0,30);
      var _loc3_ = 0;
      while(_loc3_ < this._collisionPoints.length)
      {
         super.clip.localToGlobal(this._collisionPoints[_loc3_]);
         this._collisionPoints[_loc3_].x -= super.container._x + com.poptropica.models.PopModelConst.gameplayX;
         this._collisionPoints[_loc3_].y -= super.container._y + com.poptropica.models.PopModelConst.gameplayY;
         _loc3_ = _loc3_ + 1;
      }
   }
   function set x(x)
   {
      super.x = x;
      this._mover.x = x;
   }
   function set y(y)
   {
      super.y = y;
      this._mover.y = y;
   }
   function set rotation(rotation)
   {
      super.clip._rotation = rotation;
      this._mover.rotation = rotation;
   }
   function get mover()
   {
      return this._mover;
   }
}
