class RoverCreator
{
   function RoverCreator(container)
   {
      this._container = container;
   }
   function create(x, y) /*: 5 4 3 */
   {
      if(x == undefined || y == undefined)
      {
         x = 3385;
         y = 3481;
      }
      var _loc2_ = new entity.Rover(this._container, x, y, "rover");
      _loc2_.__set__mover(new physics.Mover());
      _loc2_.__get__mover().__set__rotationFriction(0.9);
      _loc2_.__get__mover().__set__friction(0.94);
      _loc2_.__get__mover().__set__rotationAcceleration(0.5);
      _loc2_.__get__mover().__set__maxRotationVelocity(3);
      _loc2_.__get__mover().__set__acceleration(0.7);
      _loc2_.__get__mover().__set__maxVelocity(12);
      _loc2_.__get__mover().__set__minVelocity(0.2);
      _loc2_.__get__mover().__set__x(x);
      _loc2_.__get__mover().__set__y(y);
      _loc2_.__set__rotation(-90);
      _loc2_.__set__fx(this.fxContainer);
      _loc2_.__set__fxBackground(this.fxBackgroundContainer);
      _loc2_.init();
      return _loc2_;
   }
}
