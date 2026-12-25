class horse.HorseManager
{
   var mPaused = false;
   var mPlayerInAutoPilot = false;
   var mAccelerate = false;
   var mBrake = false;
   var mReverse = false;
   var REVERSE_ANGLE_DELTA = 140;
   var INIT_PLAYER_X = 2475;
   var INIT_PLAYER_Y = 2200;
   function HorseManager(mapContainer, playerContainer, playerPositionX, playerPositionY) /*: 6 4 5 3 2 */
   {
      this.mMapContainer = mapContainer;
      this.mPlayerContainer = playerContainer;
      mx.events.EventDispatcher.initialize(this);
      this.start(playerPositionX, playerPositionY);
   }
   function start(playerPositionX, playerPositionY) /*: 5 4 3 */
   {
      trace("HorseManager :: Player starting position : " + arguments);
      if(playerPositionX == undefined && playerPositionY == undefined)
      {
         playerPositionX = this.INIT_PLAYER_X;
         playerPositionY = this.INIT_PLAYER_Y;
      }
      this.create(new flash.geom.Point(playerPositionX, playerPositionY));
   }
   function getPlayer()
   {
      return this.mPlayer;
   }
   function resetPlayerPosition()
   {
      this.mPlayer.reset(new flash.geom.Point(this.INIT_PLAYER_X, this.INIT_PLAYER_Y));
   }
   function stopPlayer()
   {
      this.mAccelerate = false;
      this.mPlayer.reset();
   }
   function create(position)
   {
      if(position == null || position == undefined)
      {
         utils.Logger.log("HorseManager :: create( " + arguments + " ) : ERROR : cannot create horse at null position.", utils.Logger.ERROR);
      }
      this.mPlayer = new horse.mapElement.Horse(this.mPlayerContainer, position, "TopDown/assets/horse.swf");
      this.mPlayer.setMapContainer(this.mMapContainer);
      this.mPlayer.addEventListener("ReachedTarget", Delegate.create(this, this.reachedTargetEvent));
      return this.mPlayer;
   }
   function update(lock)
   {
      if(this.mAccelerate || this.mPlayerInAutoPilot)
      {
         this.mPlayer.accelerate();
      }
      else
      {
         this.mPlayer.applyFriction();
      }
      if(this.mBrake)
      {
         this.mPlayer.brake();
      }
      this.mPlayer.update(lock);
      var _loc4_ = this.mPlayer.getClip();
      var _loc5_ = new flash.geom.Point(_loc4_._x, _loc4_._y);
      var _loc6_ = new flash.geom.Point(this.mPlayerContainer._xmouse, this.mPlayerContainer._ymouse);
      var _loc3_ = 200;
      var _loc2_ = flash.geom.Point.distance(_loc5_, _loc6_);
      if(_loc2_ > _loc3_)
      {
         _loc2_ = _loc3_;
      }
      this.mPlayer.setMaxVelocityFactor(_loc2_ / _loc3_);
   }
   function checkTerrainHits(clip)
   {
      if(this.mPlayer.checkTerrainHits(clip))
      {
      }
   }
   function checkWaterHits(clip)
   {
      return this.mPlayer.checkWaterHits(clip);
   }
   function checkFenceHits(clip)
   {
      if(this.mPlayer.checkFenceHits(clip))
      {
      }
   }
   function getPlayerPosition()
   {
      return this.mPlayer.getPosition();
   }
   function updatePlayerPosition(position)
   {
   }
   function mousePressEvent()
   {
      this.mAccelerate = true;
      this.mPlayerInAutoPilot = false;
      this.mPlayer.endAutoPilot();
   }
   function mouseReleaseEvent()
   {
      this.mAccelerate = false;
   }
   function spacePressEvent()
   {
   }
   function spaceReleaseEvent()
   {
   }
   function elementDistanceFromPlayer(element, distance)
   {
      var _loc3_ = shared.MapGrid.convertToGridPosition(element.getPosition());
      var _loc2_ = shared.MapGrid.convertToGridPosition(this.mPlayer.getPosition());
      if(Math.abs(_loc3_.x - _loc2_.x) <= distance && Math.abs(_loc3_.y - _loc2_.y) <= distance)
      {
         return true;
      }
      else
      {
         return false;
      }
   }
   function movePlayerToPosition(position, scene) /*: 4 3 2 */
   {
      this.mPlayerInAutoPilot = true;
      this.mPlayer.moveToTarget(position, scene);
   }
   function reachedTargetEvent(e) /*: 6 2 */
   {
      this.mPlayerInAutoPilot = false;
      this.dispatchEvent({type: "PlayerReachedLocation", position: e.position, scene: e.scene});
   }
}
