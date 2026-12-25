class helicopter.HelicopterManager
{
   var dispatchEvent;
   var mMapContainer;
   var mNpc;
   var mPatrolPoints;
   var mPlayer;
   var mPlayerContainer;
   var mPaused = false;
   var mPatrolling = false;
   var mPatrolPointIndex = 0;
   var mPlayerInAutoPilot = false;
   var mNpcInAutoPilot = false;
   var mAccelerate = false;
   var mBrake = false;
   var REVERSE_ANGLE_DELTA = 120;
   var INIT_PLAYER_X = 1200;
   var INIT_PLAYER_Y = 1100;
   function HelicopterManager(mapContainer, playerContainer, playerPositionX, playerPositionY)
   {
      this.mMapContainer = mapContainer;
      this.mPlayerContainer = playerContainer;
      mx.events.EventDispatcher.initialize(this);
      this.start(playerPositionX,playerPositionY);
   }
   function start(playerPositionX, playerPositionY)
   {
      trace("HelicopterManager :: Player starting position : " + arguments);
      this.create(new flash.geom.Point(this.INIT_PLAYER_X,this.INIT_PLAYER_Y));
   }
   function getPlayer()
   {
      return this.mPlayer;
   }
   function getNpc()
   {
      return this.mNpc;
   }
   function resetPlayerPosition()
   {
      this.mPlayer.resetPlayer(new flash.geom.Point(this.INIT_PLAYER_X,this.INIT_PLAYER_Y));
   }
   function create(position)
   {
      if(position == null || position == undefined)
      {
         utils.Logger.log("HelicopterManager :: create( " + arguments + " ) : ERROR : cannot create helicopter at null position.",utils.Logger.ERROR);
      }
      this.mPlayer = new helicopter.mapElement.Helicopter(this.mPlayerContainer,position,"helicopter",true);
      this.mPlayer.setMapContainer(this.mMapContainer);
      this.mPlayer.addEventListener("ReachedTarget",Delegate.create(this,this.reachedTargetEvent));
      return this.mPlayer;
   }
   function createNPC(position)
   {
      if(position == null || position == undefined)
      {
         utils.Logger.log("HelicopterManager :: create( " + arguments + " ) : ERROR : cannot create helicopter at null position.",utils.Logger.ERROR);
      }
      this.mNpc = new helicopter.mapElement.Helicopter(this.mPlayerContainer,position,"helicopter2");
      this.mNpc.setMaxVelocity(8);
      this.mNpc.setRotationRate(5);
      this.mNpc.setMapContainer(this.mMapContainer);
      this.mNpc.addEventListener("ReachedTarget",Delegate.create(this,this.npcReachedTargetEvent));
      return this.mNpc;
   }
   function update()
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
      this.mPlayer.update();
      if(this.mNpc != null)
      {
         if(this.mNpcInAutoPilot)
         {
            this.mNpc.accelerate();
         }
         this.mNpc.update();
      }
   }
   function checkTerrainHits(clip)
   {
      this.mPlayer.checkTerrainHits(clip);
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
   function stopPlayer()
   {
      this.mAccelerate = false;
   }
   function movePlayerToPosition(position)
   {
      this.mPlayerInAutoPilot = true;
      this.mPlayer.moveToTarget(position);
   }
   function moveNpcToPosition(position)
   {
      trace("MOVING NPC TO NEXT POSITION : " + position);
      this.mNpcInAutoPilot = true;
      this.mNpc.moveToTarget(position);
   }
   function patrolNpc(points)
   {
      this.mPatrolPoints = points;
      this.mPatrolling = true;
      this.npcReachedTargetEvent();
   }
   function reachedTargetEvent(e)
   {
      this.mPlayerInAutoPilot = false;
      this.dispatchEvent({type:"PlayerReachedLocation",position:e.position,scene:e.scene});
   }
   function npcReachedTargetEvent(e)
   {
      this.mNpcInAutoPilot = false;
      trace("MOVING NPC REACHED TARGET : " + this.mPatrolPoints[this.mPatrolPointIndex - 1]);
      if(this.mPatrolling)
      {
         this.moveNpcToPosition(this.mPatrolPoints[this.mPatrolPointIndex]);
         if(this.mPatrolPointIndex < this.mPatrolPoints.length - 1)
         {
            this.mPatrolPointIndex = this.mPatrolPointIndex + 1;
         }
         else
         {
            this.mPatrolPointIndex = 0;
         }
      }
   }
}
