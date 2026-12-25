class boat.BoatManager extends entity.EntityManager
{
   var _light;
   var _player;
   var dispatchEvent;
   var _paused = false;
   var _playerInAutoPilot = false;
   var _accelerate = false;
   var _lightMode = false;
   function BoatManager(container, base)
   {
      super(container,base);
   }
   function getPlayer()
   {
      return this._player;
   }
   function create(x, y, rotation)
   {
      if(x == undefined || y == undefined)
      {
         x = 740;
         y = 1050;
         rotation = 0;
      }
      this._player = new boat.entity.Boat(super.container,x,y,"boat");
      this._player.rotation = rotation;
      this._player.addEventListener("ReachedTarget",Delegate.create(this,this.reachedTargetEvent));
      return this._player;
   }
   function createLight(x, y)
   {
      this._lightMode = true;
      if(x == undefined || y == undefined)
      {
         x = 740;
         y = 1050;
      }
      this._light = new boat.entity.LightBeam(super.container,x,y,"lightbeam");
      return this._light;
   }
   function update()
   {
      if(this._lightMode)
      {
         this._light.target.x = super.container._xmouse;
         this._light.target.y = super.container._ymouse;
         this._light.update();
      }
      else
      {
         if(this._accelerate || this._playerInAutoPilot)
         {
            this._player.accelerate();
         }
         this._player.update();
      }
   }
   function checkTerrainHits(terrain)
   {
      this._player.checkTerrainHits(terrain);
   }
   function pressEvent()
   {
      this._accelerate = true;
      this._playerInAutoPilot = false;
      this._player.endAutoPilot();
   }
   function releaseEvent()
   {
      this._accelerate = false;
   }
   function movePlayerToPosition(position, mapEntity)
   {
      this._playerInAutoPilot = true;
      this._player.moveToTarget(position,mapEntity);
   }
   function reachedTargetEvent(e)
   {
      this._playerInAutoPilot = false;
      this.dispatchEvent({type:"PlayerReachedLocation",x:e.x,y:e.y,entity:e.entity});
   }
}
