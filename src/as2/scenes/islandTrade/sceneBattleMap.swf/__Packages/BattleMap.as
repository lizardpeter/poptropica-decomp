class BattleMap
{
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
   static function init(baseScope, scope, data) /*: 13 7 10 6 */
   {
      var _loc3_ = data.player.curPort.id;
      var _loc4_ = ["IslandCaribbean", "IslandMoroccan", "IslandOrleans", "IslandChina", "IslandOutpost", "IslandHome", "IslandTreasure"];
      var _loc2_ = _loc4_[_loc3_];
      if(_loc2_ == undefined)
      {
         _loc2_ = "IslandHome";
      }
      trace("BattleMap :: init : " + baseScope + " : " + scope + " port : " + _loc2_);
      BattleMap.mBaseScope = baseScope;
      BattleMap.mScope = scope.createEmptyMovieClip("battleMap", scope.getNextHighestDepth());
      BattleMap.TRADE_DATA = data;
      BattleMap.mMapContainer = BattleMap.mScope.createEmptyMovieClip("map", BattleMap.mScope.getNextHighestDepth());
      BattleMap.mMapButton = scope.water;
      BattleMap.mWaveContainer = BattleMap.mMapContainer.createEmptyMovieClip("waves", BattleMap.mMapContainer.getNextHighestDepth());
      BattleMap.mIslandContainer = BattleMap.mMapContainer.createEmptyMovieClip("islands", BattleMap.mMapContainer.getNextHighestDepth());
      BattleMap.mShipContainer = BattleMap.mMapContainer.createEmptyMovieClip("ships", BattleMap.mMapContainer.getNextHighestDepth());
      BattleMap.mPlayerContainer = BattleMap.mMapContainer.createEmptyMovieClip("playerShip", BattleMap.mMapContainer.getNextHighestDepth());
      BattleMap.mAboveShipContainer = BattleMap.mMapContainer.createEmptyMovieClip("aboveShip", BattleMap.mMapContainer.getNextHighestDepth());
      BattleMap.mSkyContainer = BattleMap.mScope.createEmptyMovieClip("sky", BattleMap.mScope.getNextHighestDepth());
      BattleMap.mHudContainer = BattleMap.mScope.createEmptyMovieClip("hudContainer", BattleMap.mScope.getNextHighestDepth());
      BattleMap.setupZones();
      MapGrid.init(BattleMap.mMapContainer);
      MapGrid.createMap(BattleMap.MAP_WIDTH, BattleMap.MAP_HEIGHT, BattleMap.GRID_WIDTH, BattleMap.GRID_HEIGHT);
      MapCamera.init(BattleMap.mMapContainer, com.poptropica.models.PopModelConst.__get__gameplayWidth(), com.poptropica.models.PopModelConst.__get__gameplayHeight(), BattleMap.MAP_INIT_X, BattleMap.MAP_INIT_Y, BattleMap.MAP_WIDTH, BattleMap.MAP_HEIGHT);
      MapCamera.addPlane(BattleMap.mSkyContainer, 1);
      var _loc1_ = BattleMap.mHudContainer.attachMovie("hudClip", "hudClip", BattleMap.mHudContainer.getNextHighestDepth());
      Hud.init(BattleMap.mBaseScope, BattleMap.mHudContainer, _loc1_, _loc1_.position);
      Hud.initPointer(BattleMap.mBaseScope.pointer);
      Hud.setAnchorDisplay(_loc1_.anchor);
      Hud.setMiniMap(_loc1_.miniMap);
      Hud.setMiniMapButton(_loc1_.mapButton);
      Hud.setDarknessOverlay(_loc1_.darkness);
      BattleMap.mMapButton.onRollOver = mx.utils.Delegate.create(BattleMap, BattleMap.setDefaultCursor);
      _loc1_.windDirection._visible = false;
      _loc1_.windLabelTxt._visible = false;
      Hud.setInfoButton(_loc1_.infoButton);
      ShipManager.init(BattleMap.mWaveContainer, BattleMap.mMapContainer, BattleMap.mPlayerContainer, BattleMap.mShipContainer, BattleMap.mAboveShipContainer);
      ShipManager.addEventListener("PlayerKilled", BattleMap.playerKilledEvent);
      ShipManager.addEventListener("PlayerReachedIsland", BattleMap.playerReachedIslandEvent);
      ShipManager.addEventListener("CrawfishDestroyed", BattleMap.crawfishDestroyedEvent);
      IslandManager.init(BattleMap.mIslandContainer);
      IslandManager.addEventListener("MoveToDock", BattleMap.moveToDockEvent);
      IslandManager.createIsland(new flash.geom.Point(40, 20), new flash.geom.Point(320, 366), "IslandCaribbean", "Parrot Port", 500, 400, {name: "CaribbeanPort", x: 1070, y: 1055}, 0);
      IslandManager.createIsland(new flash.geom.Point(34, 40), new flash.geom.Point(230, 384), "IslandMoroccan", "Golden Harbor", 600, 400, {name: "MoroccanPort", x: 1290, y: 1260}, 1);
      IslandManager.createIsland(new flash.geom.Point(30, 5), new flash.geom.Point(286, 366), "IslandOrleans", "Bouffant Bay", 500, 400, {name: "OrleansPort", x: 700, y: 1328}, 2);
      IslandManager.createIsland(new flash.geom.Point(11, 10), new flash.geom.Point(300, 435), "IslandChina", "Dragon Cove", 600, 500, {name: "ChinaPort", x: 1700, y: 1720}, 3);
      IslandManager.createIsland(new flash.geom.Point(8, 29), new flash.geom.Point(560, 220), "IslandOutpost", "Pirate Outpost", 600, 400, {name: "OutpostPort", x: 3877, y: 2515}, 4);
      IslandManager.createIsland(new flash.geom.Point(25, 21), new flash.geom.Point(450, 386), "IslandHome", "Fort Ridley", 700, 600, {name: "TradeMain", x: 1352, y: 1490}, 5);
      IslandManager.createIsland(new flash.geom.Point(15, 42), new flash.geom.Point(30, 242), "IslandTreasure", "Skullduggery Island", 300, 300, {name: "TreasurePort", x: 1292, y: 836}, 6);
      Sky.init(BattleMap.mSkyContainer);
      Hud.setMiniMapIslandPositions(IslandManager.getIslands());
      BattleMap.mLastIsland = IslandManager.getElementByID(_loc2_);
      BattleMap.mLastDockPosition = BattleMap.mLastIsland.getDockPosition();
      BattleMap.createPlayer();
      mx.events.EventDispatcher.initialize(BattleMap);
      MapGrid.generateRandomField(BattleMap.mIslandContainer, [{type: "booty"}], BattleMap.ZONE_ROCKY.min, BattleMap.ZONE_ROCKY.max, 18);
      BattleMap.createRocks();
      MapGrid.generateRandomField(BattleMap.mIslandContainer, [{scope: BattleMap.mAboveShipContainer, type: "storm"}, {type: "whirlpool"}, {density: 10, type: "booty"}], BattleMap.ZONE_STORMY.min, BattleMap.ZONE_STORMY.max, 5);
      MapGrid.generateRandomField(BattleMap.mIslandContainer, [{type: "booty"}], BattleMap.ZONE_MONSTER.min, BattleMap.ZONE_MONSTER.max, 20);
   }
   static function setTradeInterface(interfaceClip)
   {
      BattleMap.TRADE_INTERFACE = interfaceClip;
      Hud.setInterface(interfaceClip);
   }
   static function useWarbird()
   {
      trace("BattleMap :: using warbird");
      BattleMap.TRADE_DATA.player.ship.sType.id = 6;
      BattleMap.TRADE_DATA.player.ship.cannons = 5;
      BattleMap.TRADE_DATA.player.ship.sailSpeed = 13;
      BattleMap.TRADE_DATA.player.ship.fireSpeed = 3;
      BattleMap.TRADE_DATA.player.ship.life = 180;
      var _loc1_ = ShipManager.getPlayerShip();
      _loc1_.setData(BattleMap.TRADE_DATA.player.ship);
   }
   static function createPlayer()
   {
      var _loc1_ = BattleMap.TRADE_DATA.player;
      ShipManager.createShip(BattleMap.getPlayerStartingPosition(), true, "Player", _loc1_.ship);
      Hud.setCannonDisplay(_loc1_.ship.cannons, "cannonUIClip");
      var _loc2_ = ShipManager.getPlayerShip();
      if(BattleMap.mLastDockPosition != undefined)
      {
         _loc2_.setMapPosition(BattleMap.mLastDockPosition);
      }
      MapCamera.setTarget(BattleMap.mMapContainer, _loc2_);
      ShipManager.raiseAnchor(false);
   }
   static function resetPlayer()
   {
      Hud.setDarkLevel(false, true);
      var _loc1_ = ShipManager.getPlayerShip();
      _loc1_.reset();
      if(BattleMap.mLastDockPosition != undefined)
      {
         _loc1_.setMapPosition(BattleMap.mLastDockPosition);
      }
      else
      {
         _loc1_.setNode(BattleMap.getPlayerStartingPosition(), true);
      }
      ShipManager.raiseAnchor(false);
   }
   static function respawnPlayer()
   {
      ShipManager.removeAllShips(true);
      BattleMap.resetPlayer();
   }
   static function getPlayerCargoValue()
   {
      return BattleMap.TRADE_DATA.player.gold / BattleMap.MAX_GOLD;
   }
   static function exitMap() /*: 4 */
   {
      BattleMap.mLastDockPosition = BattleMap.mTempDockPosition.clone();
      BattleMap.dispatchEvent({type: "ExitMap", island: BattleMap.mLastIsland, dockPosition: BattleMap.mLastDockPosition});
   }
   static function start()
   {
      trace("BattleMap :: start()");
      var _loc4_ = ShipManager.getPlayerShip();
      var _loc3_ = _loc4_.getData();
      var msg = "Get ready to set sail! Use the <FONT COLOR='#EDD0A4'>SPACEBAR</FONT> to raise and lower your anchor. Click the <FONT COLOR='#EDD0A4'>MOUSE</FONT> to aim and fire your cannons.";
      if(_loc3_.totalCannons == 0)
      {
         msg = "Get ready to set sail! Use the <FONT COLOR='#EDD0A4'>SPACEBAR</FONT> to raise and lower your anchor.";
      }
      var _loc2_ = function()
      {
         Hud.doMessage(msg, true, Hud.POPUP_INTRO);
      };
      _global.setTimeout(mx.utils.Delegate.create(BattleMap, _loc2_), 500);
      BattleMap.update();
   }
   static function beginGame()
   {
      BattleMap.mMapButton.onPress = mx.utils.Delegate.create(BattleMap, BattleMap.mapPressEvent);
      BattleMap.mMapButton.onRelease = mx.utils.Delegate.create(BattleMap, BattleMap.mapReleaseEvent);
      BattleMap.mKeyListener = new Object();
      BattleMap.mKeyListener.onKeyDown = mx.utils.Delegate.create(BattleMap, BattleMap.keyPressEvent);
      BattleMap.mKeyListener.onKeyUp = mx.utils.Delegate.create(BattleMap, BattleMap.keyReleaseEvent);
      Key.addListener(BattleMap.mKeyListener);
      BattleMap.mScope.onEnterFrame = mx.utils.Delegate.create(BattleMap, BattleMap.update);
      BattleMap.allowMessages(true);
      ShipManager.start();
   }
   static function pauseGame(pause)
   {
      if(pause == undefined)
      {
         pause = true;
      }
      BattleMap.mPaused = pause;
      if(BattleMap.mPaused && BattleMap.mWindTimer != null)
      {
         _global.clearTimeout(BattleMap.mWindTimer);
         BattleMap.mWindTimer = null;
      }
      else if(BattleMap.mWindTimer == null && BattleMap.mWindEnabled)
      {
         BattleMap.updateWind();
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
         IslandManager.addDisplayElement("IslandTreasure", BattleMap.mAboveShipContainer, "fogRevealed");
      }
      else
      {
         IslandManager.lockIsland("IslandTreasure");
         IslandManager.setVisible("IslandTreasure", false);
         IslandManager.addDisplayElement("IslandTreasure", BattleMap.mAboveShipContainer, "fogHidden");
      }
   }
   static function setTutorialEvents(events)
   {
      BattleMap.mTutorialEvents = events;
   }
   static function checkTutorialEvent(eventName) /*: 5 2 */
   {
      var _loc1_ = BattleMap.mTutorialEvents[eventName];
      if(!_loc1_.complete && BattleMap.mAllowMessages)
      {
         BattleMap.dispatchEvent({type: "TutorialEvent", event: eventName});
         BattleMap.mTutorialEvents[eventName].complete = true;
         Hud.doMessage(_loc1_.message, true);
      }
   }
   static function checkTutorialEventComplete(eventName)
   {
      return BattleMap.mTutorialEvents[eventName].complete;
   }
   static function allowMessages(allow)
   {
      if(allow == undefined)
      {
         allow = true;
      }
      BattleMap.mAllowMessages = allow;
   }
   static function createRocks() /*: 7 */
   {
      var _loc3_ = [{x: 45, y: 28, type: 2}, {x: 46, y: 31, type: 3}, {x: 33, y: 34, type: 4}, {x: 28, y: 35, type: 2}, {x: 40, y: 35, type: 4}, {x: 43, y: 36, type: 3}, {x: 31, y: 37, type: 1}, {x: 37, y: 37, type: 2}, {x: 39, y: 39, type: 1}, {x: 46, y: 41, type: 3}, {x: 31, y: 43, type: 1}, {x: 48, y: 43, type: 1}, {x: 41, y: 44, type: 4}, {x: 27, y: 45, type: 2}, {x: 29, y: 46, type: 4}, {x: 39, y: 46, type: 2}, {x: 33, y: 47, type: 1}, {x: 26, y: 48, type: 1}, {x: 43, y: 48, type: 1}, {x: 47, y: 48, type: 4}];
      var _loc2_ = undefined;
      for(var _loc1_ = 0; _loc1_ < _loc3_.length; _loc1_++)
      {
         _loc2_ = _loc3_[_loc1_];
         new mapElement.Rocks(BattleMap.mIslandContainer, new flash.geom.Point(_loc2_.x, _loc2_.y), "rocks" + _loc2_.type);
      }
   }
   static function getPlayerStartingPosition()
   {
      if(BattleMap.mLastIsland != undefined && BattleMap.mLastIsland != null)
      {
         _loc2_ = BattleMap.mLastIsland.getGridPosition();
         _loc1_ = MapGrid.getClosestNodeAtDistance(_loc2_, 1);
      }
      if(_loc1_ == undefined || _loc1_ == null)
      {
         _loc1_ = new flash.geom.Point(BattleMap.DEFAULT_PLAYER_START_X, BattleMap.DEFAULT_PLAYER_START_Y);
      }
      return _loc1_;
   }
   static function setDefaultCursor()
   {
      Hud.setPointer("target");
   }
   static function update()
   {
      if(!BattleMap.mPaused)
      {
         ShipManager.update(BattleMap.mBlockPlayerRotation);
         MapCamera.followTarget();
         BattleMap.updatePlayerPosition();
         BattleMap.updateVisibleNodes();
      }
   }
   static function updateWind()
   {
      BattleMap.mWindEnabled = true;
      BattleMap.setWind(utils.Utils.getRandomNumber(BattleMap.MIN_WIND_SPEED, BattleMap.MAX_WIND_SPEED), utils.Utils.getRandomNumber(0, 360));
      BattleMap.mWindTimer = _global.setTimeout(BattleMap.updateWind, utils.Utils.getRandomNumber(BattleMap.MIN_WIND_UPDATE_TIME, BattleMap.MAX_WIND_UPDATE_TIME));
   }
   static function setWind(magnitude, direction)
   {
      BattleMap.mWindMagnitude = magnitude;
      BattleMap.mWindDirection = direction;
      Hud.setWind(magnitude, direction);
      var _loc4_ = Math.sin(direction * 0.017453292519943295) * magnitude;
      var _loc3_ = Math.cos(direction * 0.017453292519943295) * magnitude * -1;
      ShipManager.setWind(new flash.geom.Point(_loc4_, _loc3_));
   }
   static function moveToDockEvent(e)
   {
      BattleMap.mTempDockPosition = e.position;
      trace("mLastDockPosition: " + BattleMap.mLastDockPosition);
      ShipManager.movePlayerToPosition(e.position, e.mapElement);
   }
   static function playerReachedIslandEvent(e)
   {
      trace("Player Reached Island");
      BattleMap.mLastIsland = e.mapElement;
      BattleMap.exitMap();
   }
   static function playerKilledEvent(e)
   {
      trace("Game OVer MAn, Game OVer!");
      BattleMap.blockPlayerRotation(false);
      _global.clearTimeout(BattleMap.mCrawfishFinale);
      var _loc2_ = ShipManager.getPlayerShip();
      _loc2_.setInvincible(false);
      BattleMap.pauseGame();
      Hud.doMessage("Your ship was sunk! You've lost Doubloons and cargo and will be sent back to port. Better luck next time.", true, Hud.POPUP_GAMEOVER);
   }
   static function crawfishDestroyedEvent(e) /*: 5 0 */
   {
      trace("BattleMap :: Crawfish Destroyed!");
      Hud.setPointer("busy");
      BattleMap.blockPlayerRotation(true);
      var _loc2_ = function() /*: 3 */
      {
         var _loc1_ = ShipManager.getPlayerShip();
         _loc1_.setInvincible(false);
         BattleMap.doTrackingEvent("CrawfishDefeated", "Map");
         BattleMap.blockPlayerRotation(false);
         ShipManager.removeCaptainCrawfish(e.ship);
         BattleMap.dispatchEvent({type: "CrawfishDefeated"});
         Hud.doMessage("You've defeated Captain Crawfish!", true, Hud.POPUP_WIN);
      };
      BattleMap.mCrawfishFinale = _global.setTimeout(_loc2_, 5000);
   }
   static function updateVisibleNodes(forceUpdate)
   {
      var _loc1_ = MapGrid.getCenterNode();
      if(!BattleMap.mCenterNode.equals(_loc1_) || forceUpdate)
      {
         MapGrid.displayNodesInRange(_loc1_);
         _loc2_ = ShipManager.getPlayerZone();
         if(_loc2_.name != BattleMap.ZONE_STORMY.name)
         {
            Sky.update(MapGrid.getCenterPosition());
         }
         BattleMap.mCenterNode = _loc1_.clone();
      }
   }
   static function blockPlayerRotation(block)
   {
      if(block == undefined)
      {
         block = true;
      }
      BattleMap.mBlockPlayerRotation = block;
   }
   static function doTrackingEvent(choice, subChoice)
   {
      trace("BattleMap :: doTrackingEvent( " + arguments + " )");
      BattleMap.mBaseScope.trackCampaign("", "SkullduggeryEvent", choice, subChoice);
   }
   static function updatePlayerPosition()
   {
      var _loc2_ = MapGrid.getMapPosition();
      var _loc3_ = ShipManager.getPlayerShip();
      var _loc4_ = _loc3_.getMapPosition();
      var _loc1_ = MapGrid.getNodeFromPosition(_loc4_.x, _loc4_.y);
      if(_loc1_.x >= 0 && _loc1_.x <= BattleMap.GRID_WIDTH && _loc1_.y >= 0 && _loc1_.y <= BattleMap.GRID_HEIGHT)
      {
         if(!_loc1_.equals(BattleMap.mPlayerPosition))
         {
            BattleMap.mPlayerPosition = _loc1_.clone();
            _loc4_ = new flash.geom.Point(_loc2_.x + com.poptropica.models.PopModelConst.__get__gameplayWidth() * 0.5, _loc2_.y + com.poptropica.models.PopModelConst.__get__gameplayHeight() * 0.5);
            Hud.updatePosition(_loc1_);
            ShipManager.updatePlayerPosition(_loc1_);
         }
      }
   }
   static function mapPressEvent()
   {
      if(!BattleMap.mPaused)
      {
         ShipManager.mousePressEvent();
      }
   }
   static function mapReleaseEvent()
   {
      if(!BattleMap.mPaused)
      {
         ShipManager.mouseReleaseEvent();
      }
   }
   static function keyPressEvent()
   {
      if(!BattleMap.mPaused)
      {
         if(Key.getCode() == 32)
         {
            ShipManager.spacePressEvent();
         }
      }
   }
   static function keyReleaseEvent()
   {
      if(!BattleMap.mPaused)
      {
         if(Key.getCode() == 32)
         {
            ShipManager.spaceReleaseEvent();
         }
      }
   }
   static function setupZones()
   {
      BattleMap.ZONE_LAWLESS = new Object();
      BattleMap.ZONE_LAWLESS.min = new flash.geom.Point(0, 25);
      BattleMap.ZONE_LAWLESS.max = new flash.geom.Point(19, 50);
      BattleMap.ZONE_LAWLESS.name = "Lawless";
      BattleMap.ZONE_MONSTER = new Object();
      BattleMap.ZONE_MONSTER.min = new flash.geom.Point(0, 0);
      BattleMap.ZONE_MONSTER.max = new flash.geom.Point(23, 11);
      BattleMap.ZONE_MONSTER.name = "Monster";
      BattleMap.ZONE_ROCKY = new Object();
      BattleMap.ZONE_ROCKY.min = new flash.geom.Point(26, 30);
      BattleMap.ZONE_ROCKY.max = new flash.geom.Point(50, 50);
      BattleMap.ZONE_ROCKY.name = "Rocky";
      BattleMap.ZONE_STORMY = new Object();
      BattleMap.ZONE_STORMY.min = new flash.geom.Point(27, 0);
      BattleMap.ZONE_STORMY.max = new flash.geom.Point(50, 15);
      BattleMap.ZONE_STORMY.name = "Stormy";
      BattleMap.ZONE_NEUTRAL = new Object();
      BattleMap.ZONE_NEUTRAL.name = "Neutral";
      BattleMap.ZONES = new Array(BattleMap.ZONE_LAWLESS, BattleMap.ZONE_MONSTER, BattleMap.ZONE_ROCKY, BattleMap.ZONE_STORMY);
   }
}
