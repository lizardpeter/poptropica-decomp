class RoverManager extends entity.EntityManager
{
   var _paused = false;
   var _playerInAutoPilot = false;
   var _accelerate = false;
   function RoverManager(container, base) /*: 4 3 2 */
   {
      super(container, base);
   }
   function getPlayer()
   {
      return this._player;
   }
   function add(entity, human)
   {
      super.add(entity);
      this._player = entity;
      this._player.addEventListener("ReachedTarget", Delegate.create(this, this.reachedTargetEvent));
   }
   function update()
   {
      if(this._accelerate || this._playerInAutoPilot)
      {
         this._player.accelerate();
      }
      else
      {
         this._player.accelerating = false;
      }
      this._player.update();
   }
   function checkTerrainHits(terrain)
   {
      this._player.checkTerrainHits(terrain);
   }
   function checkBumpHits(clip)
   {
      this._player.checkBumpHits(clip);
   }
   function checkHeightHits(terrain, high) /*: 4 3 2 */
   {
      this._player.checkHeightHits(terrain, high);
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
   function movePlayerToPosition(position, mapEntity) /*: 4 3 2 */
   {
      this._playerInAutoPilot = true;
      this._player.moveToTarget(position, mapEntity);
   }
   function reachedTargetEvent(e) /*: 7 2 */
   {
      this._playerInAutoPilot = false;
      this.dispatchEvent({type: "PlayerReachedLocation", x: e.x, y: e.y, entity: e.entity});
   }
}
