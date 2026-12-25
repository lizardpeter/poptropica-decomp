class helicopter.HelicopterMap extends shared.Map
{
   var GRID_HEIGHT;
   var GRID_WIDTH;
   var MAP_HEIGHT;
   var MAP_WIDTH;
   var NPC_INIT_POSITION;
   var YETI_HOME;
   var YETI_PRE_HOME;
   var dispatchEvent;
   var mBackgroundContainer;
   var mBaseScope;
   var mCloudContainer;
   var mForegroundContainer;
   var mHelicopterManager;
   var mHidingSpotManager;
   var mHud;
   var mLocationContainer;
   var mMapContainer;
   var mMapGrid;
   var mPaused;
   var mPlayerContainer;
   var mTerrainLayer;
   var mTimer;
   var mVirtualCamera;
   var mWinTimer;
   var mYeti;
   var makeBitmap;
   var pauseGame;
   var setDefaultCursor;
   var BACKGROUND_ASSET = "background";
   var FOREGROUND_ASSET = "trees";
   var TERRAIN_ASSET = "collision";
   var YETI_INIT_X = 1200;
   var YETI_INIT_Y = 1000;
   var MAX_YETI_DISTANCE = 450;
   var mLock = false;
   var mYetiPhase = 0;
   var mCheckNpcHits = false;
   function HelicopterMap(baseScope, scope, playerPositionX, playerPositionY)
   {
      super(baseScope,scope,this.mMapGrid);
      mx.events.EventDispatcher.initialize(this);
      this.MAP_WIDTH = 2800;
      this.MAP_HEIGHT = 2900;
      this.GRID_WIDTH = 28;
      this.GRID_HEIGHT = 29;
      this.YETI_PRE_HOME = new flash.geom.Point(1616,726);
      this.YETI_HOME = new flash.geom.Point(1579,128);
      this.NPC_INIT_POSITION = new flash.geom.Point(1679,128);
      this.mMapGrid.createMap(this.MAP_WIDTH,this.MAP_HEIGHT,this.GRID_WIDTH,this.GRID_HEIGHT);
      this.mVirtualCamera = new shared.VirtualCamera(this.mMapContainer,shared.Map.STAGE_WIDTH,shared.Map.STAGE_HEIGHT,0,0,this.MAP_WIDTH,this.MAP_HEIGHT);
      var _loc6_ = this.mMapContainer.attachMovie(this.BACKGROUND_ASSET,"background",this.mMapContainer.getNextHighestDepth());
      this.makeBitmap(_loc6_,this.mBackgroundContainer,_loc6_._width,_loc6_._height,true,16777215);
      var _loc5_ = this.mMapContainer.attachMovie(this.FOREGROUND_ASSET,"foreground",this.mMapContainer.getNextHighestDepth());
      this.mForegroundContainer = this.mMapContainer.createEmptyMovieClip("backgroundContainer",this.mMapContainer.getNextHighestDepth());
      this.makeBitmap(_loc5_,this.mForegroundContainer,_loc5_._width,_loc5_._height,true,16777215);
      this.mTerrainLayer = this.mMapContainer.attachMovie(this.TERRAIN_ASSET,"collision",this.mMapContainer.getNextHighestDepth());
      this.mTerrainLayer._visible = false;
      this.mPlayerContainer = this.mMapContainer.createEmptyMovieClip("player",this.mMapContainer.getNextHighestDepth());
      var _loc4_ = this.mMapContainer.attachMovie("clouds","clouds",this.mMapContainer.getNextHighestDepth());
      this.mCloudContainer = this.mMapContainer.createEmptyMovieClip("cloudContainer",this.mMapContainer.getNextHighestDepth());
      this.makeBitmap(_loc4_,this.mCloudContainer,_loc4_._width,_loc4_._height,true,16777215);
      this.createPlayer(playerPositionX,playerPositionY);
      this.mYeti = new helicopter.mapElement.Yeti(this.mBackgroundContainer,new flash.geom.Point(this.YETI_INIT_X,this.YETI_INIT_Y));
      this.mYeti.setMapContainer(this.mMapContainer);
      this.mYeti.addEventListener("ReachedTarget",Delegate.create(this,this.yetiReachedDestination));
      this.mHidingSpotManager = new helicopter.HidingSpotManager(this.mLocationContainer,this.mMapGrid);
      this.mHidingSpotManager.addGroupedSpots([new flash.geom.Point(2,6),new flash.geom.Point(3,6),new flash.geom.Point(5,6),new flash.geom.Point(5,7),new flash.geom.Point(6,7)]);
      this.mHidingSpotManager.addGroupedSpots([new flash.geom.Point(8,5),new flash.geom.Point(10,5),new flash.geom.Point(10,4),new flash.geom.Point(11,4),new flash.geom.Point(12,6),new flash.geom.Point(12,7)]);
      this.mHidingSpotManager.addGroupedSpots([new flash.geom.Point(9,7),new flash.geom.Point(9,8)]);
      this.mHidingSpotManager.addGroupedSpots([new flash.geom.Point(8,12)]);
      this.mHidingSpotManager.addGroupedSpots([new flash.geom.Point(10,15)]);
      this.mHidingSpotManager.addGroupedSpots([new flash.geom.Point(7,17)]);
      this.mHidingSpotManager.addGroupedSpots([new flash.geom.Point(3,16)]);
      this.mHidingSpotManager.addGroupedSpots([new flash.geom.Point(5,19)]);
      this.mHidingSpotManager.addGroupedSpots([new flash.geom.Point(4,21)]);
      this.mHidingSpotManager.addGroupedSpots([new flash.geom.Point(7,22),new flash.geom.Point(8,25),new flash.geom.Point(10,25),new flash.geom.Point(7,26),new flash.geom.Point(12,24),new flash.geom.Point(14,26)]);
      this.mHidingSpotManager.addGroupedSpots([new flash.geom.Point(5,28)]);
      this.mHidingSpotManager.addGroupedSpots([new flash.geom.Point(2,26)]);
      this.mHidingSpotManager.addGroupedSpots([new flash.geom.Point(18,27),new flash.geom.Point(21,28)]);
      this.mHidingSpotManager.addGroupedSpots([new flash.geom.Point(27,24)]);
      this.mHidingSpotManager.addGroupedSpots([new flash.geom.Point(19,7)]);
      this.mHidingSpotManager.addGroupedSpots([new flash.geom.Point(16,7)]);
      this.mHidingSpotManager.addGroupedSpots([new flash.geom.Point(16,11)]);
      this.mHidingSpotManager.addGroupedSpots([new flash.geom.Point(19,24),new flash.geom.Point(22,22),new flash.geom.Point(21,21)]);
      this.mHidingSpotManager.addGroupedSpots([new flash.geom.Point(22,18)]);
      this.mHidingSpotManager.addGroupedSpots([new flash.geom.Point(18,15),new flash.geom.Point(20,16),new flash.geom.Point(18,18)]);
      this.mHidingSpotManager.addGroupedSpots([new flash.geom.Point(24,15),new flash.geom.Point(25,18)]);
      this.mHidingSpotManager.addGroupedSpots([new flash.geom.Point(14,14)]);
      this.mHidingSpotManager.addGroupedSpots([new flash.geom.Point(15,18)]);
      this.mHidingSpotManager.addGroupedSpots([new flash.geom.Point(25,8)]);
      this.mHidingSpotManager.addGroupedSpots([new flash.geom.Point(26,1),new flash.geom.Point(24,1)]);
      this.mHidingSpotManager.addGroupedSpots([new flash.geom.Point(26,21)]);
      this.mHidingSpotManager.addGroupedSpots([new flash.geom.Point(19,21)]);
      this.mHidingSpotManager.addGroupedSpots([new flash.geom.Point(16,20),new flash.geom.Point(11,21)]);
      this.mHidingSpotManager.addTarget(this.mYeti);
      this.mTimer.setTimer(0.75,Delegate.create(this,this.startTargetMovement));
      this.mWinTimer = this.mTimer.setTimer(60,Delegate.create(this,this.finalSpot));
      utils.Logger.log("HelicopterMap created : " + arguments,utils.Logger.ALL);
   }
   function createPlayer(playerPositionX, playerPositionY)
   {
      this.mHelicopterManager = new helicopter.HelicopterManager(this.mMapContainer,this.mPlayerContainer,playerPositionX,playerPositionY);
      this.mHelicopterManager.addEventListener("PlayerReachedLocation",Delegate.create(this,this.playerReachedLocationEvent));
      var _loc2_ = this.mHelicopterManager.getPlayer();
      this.mVirtualCamera.setTarget(this.mMapContainer,_loc2_.getClip());
   }
   function resetPlayer()
   {
      this.pauseGame(false);
      this.mHelicopterManager.resetPlayerPosition();
      this.mHud.fadeIn();
   }
   function start()
   {
      super.start();
      this.mTimer.setTimer(0.5,Delegate.create(this,this.showIntroPopup));
   }
   function exitMap(position, scene)
   {
      this.dispatchEvent({type:"ExitMap",position:position,scene:scene});
   }
   function finishComm()
   {
      trace("FINISH COMM! MAP");
      this.mTimer.setTimer(1,Delegate.create(this,this.preNpcChase));
   }
   function showIntroPopup()
   {
      this.mBaseScope.popup("Cryptid/helicopterIntro.swf",true);
   }
   function preNpcChase()
   {
      var _loc2_ = this.mHelicopterManager.getNpc();
      this.mVirtualCamera.setTarget(this.mMapContainer,_loc2_.getClip());
      this.mHelicopterManager.patrolNpc([new flash.geom.Point(2000,1000),this.YETI_HOME]);
      this.mTimer.setTimer(4,Delegate.create(this,this.beginNpcChase));
   }
   function beginNpcChase()
   {
      var _loc2_ = this.mHelicopterManager.getPlayer();
      this.mVirtualCamera.setTarget(this.mMapContainer,_loc2_.getClip());
      this.lock(false);
      this.beginNpcHitTest();
   }
   function startTargetMovement()
   {
      this.mHidingSpotManager.startTargetMovement();
   }
   function update()
   {
      var _loc3_;
      var _loc4_;
      var _loc5_;
      if(!this.mPaused)
      {
         super.update();
         this.mHelicopterManager.update();
         this.mYeti.update();
         this.mYeti.checkWaterHits(this.mTerrainLayer);
         _loc3_ = this.mHelicopterManager.getPlayer();
         _loc4_ = flash.geom.Point.distance(_loc3_.getPosition(),this.mYeti.getPosition());
         if(this.mYetiPhase < 2)
         {
            if(_loc4_ > this.MAX_YETI_DISTANCE)
            {
               this.mTimer.clearTimer(this.mWinTimer);
               this.mBaseScope.popup("Cryptid/loseScreen.swf");
            }
         }
         if(this.mCheckNpcHits)
         {
            _loc5_ = this.mHelicopterManager.getNpc();
            if(CollisionDetection.checkForCollision(_loc3_.getClip(),_loc5_.getClip()))
            {
               trace("MOVING NPC GOT!");
               this.mCheckNpcHits = false;
               this.exitMap(new flash.geom.Point(1000,1000),{name:"HelicopterChase",x:1342,y:570});
            }
         }
      }
   }
   function mapPressEvent()
   {
      if(!this.mPaused && !this.mLock)
      {
         this.mHelicopterManager.mousePressEvent();
      }
   }
   function mapReleaseEvent()
   {
      if(!this.mPaused && !this.mLock)
      {
         this.mHelicopterManager.mouseReleaseEvent();
      }
   }
   function keyPressEvent()
   {
      if(!this.mPaused && !this.mLock)
      {
         if(Key.getCode() == 32)
         {
            this.mHelicopterManager.spacePressEvent();
         }
      }
   }
   function keyReleaseEvent()
   {
      if(!this.mPaused && !this.mLock)
      {
         if(Key.getCode() == 32)
         {
            this.mHelicopterManager.spaceReleaseEvent();
         }
      }
   }
   function moveToLocationEntranceEvent(e)
   {
      this.mHelicopterManager.movePlayerToPosition(e.position,e.mapElement);
   }
   function locationEntranceRollOverEvent(e)
   {
      this.mHud.setPointer("entrance");
   }
   function playerReachedLocationEvent(e)
   {
      var _loc2_;
      if(this.mYetiPhase > 0)
      {
         _loc2_ = this.mHelicopterManager.getPlayer();
         _loc2_.moveToTarget(this.YETI_HOME);
      }
   }
   function beginNpcHitTest()
   {
      this.mCheckNpcHits = true;
   }
   function yetiReachedDestination(e)
   {
      trace("yeti reached destination : " + this.mYetiPhase);
      var _loc2_;
      if(this.mYetiPhase == 1)
      {
         this.mYetiPhase = 2;
         this.lock();
         this.mVirtualCamera.setTarget(this.mMapContainer,this.mYeti.getClip(),0.25);
         this.mHelicopterManager.movePlayerToPosition(this.YETI_PRE_HOME);
         this.mYeti.moveToTarget(this.YETI_HOME);
      }
      else if(this.mYetiPhase == 2)
      {
         this.mYetiPhase = 3;
         _loc2_ = this.mHelicopterManager.getPlayer();
         _loc2_.lockRotationTarget(this.YETI_HOME);
         this.mVirtualCamera.setTarget(this.mMapContainer,_loc2_.getClip());
         this.mTimer.setTimer(1.5,Delegate.create(this,this.doCommPopup));
      }
   }
   function doCommPopup()
   {
      this.mBaseScope.popup("Cryptid/helicopterComm.swf");
      this.mHelicopterManager.createNPC(this.NPC_INIT_POSITION);
      var _loc3_ = this.mHelicopterManager.getNpc();
      _loc3_.moveToTarget(this.YETI_HOME);
      var _loc2_ = this.mHelicopterManager.getPlayer();
      _loc2_.resetPlayer(this.YETI_PRE_HOME);
   }
   function finalSpot()
   {
      this.mHidingSpotManager.stopTargetMovement();
      this.mYeti.reset();
      this.mYeti.moveToTarget(this.YETI_PRE_HOME);
      this.mYetiPhase = 1;
   }
   function lock(lockNow)
   {
      if(lockNow == undefined)
      {
         lockNow = true;
      }
      this.mLock = lockNow;
      if(lockNow)
      {
         this.mHud.setPointer("busy");
      }
      else
      {
         this.setDefaultCursor();
      }
   }
}
