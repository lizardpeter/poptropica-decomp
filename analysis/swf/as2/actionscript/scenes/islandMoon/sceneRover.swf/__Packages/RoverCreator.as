class RoverCreator
{
   var _container;
   var fxBackgroundContainer;
   var fxContainer;
   function RoverCreator(container)
   {
      this._container = container;
   }
   function create(x, y)
   {
      if(x == undefined || y == undefined)
      {
         x = 3385;
         y = 3481;
      }
      var _loc2_ = new entity.Rover(this._container,x,y,"rover");
      _loc2_.mover = new physics.Mover();
      _loc2_.mover.rotationFriction = 0.9;
      _loc2_.mover.friction = 0.94;
      _loc2_.mover.rotationAcceleration = 0.5;
      _loc2_.mover.maxRotationVelocity = 3;
      _loc2_.mover.acceleration = 0.7;
      _loc2_.mover.maxVelocity = 12;
      _loc2_.mover.minVelocity = 0.2;
      _loc2_.mover.x = x;
      _loc2_.mover.y = y;
      _loc2_.rotation = -90;
      _loc2_.fx = this.fxContainer;
      _loc2_.fxBackground = this.fxBackgroundContainer;
      _loc2_.init();
      return _loc2_;
   }
}
