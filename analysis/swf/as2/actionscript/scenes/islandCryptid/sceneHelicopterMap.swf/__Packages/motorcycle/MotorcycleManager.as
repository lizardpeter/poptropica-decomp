class motorcycle.MotorcycleManager
{
   var dispatchEvent;
   var mMapContainer;
   var mPlayer;
   var mPlayerContainer;
   var mVisibilityOverlay;
   var mPaused = false;
   var mPlayerInAutoPilot = false;
   var mAccelerate = false;
   var mBrake = false;
   var REVERSE_ANGLE_DELTA = 120;
   var INIT_PLAYER_X = 92;
   var INIT_PLAYER_Y = 4176;
   function MotorcycleManager(mapContainer, playerContainer, playerPositionX, playerPositionY)
   {
      this.mMapContainer = mapContainer;
      this.mPlayerContainer = playerContainer;
      mx.events.EventDispatcher.initialize(this);
      this.start(playerPositionX,playerPositionY);
   }
   function start(playerPositionX, playerPositionY)
   {
      trace("MotorcycleManager :: Player starting position : " + arguments);
      if(playerPositionX == undefined && playerPositionY == undefined)
      {
         playerPositionX = this.INIT_PLAYER_X;
         playerPositionY = this.INIT_PLAYER_Y;
      }
      this.create(new flash.geom.Point(playerPositionX,playerPositionY));
   }
   function getPlayer()
   {
      return this.mPlayer;
   }
   function resetPlayerPosition()
   {
      this.mPlayer.resetPlayer(new flash.geom.Point(this.INIT_PLAYER_X,this.INIT_PLAYER_Y));
   }
   function create(position)
   {
      if(position == null || position == undefined)
      {
         utils.Logger.log("MotorcycleManager :: create( " + arguments + " ) : ERROR : cannot create motorcycle at null position.",utils.Logger.ERROR);
      }
      this.mPlayer = new motorcycle.mapElement.Motorcycle(this.mPlayerContainer,position,"motorcycle");
      this.mPlayer.setMapContainer(this.mMapContainer);
      this.mPlayer.addEventListener("ReachedTarget",Delegate.create(this,this.reachedTargetEvent));
      this.mVisibilityOverlay = this.mPlayerContainer.attachMovie("visibilityOverlay","visibilityOverlay",this.mPlayerContainer.getNextHighestDepth());
      return this.mPlayer;
   }
   function update()
   {
      var _loc3_;
      if(this.mAccelerate || this.mPlayerInAutoPilot)
      {
         _loc3_ = Math.abs(this.mPlayer.getAngleDelta());
         if(_loc3_ > this.REVERSE_ANGLE_DELTA)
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
      var _loc2_ = this.mPlayer.getClip();
      this.mVisibilityOverlay._x = _loc2_._x;
      this.mVisibilityOverlay._y = _loc2_._y;
      this.mVisibilityOverlay._rotation = _loc2_._rotation + (_loc2_.steering._rotation - 90);
   }
   function checkTerrainHits(clip)
   {
      this.mPlayer.checkTerrainHits(clip);
   }
   function checkWaterHits(clip)
   {
      return this.mPlayer.checkWaterHits(clip);
   }
   function checkGoalHits(clip)
   {
      return this.mPlayer.checkGoalHits(clip);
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
