class BattleMap
{
   static var TRADE_DATA;
   static var TRADE_INTERFACE;
   static var ZONES;
   static var ZONE_LAWLESS;
   static var ZONE_MONSTER;
   static var ZONE_NEUTRAL;
   static var ZONE_ROCKY;
   static var ZONE_STORMY;
   static var addEventListener;
   static var dispatchEvent;
   static var mAboveShipContainer;
   static var mBaseScope;
   static var mCenterNode;
   static var mCrawfishFinale;
   static var mHudContainer;
   static var mIslandContainer;
   static var mKeyListener;
   static var mLastDockPosition;
   static var mLastIsland;
   static var mMapButton;
   static var mMapContainer;
   static var mPlayerContainer;
   static var mPlayerPosition;
   static var mScope;
   static var mShipContainer;
   static var mSkyContainer;
   static var mTempDockPosition;
   static var mTutorialEvents;
   static var mWaveContainer;
   static var mWindTimer;
   static var mPaused = false;
   static var mWindMagnitude = 0;
   static var mWindDirection = 0;
   static var mWindEnabled = false;
   static var mPlayerInAutoPilot = false;
   static var mAllowMessages = false;
   static var mBlockPlayerRotation = false;
   static var MAP_WIDTH = 5000;
   static var MAP_HEIGHT = 5000;
   static var GRID_WIDTH = 50;
   static var GRID_HEIGHT = 50;
   static var MAP_INIT_X = 0;
   static var MAP_INIT_Y = 0;
   static var MIN_WIND_UPDATE_TIME = 5000;
   static var MAX_WIND_UPDATE_TIME = 10000;
   static var MIN_WIND_SPEED = 0;
   static var MAX_WIND_SPEED = 2;
   static var DEFAULT_PLAYER_START_X = 2;
   static var DEFAULT_PLAYER_START_Y = 35;
   static var TUTORIAL_EVENT_BOOTY = "booty";
   static var TUTORIAL_EVENT_DAMAGE = "damage";
   static var TUTORIAL_EVENT_CRAWFISH = "crawfish";
   static var EXTERNAL_ASSET_PREFIX = "scenes/islandTrade/";
   static var MAX_CARGO_VALUE = 72000;
   static var MAX_GOLD = 1000000;
   function BattleMap()
   {
   }
   static function init(baseScope, scope, data)
   {
      var _loc3_ = data.player.curPort.id;
      var _loc4_ = ["IslandCaribbean","IslandMoroccan","IslandOrleans","IslandChina","IslandOutpost","IslandHome","IslandTreasure"];
      var _loc2_ = _loc4_[_loc3_];
      if(_loc2_ == undefined)
      {
         _loc2_ = "IslandHome";
      }
      trace("BattleMap :: init : " + baseScope + " : " + scope + " port : " + _loc2_);
      mBaseScope = baseScope;
      mScope = scope.createEmptyMovieClip("battleMap",scope.getNextHighestDepth());
      TRADE_DATA = data;
      mMapContainer = mScope.createEmptyMovieClip("map",mScope.getNextHighestDepth());
      mMapButton = scope.water;
      mWaveContainer = mMapContainer.createEmptyMovieClip("waves",mMapContainer.getNextHighestDepth());
      mIslandContainer = mMapContainer.createEmptyMovieClip("islands",mMapContainer.getNextHighestDepth());
      mShipContainer = mMapContainer.createEmptyMovieClip("ships",mMapContainer.getNextHighestDepth());
      mPlayerContainer = mMapContainer.createEmptyMovieClip("playerShip",mMapContainer.getNextHighestDepth());
      mAboveShipContainer = mMapContainer.createEmptyMovieClip("aboveShip",mMapContainer.getNextHighestDepth());
      mSkyContainer = mScope.createEmptyMovieClip("sky",mScope.getNextHighestDepth());
      mHudContainer = mScope.createEmptyMovieClip("hudContainer",mScope.getNextHighestDepth());
      setupZones();
      MapGrid.init(mMapContainer);
      MapGrid.createMap(MAP_WIDTH,MAP_HEIGHT,GRID_WIDTH,GRID_HEIGHT);
      MapCamera.init(mMapContainer,com.poptropica.models.PopModelConst.gameplayWidth,com.poptropica.models.PopModelConst.gameplayHeight,MAP_INIT_X,MAP_INIT_Y,MAP_WIDTH,MAP_HEIGHT);
      MapCamera.addPlane(mSkyContainer,1);
      var _loc1_ = mHudContainer.attachMovie("hudClip","hudClip",mHudContainer.getNextHighestDepth());
      Hud.init(mBaseScope,mHudContainer,_loc1_,_loc1_.position);
      Hud.initPointer(mBaseScope.pointer);
      Hud.setAnchorDisplay(_loc1_.anchor);
      Hud.setMiniMap(_loc1_.miniMap);
      Hud.setMiniMapButton(_loc1_.mapButton);
      Hud.setDarknessOverlay(_loc1_.darkness);
      mMapButton.onRollOver = mx.utils.Delegate.create(BattleMap,setDefaultCursor);
      _loc1_.windDirection._visible = false;
      _loc1_.windLabelTxt._visible = false;
      Hud.setInfoButton(_loc1_.infoButton);
      ShipManager.init(mWaveContainer,mMapContainer,mPlayerContainer,mShipContainer,mAboveShipContainer);
      ShipManager.addEventListener("PlayerKilled",playerKilledEvent);
      ShipManager.addEventListener("PlayerReachedIsland",playerReachedIslandEvent);
      ShipManager.addEventListener("CrawfishDestroyed",crawfishDestroyedEvent);
      IslandManager.init(mIslandContainer);
      IslandManager.addEventListener("MoveToDock",moveToDockEvent);
      IslandManager.createIsland(new flash.geom.Point(40,20),new flash.geom.Point(320,366),"IslandCaribbean","Parrot Port",500,400,{name:"CaribbeanPort",x:1070,y:1055},0);
      IslandManager.createIsland(new flash.geom.Point(34,40),new flash.geom.Point(230,384),"IslandMoroccan","Golden Harbor",600,400,{name:"MoroccanPort",x:1290,y:1260},1);
      IslandManager.createIsland(new flash.geom.Point(30,5),new flash.geom.Point(286,366),"IslandOrleans","Bouffant Bay",500,400,{name:"OrleansPort",x:700,y:1328},2);
      IslandManager.createIsland(new flash.geom.Point(11,10),new flash.geom.Point(300,435),"IslandChina","Dragon Cove",600,500,{name:"ChinaPort",x:1700,y:1720},3);
      IslandManager.createIsland(new flash.geom.Point(8,29),new flash.geom.Point(560,220),"IslandOutpost","Pirate Outpost",600,400,{name:"OutpostPort",x:3877,y:2515},4);
      IslandManager.createIsland(new flash.geom.Point(25,21),new flash.geom.Point(450,386),"IslandHome","Fort Ridley",700,600,{name:"TradeMain",x:1352,y:1490},5);
      IslandManager.createIsland(new flash.geom.Point(15,42),new flash.geom.Point(30,242),"IslandTreasure","Skullduggery Island",300,300,{name:"TreasurePort",x:1292,y:836},6);
      Sky.init(mSkyContainer);
      Hud.setMiniMapIslandPositions(IslandManager.getIslands());
      mLastIsland = IslandManager.getElementByID(_loc2_);
      mLastDockPosition = mLastIsland.getDockPosition();
      createPlayer();
      mx.events.EventDispatcher.initialize(BattleMap);
      MapGrid.generateRandomField(mIslandContainer,[{type:"booty"}],ZONE_ROCKY.min,ZONE_ROCKY.max,18);
      createRocks();
      MapGrid.generateRandomField(mIslandContainer,[{scope:mAboveShipContainer,type:"storm"},{type:"whirlpool"},{density:10,type:"booty"}],ZONE_STORMY.min,ZONE_STORMY.max,5);
      MapGrid.generateRandomField(mIslandContainer,[{type:"booty"}],ZONE_MONSTER.min,ZONE_MONSTER.max,20);
   }
   static function setTradeInterface(interfaceClip)
   {
      TRADE_INTERFACE = interfaceClip;
      Hud.setInterface(interfaceClip);
   }
   static function useWarbird()
   {
      trace("BattleMap :: using warbird");
      TRADE_DATA.player.ship.sType.id = 6;
      TRADE_DATA.player.ship.cannons = 5;
      TRADE_DATA.player.ship.sailSpeed = 13;
      TRADE_DATA.player.ship.fireSpeed = 3;
      TRADE_DATA.player.ship.life = 180;
      var _loc1_ = ShipManager.getPlayerShip();
      _loc1_.setData(TRADE_DATA.player.ship);
   }
   static function createPlayer()
   {
      var _loc1_ = TRADE_DATA.player;
      ShipManager.createShip(getPlayerStartingPosition(),true,"Player",_loc1_.ship);
      Hud.setCannonDisplay(_loc1_.ship.cannons,"cannonUIClip");
      var _loc2_ = ShipManager.getPlayerShip();
      if(mLastDockPosition != undefined)
      {
         _loc2_.setMapPosition(mLastDockPosition);
      }
      MapCamera.setTarget(mMapContainer,_loc2_);
      ShipManager.raiseAnchor(false);
   }
   static function resetPlayer()
   {
      Hud.setDarkLevel(false,true);
      var _loc1_ = ShipManager.getPlayerShip();
      _loc1_.reset();
      if(mLastDockPosition != undefined)
      {
         _loc1_.setMapPosition(mLastDockPosition);
      }
      else
      {
         _loc1_.setNode(getPlayerStartingPosition(),true);
      }
      ShipManager.raiseAnchor(false);
   }
   static function respawnPlayer()
   {
      ShipManager.removeAllShips(true);
      resetPlayer();
   }
   static function getPlayerCargoValue()
   {
      return TRADE_DATA.player.gold / MAX_GOLD;
   }
   static function exitMap()
   {
      mLastDockPosition = mTempDockPosition.clone();
      dispatchEvent({type:"ExitMap",island:mLastIsland,dockPosition:mLastDockPosition});
   }
   static function start()
   {
      trace("BattleMap :: start()");
      var _loc4_ = ShipManager.getPlayerShip();
      var _loc3_ = _loc4_.getData();
      var msg = "Get ready to set sail! Use the <FONT COLOR=\'#EDD0A4\'>SPACEBAR</FONT> to raise and lower your anchor. Click the <FONT COLOR=\'#EDD0A4\'>MOUSE</FONT> to aim and fire your cannons.";
      if(_loc3_.totalCannons == 0)
      {
         msg = "Get ready to set sail! Use the <FONT COLOR=\'#EDD0A4\'>SPACEBAR</FONT> to raise and lower your anchor.";
      }
      var _loc2_ = function()
      {
         Hud.doMessage(msg,true,Hud.POPUP_INTRO);
      };
      _global.setTimeout(mx.utils.Delegate.create(BattleMap,_loc2_),500);
      update();
   }
   static function beginGame()
   {
      mMapButton.onPress = mx.utils.Delegate.create(BattleMap,mapPressEvent);
      mMapButton.onRelease = mx.utils.Delegate.create(BattleMap,mapReleaseEvent);
      mKeyListener = new Object();
      mKeyListener.onKeyDown = mx.utils.Delegate.create(BattleMap,keyPressEvent);
      mKeyListener.onKeyUp = mx.utils.Delegate.create(BattleMap,keyReleaseEvent);
      Key.addListener(mKeyListener);
      mScope.onEnterFrame = mx.utils.Delegate.create(BattleMap,update);
      allowMessages(true);
      ShipManager.start();
   }
   static function pauseGame(pause)
   {
      if(pause == undefined)
      {
         pause = true;
      }
      mPaused = pause;
      if(mPaused && mWindTimer != null)
      {
         _global.clearTimeout(mWindTimer);
         mWindTimer = null;
      }
      else if(mWindTimer == null && mWindEnabled)
      {
         updateWind();
      }
      ShipManager.pause(pause);
   }
   static function getShips()
   {
      return ShipManager.getShips();
   }
   static function createCrawfish(showNow)
   {
      if(showNow == true || showNow == "true")
      {
         ShipManager.createCaptainCrawfish();
      }
   }
   static function showTreasureIsland(showNow)
   {
      if(showNow == true || showNow == "true")
      {
         IslandManager.addDisplayElement("IslandTreasure",mAboveShipContainer,"fogRevealed");
      }
      else
      {
         IslandManager.lockIsland("IslandTreasure");
         IslandManager.setVisible("IslandTreasure",false);
         IslandManager.addDisplayElement("IslandTreasure",mAboveShipContainer,"fogHidden");
      }
   }
   static function setTutorialEvents(events)
   {
      mTutorialEvents = events;
   }
   static function checkTutorialEvent(eventName)
   {
      var _loc1_ = mTutorialEvents[eventName];
      if(!_loc1_.complete && mAllowMessages)
      {
         dispatchEvent({type:"TutorialEvent",event:eventName});
         mTutorialEvents[eventName].complete = true;
         Hud.doMessage(_loc1_.message,true);
      }
   }
   static function checkTutorialEventComplete(eventName)
   {
      return mTutorialEvents[eventName].complete;
   }
   static function allowMessages(allow)
   {
      if(allow == undefined)
      {
         allow = true;
      }
      mAllowMessages = allow;
   }
   static function createRocks()
   {
      var _loc3_ = [{x:45,y:28,type:2},{x:46,y:31,type:3},{x:33,y:34,type:4},{x:28,y:35,type:2},{x:40,y:35,type:4},{x:43,y:36,type:3},{x:31,y:37,type:1},{x:37,y:37,type:2},{x:39,y:39,type:1},{x:46,y:41,type:3},{x:31,y:43,type:1},{x:48,y:43,type:1},{x:41,y:44,type:4},{x:27,y:45,type:2},{x:29,y:46,type:4},{x:39,y:46,type:2},{x:33,y:47,type:1},{x:26,y:48,type:1},{x:43,y:48,type:1},{x:47,y:48,type:4}];
      var _loc2_;
      var _loc1_ = 0;
      while(_loc1_ < _loc3_.length)
      {
         _loc2_ = _loc3_[_loc1_];
         new mapElement.Rocks(mIslandContainer,new flash.geom.Point(_loc2_.x,_loc2_.y),"rocks" + _loc2_.type);
         _loc1_ = _loc1_ + 1;
      }
   }
   static function getPlayerStartingPosition()
   {
      var _loc2_;
      var _loc1_;
      if(mLastIsland != undefined && mLastIsland != null)
      {
         _loc2_ = mLastIsland.getGridPosition();
         _loc1_ = MapGrid.getClosestNodeAtDistance(_loc2_,1);
      }
      if(_loc1_ == undefined || _loc1_ == null)
      {
         _loc1_ = new flash.geom.Point(DEFAULT_PLAYER_START_X,DEFAULT_PLAYER_START_Y);
      }
      return _loc1_;
   }
   static function setDefaultCursor()
   {
      Hud.setPointer("target");
   }
   static function update()
   {
      if(!mPaused)
      {
         ShipManager.update(mBlockPlayerRotation);
         MapCamera.followTarget();
         updatePlayerPosition();
         updateVisibleNodes();
      }
   }
   static function updateWind()
   {
      mWindEnabled = true;
      setWind(utils.Utils.getRandomNumber(MIN_WIND_SPEED,MAX_WIND_SPEED),utils.Utils.getRandomNumber(0,360));
      mWindTimer = _global.setTimeout(updateWind,utils.Utils.getRandomNumber(MIN_WIND_UPDATE_TIME,MAX_WIND_UPDATE_TIME));
   }
   static function setWind(magnitude, direction)
   {
      mWindMagnitude = magnitude;
      mWindDirection = direction;
      Hud.setWind(magnitude,direction);
      var _loc4_ = Math.sin(direction * 0.017453292519943295) * magnitude;
      var _loc3_ = Math.cos(direction * 0.017453292519943295) * magnitude * -1;
      ShipManager.setWind(new flash.geom.Point(_loc4_,_loc3_));
   }
   static function moveToDockEvent(e)
   {
      mTempDockPosition = e.position;
      trace("mLastDockPosition: " + mLastDockPosition);
      ShipManager.movePlayerToPosition(e.position,e.mapElement);
   }
   static function playerReachedIslandEvent(e)
   {
      trace("Player Reached Island");
      mLastIsland = e.mapElement;
      exitMap();
   }
   static function playerKilledEvent(e)
   {
      trace("Game OVer MAn, Game OVer!");
      blockPlayerRotation(false);
      _global.clearTimeout(mCrawfishFinale);
      var _loc2_ = ShipManager.getPlayerShip();
      _loc2_.setInvincible(false);
      pauseGame();
      Hud.doMessage("Your ship was sunk! You\'ve lost Doubloons and cargo and will be sent back to port. Better luck next time.",true,Hud.POPUP_GAMEOVER);
   }
   static function crawfishDestroyedEvent(e)
   {
      trace("BattleMap :: Crawfish Destroyed!");
      Hud.setPointer("busy");
      blockPlayerRotation(true);
      var _loc2_ = function()
      {
         var _loc1_ = ShipManager.getPlayerShip();
         _loc1_.setInvincible(false);
         doTrackingEvent("CrawfishDefeated","Map");
         blockPlayerRotation(false);
         ShipManager.removeCaptainCrawfish(e.ship);
         dispatchEvent({type:"CrawfishDefeated"});
         Hud.doMessage("You\'ve defeated Captain Crawfish!",true,Hud.POPUP_WIN);
      };
      mCrawfishFinale = _global.setTimeout(_loc2_,5000);
   }
   static function updateVisibleNodes(forceUpdate)
   {
      var _loc1_ = MapGrid.getCenterNode();
      var _loc2_;
      if(!mCenterNode.equals(_loc1_) || forceUpdate)
      {
         MapGrid.displayNodesInRange(_loc1_);
         _loc2_ = ShipManager.getPlayerZone();
         if(_loc2_.name != ZONE_STORMY.name)
         {
            Sky.update(MapGrid.getCenterPosition());
         }
         mCenterNode = _loc1_.clone();
      }
   }
   static function blockPlayerRotation(block)
   {
      if(block == undefined)
      {
         block = true;
      }
      mBlockPlayerRotation = block;
   }
   static function doTrackingEvent(choice, subChoice)
   {
      trace("BattleMap :: doTrackingEvent( " + arguments + " )");
      mBaseScope.trackCampaign("","SkullduggeryEvent",choice,subChoice);
   }
   static function updatePlayerPosition()
   {
      var _loc2_ = MapGrid.getMapPosition();
      var _loc3_ = ShipManager.getPlayerShip();
      var _loc4_ = _loc3_.getMapPosition();
      var _loc1_ = MapGrid.getNodeFromPosition(_loc4_.x,_loc4_.y);
      if(_loc1_.x >= 0 && _loc1_.x <= GRID_WIDTH && _loc1_.y >= 0 && _loc1_.y <= GRID_HEIGHT)
      {
         if(!_loc1_.equals(mPlayerPosition))
         {
            mPlayerPosition = _loc1_.clone();
            _loc4_ = new flash.geom.Point(_loc2_.x + com.poptropica.models.PopModelConst.gameplayWidth * 0.5,_loc2_.y + com.poptropica.models.PopModelConst.gameplayHeight * 0.5);
            Hud.updatePosition(_loc1_);
            ShipManager.updatePlayerPosition(_loc1_);
         }
      }
   }
   static function mapPressEvent()
   {
      if(!mPaused)
      {
         ShipManager.mousePressEvent();
      }
   }
   static function mapReleaseEvent()
   {
      if(!mPaused)
      {
         ShipManager.mouseReleaseEvent();
      }
   }
   static function keyPressEvent()
   {
      if(!mPaused)
      {
         if(Key.getCode() == 32)
         {
            ShipManager.spacePressEvent();
         }
      }
   }
   static function keyReleaseEvent()
   {
      if(!mPaused)
      {
         if(Key.getCode() == 32)
         {
            ShipManager.spaceReleaseEvent();
         }
      }
   }
   static function setupZones()
   {
      ZONE_LAWLESS = new Object();
      ZONE_LAWLESS.min = new flash.geom.Point(0,25);
      ZONE_LAWLESS.max = new flash.geom.Point(19,50);
      ZONE_LAWLESS.name = "Lawless";
      ZONE_MONSTER = new Object();
      ZONE_MONSTER.min = new flash.geom.Point(0,0);
      ZONE_MONSTER.max = new flash.geom.Point(23,11);
      ZONE_MONSTER.name = "Monster";
      ZONE_ROCKY = new Object();
      ZONE_ROCKY.min = new flash.geom.Point(26,30);
      ZONE_ROCKY.max = new flash.geom.Point(50,50);
      ZONE_ROCKY.name = "Rocky";
      ZONE_STORMY = new Object();
      ZONE_STORMY.min = new flash.geom.Point(27,0);
      ZONE_STORMY.max = new flash.geom.Point(50,15);
      ZONE_STORMY.name = "Stormy";
      ZONE_NEUTRAL = new Object();
      ZONE_NEUTRAL.name = "Neutral";
      ZONES = new Array(ZONE_LAWLESS,ZONE_MONSTER,ZONE_ROCKY,ZONE_STORMY);
   }
}
