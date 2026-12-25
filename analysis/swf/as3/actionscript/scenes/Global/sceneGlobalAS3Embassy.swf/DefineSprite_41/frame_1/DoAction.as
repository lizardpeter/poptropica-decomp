function startup()
{
   log("******* startup embassy 2.8 ********");
   _lsoData = new Object();
   this.onEnterFrame = update;
}
function update()
{
   log("******* frame : " + _root._currentframe);
   if(_root._currentframe < 3)
   {
      if(_root._currentframe == 2)
      {
         initChars();
      }
      else
      {
         _root.nextFrame();
      }
   }
}
function initChars()
{
   log("******* initChars");
   initCharRetryCount++;
   if(avatar != null || initCharRetryCount > 15)
   {
      log("OUR AVATAR " + avatar + " after " + initCharRetryCount + " tries");
      _root.char = char;
      _root.avatar = avatar;
      delete this.onEnterFrame;
      _root.nextFrame();
   }
}
function init()
{
   log("******* init");
}
function init2()
{
   log("******* init2");
   loadIslandNames();
}
function loadIslandNames()
{
   var _loc3_ = new LoadVars();
   var _loc2_ = new LoadVars();
   _loc2_.onLoad = storeIslandNames;
   if(!_loc3_.sendAndLoad(_root.getPrefix() + "/get_island_names.php",_loc2_))
   {
      trace("WARNING! Could not load island Names from /get_island_names.php");
      create();
   }
}
function storeIslandNames(success)
{
   var _loc7_;
   var _loc8_;
   var _loc4_;
   var _loc5_;
   var _loc3_;
   if(success)
   {
      _loc7_ = new asLib.JSON();
      _loc8_ = FriendsModel.getInstance().islandNames.concat();
      _loc4_ = _loc7_.parse(this.json);
      _loc5_ = _loc4_.length;
      _loc3_ = 0;
      while(_loc3_ < _loc5_)
      {
         islandNames.push(_loc4_[_loc3_].name);
         _loc3_ = _loc3_ + 1;
      }
   }
   var _loc6_;
   if(!utils.ArrayUtils.searchArray(_root.island,islandNames))
   {
      _loc6_ = _root.island + "_as3";
      if(utils.ArrayUtils.searchArray(_loc6_,islandNames))
      {
         _root.avatar.updateIslandData(_loc6_);
      }
      else
      {
         trace("AS3Embassy storeIslandNames() could find neither " + _root.island + " nor " + _loc6_ + " in the list [" + islandNames + "]");
      }
   }
   create();
}
function create()
{
   log("******* create");
   storeLookOnChar();
   _root.closePopup2 = Delegate.create(this,fnClosePopup);
   _root.closePopup = Delegate.create(this,fnClosePopup);
   _popController = com.poptropica.controllers.PopController.getInstance();
   _lso = readLSO("Char",false);
   _lsoData = _lso.data;
   var _loc4_ = readLSO("TransitToken",true);
   _loc4_.data.look = getLook();
   _loc4_.data.isGuest = true;
   if(_lsoData.login != null)
   {
      _loc4_.data.login = _lsoData.login;
      _loc4_.data.pass_hash = _lsoData.password;
      _loc4_.data.dbid = _lsoData.dbid;
      if(_lsoData.Registred)
      {
         _loc4_.data.isGuest = false;
      }
   }
   if(_loc4_.data.fromLogin)
   {
      log("From login and nextIsland is " + _loc4_.data.prevScene);
      _loc4_.data.fromLogin = false;
      if(_loc4_.data.prevScene)
      {
         if(_loc4_.data.prevScene.indexOf(".") > -1)
         {
            _loc4_.data.loadAS3 = false;
         }
      }
      else
      {
         _loc4_.data.loadAS3 = true;
      }
   }
   else if(_loc4_.data.popURL)
   {
      log("Visit internal link : " + url);
      setTokenDestinationToOrigin();
      visitInternalLink(_loc4_.data.popURL);
      _loc4_.data.popURL = null;
   }
   else
   {
      log("Embassy checks next scene: " + _loc4_.data.nextScene);
      if(_loc4_.data.nextScene)
      {
         if(_loc4_.data.nextScene.indexOf(".") > -1)
         {
            log("Embassy loads an AS3 scene: " + _loc4_.data.nextScene);
            loadAS3Scene(_loc4_.data.nextScene,_loc4_.data.destX,_loc4_.data.destY,_loc4_.data.destDirection);
         }
         else if("GlobalAS3Embassy" == _loc4_.data.nextScene)
         {
            log("already in the embassy...we\'ve probably loaded another section directly.");
            setTokenDestinationToOrigin();
            loadAS3Scene(_loc4_.data.nextScene,_loc4_.data.destX,_loc4_.data.destY,_loc4_.data.destDirection);
         }
         else
         {
            log("loadScene : for params " + _loc4_.data.nextScene + " " + _loc4_.data.nextX + " " + _loc4_.data.nextY + " " + _loc4_.data.nextIsland);
            loadScene(_loc4_.data.nextScene,_loc4_.data.nextX,_loc4_.data.nextY,_loc4_.data.nextIsland);
         }
      }
      else
      {
         log("No transit token destination.  Must be at login or figuring out destination in as3!");
         loadAS3Scene();
      }
   }
   _loc4_.flush();
   var _loc9_;
   var _loc8_;
   var _loc7_;
   var _loc5_;
   var _loc6_;
   var _loc3_;
   if(_lsoData.inventory && _lsoData.inventory.Custom)
   {
      _loc9_ = _lsoData.inventory.Custom;
      if(_lsoData.inventory.Early == undefined)
      {
         _lsoData.inventory.Early = [];
      }
      _loc8_ = _lsoData.inventory.Early;
      _loc7_ = com.poptropica.models.PopModel.getInstance().getArrayOfIslandNames();
      for(var _loc11_ in _loc9_)
      {
         _loc5_ = _loc9_[_loc11_];
         _loc6_ = false;
         for(var _loc10_ in _loc8_)
         {
            if(_loc8_[_loc10_] == _loc5_)
            {
               _loc6_ = true;
               break;
            }
         }
         if(!_loc6_)
         {
            for(_loc10_ in _loc7_)
            {
               _loc3_ = _loc7_[_loc10_];
               if(_loc3_ != "Home")
               {
                  if(_lsoData.inventory[_loc3_] == undefined)
                  {
                     _lsoData.inventory[_loc3_] = [];
                  }
                  _lsoData.inventory[_loc3_].push(_loc5_);
               }
            }
         }
      }
      _lsoData.inventory.Custom = null;
      delete _lsoData.inventory.Custom;
      _lso.flush();
   }
}
function setTokenDestinationToOrigin()
{
   var _loc1_ = readLSO("TransitToken",false);
   log("When we return to the embassy, we will load the scene : " + _loc1_.data.prevScene + " at position : " + _loc1_.data.prevX + "," + _loc1_.data.prevY + " : transitToken.data.prevDirection : " + _loc1_.data.prevDirection);
   _loc1_.data.nextScene = _loc1_.data.prevScene;
   _loc1_.data.nextX = _loc1_.data.prevX;
   _loc1_.data.nextY = _loc1_.data.prevY;
   _loc1_.data.nextDirection = _loc1_.data.prevDirection;
   _loc1_.flush();
   readLSO("TransitToken",true);
}
function forceLoadAS3Scene(scene, x, y, dir)
{
   var _loc1_ = readLSO("TransitToken",false);
   _loc1_.data.nextScene = scene;
   _loc1_.data.nextX = x;
   _loc1_.data.nextY = y;
   _loc1_.data.nextDirection = dir;
   _loc1_.flush();
   loadAS3Scene(scene,x,y,dir);
}
function loadAS3Scene(scene, x, y, dir)
{
   log("loadAS3Scene(): " + scene + " loc " + x + "," + y + " dir " + dir);
   var _loc3_ = readLSO("TransitToken",true);
   _loc3_.data.punched = true;
   _loc3_.flush();
   _root.createEmptyMovieClip("loader_mc3",_root.getNextHighestDepth());
   var _loc2_ = "/game/";
   if(_root.cmg_iframe == "1")
   {
      _loc2_ += "?cmg_iframe=1";
   }
   _root.loader_mc3.getURL(_loc2_,"_self");
}
function getReturnToGameBitmap()
{
   var _loc4_ = SharedObject.getLocal("TransitToken","/");
   var _loc3_ = utils.ProxyUtils.getIslandFromAS3Scene(_loc4_.data.prevScene);
   if(!_loc4_.data.prevScene)
   {
      _loc3_ = _root.island;
   }
   var _loc2_ = _loc3_ + "SnapShot";
   log("loading bitmap : " + _loc2_);
   return flash.display.BitmapData.loadBitmap(_loc2_);
}
function sendSceneVisit(fullyQualifiedScene)
{
   return undefined;
}
function handleSceneVisit()
{
   log("Scene visit sent! " + arguments.length + " args: " + arguments.toString());
}
function showTravelMap()
{
   _root.popup("travelmap.swf",false);
}
function visitInternalLink(url)
{
   var _loc1_;
   var _loc2_;
   if("pop://popup/register" == url)
   {
      _loc1_ = readLSO("Char",false);
      _loc2_ = readLSO("TransitToken",false);
      _loc1_.data.GlobalAS3EmbassyxPos = _loc2_.data.prevX;
      _loc1_.data.GlobalAS3EmbassyyPos = _loc2_.data.prevY;
      _loc1_.flush();
   }
   _popController.link(url);
}
function readLSO(lsoName, shouldPrint)
{
   var _loc1_ = SharedObject.getLocal(lsoName,"/");
   if(shouldPrint)
   {
      log("**** " + lsoName + " ****");
      for(var _loc2_ in _loc1_.data)
      {
         log(_loc2_ + " == " + _loc1_.data[_loc2_]);
      }
      log("********");
   }
   return _loc1_;
}
function log(message)
{
   _root.logWWW("AS3Embassy :: " + message);
}
function fnClosePopup()
{
   var _loc1_ = SharedObject.getLocal("TransitToken","/");
   if(_loc1_.data.isGuest && _lsoData.Registred)
   {
      _loc1_.data.login = _lsoData.login;
      _loc1_.data.pass_hash = _lsoData.password;
      _loc1_.data.dbid = _lsoData.dbid;
      _loc1_.data.isGuest = false;
      _loc1_.flush();
   }
   loadAS3Scene(_loc1_.data.prevScene,_loc1_.data.prevX,_loc1_.data.prevY,_loc1_.data.prevDirection);
}
function storeLookOnChar()
{
   var _loc2_ = SharedObject.getLocal("Char","/");
   _root.avatar.gender = _loc2_.data.gender;
   _root.avatar.skinColor = _loc2_.data.skinColor;
   _root.avatar.hairColor = _loc2_.data.hairColor;
   _root.avatar.lineColor = _loc2_.data.lineColor;
   _root.avatar.eyelidsPos = _loc2_.data.eyelidsPos;
   _root.avatar.eyesFrame = _loc2_.data.eyesFrame;
   _root.avatar.marksFrame = _loc2_.data.marksFrame;
   _root.avatar.pantsFrame = _loc2_.data.pantsFrame;
   _root.avatar.lineWidth = _loc2_.data.lineWidth;
   _root.avatar.shirtFrame = _loc2_.data.shirtFrame;
   _root.avatar.hairFrame = _loc2_.data.hairFrame;
   _root.avatar.mouthFrame = _loc2_.data.mouthFrame;
   _root.avatar.itemFrame = _loc2_.data.itemFrame;
   _root.avatar.packFrame = _loc2_.data.packFrame;
   _root.avatar.facialFrame = _loc2_.data.facialFrame;
   _root.avatar.overshirtFrame = _loc2_.data.overshirtFrame != undefined ? _loc2_.data.overshirtFrame : 1;
   _root.avatar.overpantsFrame = _loc2_.data.overpantsFrame != undefined ? _loc2_.data.overpantsFrame : 1;
   var _loc4_;
   var _loc3_;
   if(_loc2_.data.specialAbility && _loc2_.data.specialAbility != "none")
   {
      _loc4_ = new Array();
      _loc3_ = 0;
      while(_loc3_ < _loc2_.data.specialAbility.length)
      {
         _loc4_.push(_loc2_.data.specialAbility[_loc3_] + ":" + _loc2_.data.specialAbilityParams[_loc3_].join(";"));
         _loc3_ = _loc3_ + 1;
      }
      _root.avatar.specialAbility = _loc4_.join("^");
      _root.avatar.specialAbilityParams = _loc2_.data.specialAbilityParams;
   }
   else
   {
      _root.avatar.specialAbility = "none:";
   }
   log("storing look on char : " + _root.avatar.getLook + " : " + _root.avatar.getLook());
}
function getLook()
{
   var _loc1_ = SharedObject.getLocal("Char","/");
   var _loc3_ = new Array();
   _loc3_.push(_loc1_.data.gender);
   _loc3_.push(_loc1_.data.skinColor);
   _loc3_.push(_loc1_.data.hairColor);
   _loc3_.push(_loc1_.data.lineColor);
   _loc3_.push(_loc1_.data.eyelidsPos);
   _loc3_.push(_loc1_.data.eyesFrame);
   _loc3_.push(_loc1_.data.marksFrame);
   _loc3_.push(_loc1_.data.pantsFrame);
   _loc3_.push(_loc1_.data.lineWidth);
   _loc3_.push(_loc1_.data.shirtFrame);
   _loc3_.push(_loc1_.data.hairFrame);
   _loc3_.push(_loc1_.data.mouthFrame);
   _loc3_.push(_loc1_.data.itemFrame);
   _loc3_.push(_loc1_.data.packFrame);
   _loc3_.push(_loc1_.data.facialFrame);
   _loc3_.push(_loc1_.data.overshirtFrame != undefined ? _loc1_.data.overshirtFrame : 1);
   _loc3_.push(_loc1_.data.overpantsFrame != undefined ? _loc1_.data.overpantsFrame : 1);
   var _loc4_;
   var _loc2_;
   if(_loc1_.data.specialAbility && _loc1_.data.specialAbility != "none")
   {
      _loc4_ = new Array();
      _loc2_ = 0;
      while(_loc2_ < _loc1_.data.specialAbility.length)
      {
         _loc4_.push(_loc1_.data.specialAbility[_loc2_] + ":" + _loc1_.data.specialAbilityParams[_loc2_].join(";"));
         _loc2_ = _loc2_ + 1;
      }
      _loc3_.push(_loc4_.join("^"));
   }
   else
   {
      _loc3_.push("none:");
   }
   return _loc3_.toString();
}
function loadScene(sceneName, xPos, yPos, islandName)
{
   trace("AS3Embassy :: LoadScene : " + arguments);
   if(!_root.gWaitingOnServer)
   {
      if(islandName == undefined)
      {
         islandName = _root.island;
      }
      loadSceneInternal(sceneName,xPos,yPos,islandName);
   }
   else
   {
      _root.gServerOperationComplete = Delegate.create(this,loadScene,sceneName,xPos,yPos,islandName);
   }
}
function loadSceneInternal(sceneName, xPos, yPos, islandName)
{
   trace("AS3Embassy :: loadSceneInternal : " + arguments);
   var _loc4_ = SharedObject.getLocal("Char","/");
   var _loc5_ = "POST";
   var _loc6_ = "base.php";
   if(_root._url.substr(0,_root._url.indexOf(":")) == "file" || _root._url.substr(0,_root._url.indexOf(".")) == "http://feta" || _root._url.substr(0,_root._url.indexOf(".")) == "http://localhost/pop/base")
   {
      _loc5_ = "GET";
      _loc6_ = "base.html";
   }
   _loc4_.data[sceneName + "xPos"] = xPos;
   _loc4_.data[sceneName + "yPos"] = yPos;
   this.createEmptyMovieClip("loader_mc",this.getNextHighestDepth());
   if(islandName == undefined)
   {
      islandName = _root.island;
   }
   loader_mc.room = sceneName;
   loader_mc.island = islandName;
   loader_mc.getURL(_loc6_,"_self",_loc5_);
}
var islandNames = [];
var initCharRetryCount = 0;
startup();
var _popController;
var _lso;
var _lsoData;
var roomName = "AS3Embassy";
