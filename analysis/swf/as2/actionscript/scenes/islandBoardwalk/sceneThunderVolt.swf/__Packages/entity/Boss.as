class entity.Boss extends entity.EnemyShip
{
   var health;
   var initHealth;
   var type;
   var _state = "enter";
   var _stateTimer = 0;
   var explosionMagnitude = 75;
   function Boss(container, x, y, asset)
   {
      super(container,x,y,asset);
      this.type = "boss";
   }
   function init()
   {
      super.init();
   }
   function display(container)
   {
      var _loc2_ = super.display(container);
      utils.ImageUtils.convertToBitmap(_loc2_.art);
      return _loc2_;
   }
   function update()
   {
      super.update();
      this.updateState();
   }
   function updateState()
   {
      this._stateTimer = this._stateTimer + 1;
   }
   function get condition()
   {
      return this.health / this.initHealth;
   }
   function get state()
   {
      return this._state;
   }
   function set state(state)
   {
      this._state = state;
   }
}
