class jeep.JeepManager
{
   var dispatchEvent;
   var mLastPlayerPosition;
   var mMapContainer;
   var mPlayer;
   var mPlayerContainer;
   var mPaused = false;
   var mPlayerInAutoPilot = false;
   var mAccelerate = false;
   var mBrake = false;
   var REVERSE_ANGLE_DELTA = 130;
   var INIT_PLAYER_X = 4900;
   var INIT_PLAYER_Y = 6500;
   function JeepManager(mapContainer, playerContainer, playerPositionX, playerPositionY)
   {
      this.mMapContainer = mapContainer;
      this.mPlayerContainer = playerContainer;
      mx.events.EventDispatcher.initialize(this);
      this.start(playerPositionX,playerPositionY);
   }
   function start(playerPositionX, playerPositionY)
   {
      trace("JeepManager :: Player starting position : " + arguments);
      if(playerPositionX == undefined && playerPositionY == undefined)
      {
         playerPositionX = this.INIT_PLAYER_X;
         playerPositionY = this.INIT_PLAYER_Y;
      }
      this.mLastPlayerPosition = new flash.geom.Point(playerPositionX,playerPositionY);
      this.create(new flash.geom.Point(playerPositionX,playerPositionY));
   }
   function getPlayer()
   {
      return this.mPlayer;
   }
   function resetPlayerPosition()
   {
      this.mAccelerate = false;
      this.mPlayer.resetPlayer(new flash.geom.Point(this.INIT_PLAYER_X,this.INIT_PLAYER_Y));
   }
   function restorePlayerPosition()
   {
      this.mAccelerate = false;
      this.mPlayer.resetPlayer(this.mLastPlayerPosition);
   }
   function create(position)
   {
      if(position == null || position == undefined)
      {
         utils.Logger.log("JeepManager :: create( " + arguments + " ) : ERROR : cannot create jeep at null position.",utils.Logger.ERROR);
      }
      this.mPlayer = new jeep.mapElement.Jeep(this.mPlayerContainer,position,"jeep");
      this.mPlayer.setMapContainer(this.mMapContainer);
      this.mPlayer.addEventListener("ReachedTarget",Delegate.create(this,this.reachedTargetEvent));
      return this.mPlayer;
   }
   function update()
   {
      var _loc2_;
      if(this.mAccelerate || this.mPlayerInAutoPilot)
      {
         _loc2_ = Math.abs(this.mPlayer.getAngleDelta());
         if(_loc2_ > this.REVERSE_ANGLE_DELTA)
         {
            this.mPlayer.reverse();
         }
         else
         {
            this.mPlayer.accelerate();
         }
      }
      else
      {
         this.mPlayer.applyFriction();
      }
      if(this.mBrake)
      {
         this.mPlayer.brake();
      }
      this.mPlayer.update();
   }
   function checkFenceHits(container, clips)
   {
      this.mPlayer.checkFenceHits(container,clips);
   }
   function checkTerrainHits(clip)
   {
      this.mPlayer.checkTerrainHits(clip);
   }
   function checkBumpHits(clip)
   {
      this.mPlayer.checkBumpHits(clip);
   }
   function checkWaterHits(clip)
   {
      this.mPlayer.checkWaterHits(clip);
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
      this.mBrake = true;
   }
   function spaceReleaseEvent()
   {
      this.mBrake = false;
   }
   function elementDistanceFromPlayer(element, distance)
   {
      var _loc3_ = shared.MapGrid.convertToGridPosition(element.getPosition());
      var _loc2_ = shared.MapGrid.convertToGridPosition(this.mPlayer.getPosition());
      if(Math.abs(_loc3_.x - _loc2_.x) <= distance && Math.abs(_loc3_.y - _loc2_.y) <= distance)
      {
         return true;
      }
      return false;
   }
   function movePlayerToPosition(position, mapElement)
   {
      this.mPlayerInAutoPilot = true;
      this.mPlayer.moveToTarget(position,mapElement);
   }
   function reachedTargetEvent(e)
   {
      this.mPlayerInAutoPilot = false;
      this.dispatchEvent({type:"PlayerReachedLocation",position:e.position,scene:e.scene});
   }
}
