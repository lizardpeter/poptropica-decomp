function setOverlay()
{
   createEmptyMovieClip("overlay", getNextHighestDepth());
   var _loc2_ = new MovieClipLoader();
   var _loc1_ = new Object();
   _loc2_.addListener(_loc1_);
   _loc2_.loadClip("scenes/islandCryptid/assets/darkOverlay.swf", overlay);
   _loc1_.onLoadInit = function()
   {
      if(char.avatar.checkEvent("cryptid_usedMatches"))
      {
         overlay.holdingLantern = true;
      }
      overlay.onEnterFrame = moveOverlay;
   };
}
function moveOverlay()
{
   this._x += (_xmouse - this._x) / 8;
   this._y += (_ymouse - this._y) / 8;
   if(this._x + _root.camera._x > stageWidth)
   {
      this._x = stageWidth - _root.camera._x;
   }
   else if(this._x + _root.camera._x < 0)
   {
      this._x = -_root.camera._x;
   }
   if(this._y + _root.camera._y > stageHeight)
   {
      this._y = stageHeight - _root.camera._y;
   }
   else if(this._y + _root.camera._y < 0)
   {
      this._y = -_root.camera._y;
   }
   if(this.holdingLantern)
   {
      hand = char.avatar.hand1;
      arm = char.avatar.arm1;
      hand._x = char.dir * (this._x - char._x - char.avatar._x) / 0.36;
      hand._y = (this._y - char._y - char.avatar._y) / 0.36;
      dx = hand._x - arm._x;
      dy = hand._y - arm._y;
      d = Math.sqrt(dx * dx + dy * dy);
      maxArmLength = d / 4;
      if(maxArmLength > 80)
      {
         maxArmLength = 80;
      }
      if(d > maxArmLength)
      {
         radians = Math.atan2(dy, dx);
         hand._x = arm._x + maxArmLength * Math.cos(radians);
         hand._y = arm._y + maxArmLength * Math.sin(radians);
      }
   }
}
function setKiteHolder()
{
   if(char.avatar.FunBrain_so.data.cryptidKiteFrame)
   {
      kiteHolder.createEmptyMovieClip("kite", 1);
      kiteHolder.kite.loadMovie("scenes/islandCryptid/assets/kite.swf");
   }
}
function startup(mapType) /*: 7 6 */
{
   mMapType = mapType;
   BASE_SCOPE = _root;
   mScenes = new Array();
   mQuitScenes = new Array();
   mScenes[MAP_TYPE_JEEP] = "JeepMap";
   mScenes[MAP_TYPE_HELICOPTER] = "HelicopterMap";
   mScenes[MAP_TYPE_MOTORCYCLE] = "MotorcycleMap";
   mScenes[MAP_TYPE_SUBMARINE] = "SubmarineMap";
   mScenes[MAP_TYPE_BOAT] = "BoatMap";
   mQuitScenes[MAP_TYPE_JEEP] = {name: "MansionExterior", x: 4087, y: 1015};
   mQuitScenes[MAP_TYPE_HELICOPTER] = {name: "MansionExterior", x: 4087, y: 1015};
   mQuitScenes[MAP_TYPE_MOTORCYCLE] = {name: "MansionExterior", x: 4087, y: 1015};
   mQuitScenes[MAP_TYPE_SUBMARINE] = {name: "MansionExterior", x: 4087, y: 1015};
   mQuitScenes[MAP_TYPE_BOAT] = {name: "MansionExterior", x: 4087, y: 1015};
   utils.SceneUtils.init(BASE_SCOPE, this);
   utils.SceneUtils.addEventListener("CharLoadComplete", Delegate.create(this, sceneReady));
   utils.SceneUtils.createSceneShell();
}
function sceneReady()
{
   CHAR_SCOPE = this.scene.char;
   SCENE_SCOPE = this.scene;
   SCENE_SCOPE.pauseGame = Delegate.create(this, pauseGame);
   SCENE_SCOPE.resumeGame = Delegate.create(this, resumeGame);
   SCENE_SCOPE.doQuit = Delegate.create(this, doQuit);
   SCENE_SCOPE.doRetry = Delegate.create(this, doRetry);
   if(mMapType == MAP_TYPE_HELICOPTER)
   {
      SCENE_SCOPE.finishComm = Delegate.create(this, finishComm);
   }
   LSO = SharedObject.getLocal("Char", "/");
   createMap();
}
function createMap()
{
   switch(mMapType)
   {
      case MAP_TYPE_JEEP:
         mMap = new jeep.JeepMap(BASE_SCOPE, this, LSO.data["CryptidMapType" + mMapType + "_locationX"], LSO.data["CryptidMapType" + mMapType + "_locationY"]);
         mMap.addEventListener("GoatsInPosition", Delegate.create(this, goatsInPositionEvent));
         if(CHAR_SCOPE.avatar.checkEvent("cryptid_seekingOutcrop"))
         {
            <jeep.JeepMap>(mMap).showOutCrop();
         }
         if(LSO.data.CryptidMapType0_goatsReady || CHAR_SCOPE.avatar.checkEvent("cryptid_revealedChupacabra"))
         {
            <jeep.JeepMap>(mMap).showGoats();
         }
         SCENE_SCOPE.roomNo = 377;
         break;
      case MAP_TYPE_MOTORCYCLE:
         mMap = new motorcycle.MotorcycleMap(BASE_SCOPE, this, LSO.data["CryptidMapType" + mMapType + "_locationX"], LSO.data["CryptidMapType" + mMapType + "_locationY"]);
         <motorcycle.MotorcycleMap>(mMap).showDirections(CHAR_SCOPE.avatar.checkItem(directionsNum));
         SCENE_SCOPE.roomNo = 386;
         break;
      case MAP_TYPE_HELICOPTER:
         mMap = new helicopter.HelicopterMap(BASE_SCOPE, this, LSO.data["CryptidMapType" + mMapType + "_locationX"], LSO.data["CryptidMapType" + mMapType + "_locationY"]);
         SCENE_SCOPE.roomNo = 365;
         break;
   }
   mMap.addEventListener("ExitMap", Delegate.create(this, exitMapEvent));
   mMap.addEventListener("TutorialEvent", Delegate.create(this, tutorialEventComplete));
   prepareMap(mMap);
   mMap.start();
}
function tutorialEventComplete(e)
{
   LSO.data["Map_tutorial_" + e.event] = true;
   LSO.flush();
}
function goatsInPositionEvent()
{
   trace("GOATS IN MAP POSITION!");
   LSO.data.CryptidMapType0_goatsReady = true;
   LSO.flush();
}
function exitMapEvent(e)
{
   trace("Exiting Map! " + [e.scene.name, e.scene.x, e.scene.y] + " starting position : " + e.position + ("CryptidMapType" + mMapType + "_locationX"));
   LSO.data["CryptidMapType" + mMapType + "_locationX"] = e.position.x;
   LSO.data["CryptidMapType" + mMapType + "_locationY"] = e.position.y;
   if(mMapType == MAP_TYPE_MOTORCYCLE)
   {
      trace(" in water : " + e.scene.water);
      LSO.data.motorcycleInRiver = e.scene.water;
   }
   LSO.flush();
   CHAR_SCOPE.loadScene(e.scene.name, e.scene.x, e.scene.y);
}
function pauseGame()
{
   mMap.pauseGame(true);
}
function resumeGame()
{
   mMap.pauseGame(false);
}
function doQuit()
{
   var _loc1_ = mQuitScenes[mMapType];
   CHAR_SCOPE.loadScene(_loc1_.name, _loc1_.x, _loc1_.y);
}
function doRetry()
{
   CHAR_SCOPE.loadScene(mScenes[mMapType]);
}
function finishComm()
{
   trace("FINISH COMM!");
   <helicopter.HelicopterMap>(mMap).finishComm();
}
function prepareMap(map)
{
   utils.Logger.log("Preparing Motorcycle Map", utils.Logger.ALL);
}
flyerNum = 230;
moneyNum = 231;
drinkNum = 232;
shearsNum = 233;
ropeNum = 234;
cuttersNum = 235;
doorNum = 236;
directionsNum = 237;
lanternNum = 238;
matchesNum = 239;
hookNum = 240;
shellsNum = 241;
cameraNum = 242;
photoNum = 243;
dartsNum = 244;
whistleNum = 245;
rowboatNum = 246;
submarineNum = 247;
furNum = 248;
toothNum = 249;
trackNum = 250;
kiteNum = 251;
medallionNum = 1016;
stageWidth = 640;
stageHeight = 480;
maxArmLength = 80;
var mMap;
var mMapType;
var MAP_TYPE_JEEP = 0;
var MAP_TYPE_HELICOPTER = 1;
var MAP_TYPE_MOTORCYCLE = 2;
var MAP_TYPE_SUBMARINE = 3;
var MAP_TYPE_BOAT = 4;
var mScenes;
var mQuitScenes;
var BASE_SCOPE;
var CHAR_SCOPE;
var SCENE_SCOPE;
var LSO;
startup(MAP_TYPE_MOTORCYCLE);
