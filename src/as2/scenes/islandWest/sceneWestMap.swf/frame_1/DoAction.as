function loadTumbleweed()
{
   bg.createEmptyMovieClip("tumbleweed", 10);
   bg.tumbleweed.loadMovie("scenes/islandWest/assets/tumbleweed.swf");
   bg.createEmptyMovieClip("debris", 11);
   bg.debris.loadMovie("scenes/islandWest/assets/debris.swf");
}
function startup(mapType) /*: 7 6 */
{
   mMapType = mapType;
   BASE_SCOPE = _root;
   mScenes = new Array();
   mQuitScenes = new Array();
   mScenes[MAP_TYPE_HORSE] = "HorseMap";
   mScenes[MAP_TYPE_WEST_MAP] = "WestMap";
   mQuitScenes[MAP_TYPE_HORSE] = {name: "MansionExterior", x: 4087, y: 1015};
   utils.SceneUtils.init(BASE_SCOPE, this);
   utils.SceneUtils.addEventListener("CharLoadComplete", Delegate.create(this, sceneReady));
   utils.SceneUtils.createSceneShell();
}
function sceneReady()
{
   CHAR_SCOPE = this.scene.char;
   SCENE_SCOPE = this.scene;
   SCENE_SCOPE.pauseGame = Delegate.create(this, pauseGame);
   SCENE_SCOPE.unPauseGame = Delegate.create(this, unPauseGame);
   SCENE_SCOPE.doQuit = Delegate.create(this, doQuit);
   SCENE_SCOPE.doRetry = Delegate.create(this, doRetry);
   SCENE_SCOPE.doStart = Delegate.create(this, doStart);
   SCENE_SCOPE.roomNo = 416;
   LSO = SharedObject.getLocal("Char", "/");
   createMap();
}
function createMap()
{
   switch(mMapType)
   {
      case MAP_TYPE_HORSE:
         mMap = new horse.HorseMap(BASE_SCOPE, this);
         if(LSO.data.westMapStartPending)
         {
            LSO.data.westMapStartPending = false;
            LSO.flush();
            mMap.start();
         }
         else
         {
            BASE_SCOPE.popup("West/promo/start.swf");
         }
         break;
      case MAP_TYPE_WEST_MAP:
         mMap = new westMap.WestMap(BASE_SCOPE, this, LSO.data.WestMap_location);
         if(CHAR_SCOPE.avatar.checkEvent("west_gotHideoutMap1") && CHAR_SCOPE.avatar.checkEvent("west_gotHideoutMap2"))
         {
            <westMap.WestMap>(mMap).showHideout();
         }
         if(CHAR_SCOPE.avatar.checkItem(goldMapNum))
         {
            <westMap.WestMap>(mMap).showGoldPanning();
         }
         if(CHAR_SCOPE.avatar.checkItem(lassoNum))
         {
            <westMap.WestMap>(mMap).allowLasso();
         }
         if(LSO.data.WestMap_trackCalf)
         {
            LSO.data.WestMap_trackCalf = false;
            <westMap.WestMap>(mMap).setupCalfTracking();
         }
         else if(LSO.data.WestMap_corral)
         {
            LSO.data.WestMap_corral = false;
            <westMap.WestMap>(mMap).setupCorralling();
         }
         else if(LSO.data.WestMap_confrontation)
         {
            LSO.data.WestMap_confrontation = false;
            <westMap.WestMap>(mMap).setupConfrontation();
         }
         else if(LSO.data.WestMap_finale)
         {
            LSO.data.WestMap_finale = false;
            <westMap.WestMap>(mMap).setupFinale();
         }
         LSO.data.userData.horseData.inHorse = true;
         LSO.flush();
         mMap.start();
         break;
   }
   mMap.addEventListener("ExitMap", Delegate.create(this, exitMapEvent));
   mMap.addEventListener("TutorialEvent", Delegate.create(this, tutorialEventComplete));
}
function tutorialEventComplete(e)
{
   LSO.data["Map_tutorial_" + e.event] = true;
   LSO.flush();
}
function cowsInPositionEvent()
{
   LSO.data.WestMapType0_cowsReady = true;
   LSO.flush();
}
function exitMapEvent(e)
{
   LSO.data["WestMapType" + mMapType + "_locationX"] = e.position.x;
   LSO.data["WestMapType" + mMapType + "_locationY"] = e.position.y;
   LSO.flush();
   CHAR_SCOPE.loadScene(e.scene.name, e.scene.x, e.scene.y);
}
function pauseGame()
{
   trace("pause game");
   mMap.pauseGame(true);
}
function unPauseGame()
{
   trace("unpause game");
   mMap.pauseGame(false);
}
function doStart()
{
   doRetry();
}
function doQuit()
{
   LSO.data.WestMap_finale = false;
   LSO.flush();
   CHAR_SCOPE.loadScene(mScenes[mMapType]);
}
function doRetry()
{
   LSO.data.WestMap_finale = true;
   LSO.flush();
   CHAR_SCOPE.loadScene(mScenes[mMapType]);
}
letterNum = 260;
oilNum = 261;
panNum = 262;
keyNum = 263;
badgeNum = 264;
portraitNum = 265;
peaGunNum = 266;
spudGunNum = 267;
goldMapNum = 268;
lassoNum = 269;
saddleNum = 270;
nuggetNum = 271;
tonicsNum = 272;
hideoutMapNum = 273;
tulipNum = 274;
costumeNum = 275;
whistleNum = 276;
medallionNum = 1017;
var mMap;
var mMapType;
var MAP_TYPE_HORSE = 0;
var MAP_TYPE_WEST_MAP = 1;
var mScenes;
var mQuitScenes;
var BASE_SCOPE;
var CHAR_SCOPE;
var SCENE_SCOPE;
var LSO;
startup(MAP_TYPE_WEST_MAP);
