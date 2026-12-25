package engine
{
   import ash.core.Entity;
   import com.poptropica.AppConfig;
   import com.poptropica.interfaces.INativeAppMethods;
   import com.poptropica.interfaces.INetworkMonitor;
   import com.poptropica.interfaces.IPlatform;
   import com.smartfoxserver.v2.SmartFox;
   import engine.group.Scene;
   import engine.managers.FileManager;
   import engine.managers.GroupManager;
   import engine.systems.CameraSystem;
   import engine.util.Command;
   import engine.util.DevTools;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.external.ExternalInterface;
   import flash.geom.Rectangle;
   import flash.net.FileReference;
   import flash.net.URLVariables;
   import flash.utils.Dictionary;
   import game.components.ui.Cursor;
   import game.data.character.LookConverter;
   import game.data.character.LookData;
   import game.data.character.PlayerLook;
   import game.data.comm.PopResponse;
   import game.data.island.IslandEvents;
   import game.data.profile.ProfileData;
   import game.data.scene.DoorData;
   import game.data.ui.card.CardSet;
   import game.managers.DLCManager;
   import game.managers.GameEventManager;
   import game.managers.LanguageManager;
   import game.managers.LongTermMemoryManager;
   import game.managers.ManifestCheckManager;
   import game.managers.PhotoManager;
   import game.managers.ProfileManager;
   import game.managers.SceneManager;
   import game.managers.ScreenManager;
   import game.managers.SmartFoxManager;
   import game.managers.SpecialAbilityManager;
   import game.managers.TextManager;
   import game.managers.interfaces.IAdManager;
   import game.managers.interfaces.IIslandManager;
   import game.managers.interfaces.IItemManager;
   import game.proxy.DataStoreRequest;
   import game.proxy.FENErrorLogger;
   import game.proxy.IDataStore2;
   import game.proxy.ILegacyDataManager;
   import game.proxy.ITrackingManager;
   import game.scene.template.PhotoGroup;
   import game.util.ClassUtils;
   import game.util.DataUtils;
   import game.util.PlatformUtils;
   import game.util.ProxyUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   import org.osflash.signals.Signal;
   import org.swiftsuspenders.Injector;
   
   public class ShellApi
   {
      
      public var languageChanged:Signal;
      
      private var _managers:Dictionary = new Dictionary();
      
      private var _managerAdded:Signal = new Signal(Manager);
      
      private var _managerRemoved:Signal = new Signal(Manager);
      
      private var appMethods:INativeAppMethods;
      
      public var fileLoadComplete:Signal;
      
      public var viewportWidth:Number;
      
      public var viewportHeight:Number;
      
      public var viewportScale:Number;
      
      public var viewportDeltaX:Number;
      
      public var viewportDeltaY:Number;
      
      public var island:String;
      
      public var islandName:String;
      
      public var sceneName:String;
      
      public var paused:Boolean = false;
      
      public var camera:CameraSystem;
      
      public var player:Entity;
      
      public var injector:Injector;
      
      public var devTools:DevTools;
      
      public var inputEntity:Entity;
      
      public var islandEvents:IslandEvents;
      
      public var platform:IPlatform;
      
      public var networkMonitor:INetworkMonitor;
      
      public var errorLogger:FENErrorLogger;
      
      private var _shell:Shell;
      
      private var _serverPrefix:String;
      
      public function ShellApi(param1:Shell)
      {
         super();
         _shell = param1;
         fileLoadComplete = new Signal();
         languageChanged = new Signal(XML);
      }
      
      public function get managerAdded() : Signal
      {
         return this._managerAdded;
      }
      
      public function get managerRemoved() : Signal
      {
         return this._managerRemoved;
      }
      
      public function getManager(param1:Class) : Manager
      {
         return this._managers[param1];
      }
      
      public function get managers() : Vector.<Manager>
      {
         var _loc2_:Vector.<Manager> = new Vector.<Manager>();
         for each(var _loc1_:Manager in this._managers)
         {
            _loc2_.push(_loc1_);
         }
         return _loc2_;
      }
      
      public function addManager(param1:Manager, param2:Class = null) : Manager
      {
         if(param1)
         {
            if(!param2)
            {
               param2 = ClassUtils.getClassByObject(param1);
            }
            if(!this._managers[param2] && !param1.shellApi)
            {
               this._managers[param2] = param1;
               param1.addedToEngine(this);
               this._managerAdded.dispatch(param1);
               return param1;
            }
         }
         return null;
      }
      
      public function removeManager(param1:Class) : Manager
      {
         var _loc2_:Manager = this._managers[param1];
         if(_loc2_)
         {
            delete this._managers[param1];
            _loc2_.removedFromEngine();
            this._managerRemoved.dispatch(_loc2_);
            return _loc2_;
         }
         return null;
      }
      
      public function networkAvailable() : Boolean
      {
         if(this.platform.checkClass(INetworkMonitor))
         {
            return networkMonitor.networkAvailable && AppConfig.networkAllowed;
         }
         return AppConfig.networkAllowed;
      }
      
      public function networkDisconnected() : void
      {
         if(this.platform.checkClass(INetworkMonitor))
         {
            this.networkMonitor.networkAvailable = false;
         }
      }
      
      public function clearFileCache() : void
      {
         this.fileManager.clearCache();
      }
      
      public function cacheFile(param1:String, param2:Function = null, ... rest) : void
      {
         this.fileManager.cacheFile(param1,param2,rest);
      }
      
      public function setCache(param1:String, param2:*) : void
      {
         this.fileManager.setCache(param1,param2);
      }
      
      public function loadFile(param1:String, param2:Function = null, ... rest) : void
      {
         this.fileManager.loadFile(param1,param2,rest);
      }
      
      public function loadFileWithServerFallback(param1:String, param2:Function = null, ... rest) : void
      {
         this.fileManager.loadFile(param1,param2,rest,null,AppConfig.assetHost);
      }
      
      public function loadXMLFromServerAndAppStorage(param1:String, param2:Function = null, ... rest) : void
      {
         this.fileManager.loadXMLFromServerAndAppStorage(param1,param2,rest);
      }
      
      public function get serverPrefix() : String
      {
         if(_serverPrefix == null)
         {
            if(AppConfig.production)
            {
               _serverPrefix = "http://static.poptropica.com/game/";
            }
            else
            {
               _serverPrefix = "http://www.poptropica.com/game/";
            }
         }
         return _serverPrefix;
      }
      
      public function loadFiles(param1:Array, param2:Function = null, ... rest) : void
      {
         if(param2 == null)
         {
            this.fileManager.loadFiles(param1,fileLoaded);
         }
         else
         {
            this.fileManager.loadFiles(param1,param2,rest);
         }
      }
      
      public function loadFilesWithServerFallback(param1:Array, param2:Function = null, ... rest) : void
      {
         this.fileManager.loadFiles(param1,param2,rest,null,AppConfig.assetHost);
      }
      
      private function fileLoaded() : void
      {
         fileLoadComplete.dispatch();
      }
      
      public function getFile(param1:String, param2:Boolean = false) : *
      {
         return this.fileManager.getFile(param1,param2);
      }
      
      public function deleteFiles(param1:Array) : void
      {
         this.fileManager.deleteFiles(param1);
      }
      
      public function stopFileLoad(param1:Array) : void
      {
         this.fileManager.stopLoad(param1);
      }
      
      public function loadFilesReturn(param1:Array, param2:Function, ... rest) : void
      {
         rest.unshift(param2);
         rest.unshift(param1);
         this.fileManager.loadFiles(param1,filesLoaded,rest);
      }
      
      public function loadFilesReturnWithServerFallback(param1:Array, param2:Function, ... rest) : void
      {
         rest.unshift(param2);
         rest.unshift(param1);
         this.fileManager.loadFiles(param1,param2,rest,null,AppConfig.assetHost);
      }
      
      private function filesLoaded(param1:Array, param2:Function, ... rest) : void
      {
         var _loc4_:uint = param1.length;
         while(_loc4_ > 0)
         {
            rest.unshift(getFile(param1[_loc4_ - 1]));
            _loc4_--;
         }
         param2.apply(null,rest);
      }
      
      public function keepInCache(param1:String, param2:*) : void
      {
         this.fileManager.keepInCache(param1,param2);
      }
      
      public function get preferredLanguage() : String
      {
         var _loc1_:* = null;
         switch(profileManager.active.preferredLanguage)
         {
            case 0:
               return "en";
            case 1:
               return "fr";
            case "es":
               return "es";
            case 3:
               return "pt";
            case 4:
               return "br";
            default:
               return "en";
         }
      }
      
      public function set preferredLanguage(param1:String) : void
      {
         switch(param1)
         {
            case "en":
               profileManager.active.preferredLanguage = 0;
               break;
            case "fr":
               profileManager.active.preferredLanguage = 1;
               break;
            case "es":
               profileManager.active.preferredLanguage = 2;
               break;
            case "pt":
               profileManager.active.preferredLanguage = 3;
               break;
            case "br":
               profileManager.active.preferredLanguage = 4;
         }
      }
      
      public function updateLanguage(param1:String) : void
      {
      }
      
      public function localizeFilename(param1:String) : String
      {
         var _loc2_:Array = ["","_fr","_es","_pt"];
         var _loc3_:int = param1.lastIndexOf(".");
         return param1.slice(0,_loc3_) + _loc2_[preferredLanguage] + param1.slice(_loc3_);
      }
      
      private function onDialogXMLLoaded(param1:XML) : void
      {
         languageChanged.dispatch(param1);
      }
      
      public function setGeneralSettings(param1:Number = NaN, param2:Number = NaN, param3:Number = NaN, param4:Number = NaN) : void
      {
         var _loc6_:ProfileManager = this.profileManager;
         var _loc5_:ProfileData = _loc6_.active;
         if(isNaN(param1))
         {
            param1 = _loc5_.musicVolume;
         }
         else
         {
            _loc5_.ambientVolume = _loc5_.musicVolume = param1;
         }
         if(isNaN(param2))
         {
            param2 = _loc5_.effectsVolume;
         }
         else
         {
            _loc5_.effectsVolume = param2;
         }
         if(isNaN(param3))
         {
            param3 = _loc5_.dialogSpeed;
         }
         else
         {
            _loc5_.dialogSpeed = param3;
         }
         trace(this,":: setGeneralSettings() Pre","P=",_loc5_.qualityOverride,"Q=",param4);
         if(isNaN(param4))
         {
            param4 = _loc5_.qualityOverride;
            if(isNaN(param4))
            {
               param4 = -1;
            }
         }
         else
         {
            _loc5_.qualityOverride = param4;
         }
         trace(this,":: setGeneralSettings() Post","P=",_loc5_.qualityOverride,"Q=",param4);
         if(AppConfig.storeToExternal)
         {
            siteProxy.store(DataStoreRequest.settingsStorageRequest(param1,param2,param3,param4,_loc5_.preferredLanguage));
         }
         _loc6_.save();
      }
      
      public function pause() : void
      {
         SceneManager(this.getManager(SceneManager)).currentScene.pause();
         paused = true;
      }
      
      public function unpause() : void
      {
         SceneManager(this.getManager(SceneManager)).currentScene.unpause();
         paused = false;
      }
      
      public function togglePause() : void
      {
         if(paused)
         {
            unpause();
         }
         else
         {
            pause();
         }
      }
      
      public function removeEvent(param1:String, param2:String = null, param3:Boolean = true) : void
      {
         if(param2 == null)
         {
            param2 = this.island;
         }
         if(this.gameEventManager.remove(param1,param2,param3))
         {
            if(AppConfig.storeToExternal)
            {
               siteProxy.store(DataStoreRequest.eventsDeletedStorageRequest([param1],param2));
            }
         }
      }
      
      public function checkEvent(param1:String, param2:String = null) : Boolean
      {
         if(param2 == null)
         {
            param2 = this.island;
         }
         return this.gameEventManager.check(param1,param2);
      }
      
      public function checkItemEvent(param1:String, param2:Boolean = false, param3:String = null) : Boolean
      {
         if(param3 == null)
         {
            param3 = this.island;
         }
         if(param2)
         {
            return this.gameEventManager.check("hasItem_" + param1,param3);
         }
         return this.gameEventManager.check("gotItem_" + param1,param3);
      }
      
      public function checkItemUsedUp(param1:String, param2:String = null) : Boolean
      {
         if(param2 == null)
         {
            param2 = this.island;
         }
         return checkItemEvent(param1,false,param2) && !checkItemEvent(param1,true,param2);
      }
      
      public function checkItemReturned(param1:String, param2:String = null) : Boolean
      {
         return checkItemUsedUp(param1,param2);
      }
      
      public function completeEvent(param1:String, param2:String = null) : Boolean
      {
         param2 = DataUtils.useString(param2,this.island);
         var _loc3_:Boolean = gameEventManager.complete(param1,param2);
         if(_loc3_)
         {
            if(AppConfig.storeToExternal)
            {
               track("CompleteEvent",param1);
               siteProxy.store(DataStoreRequest.eventsCompletedStorageRequest([param1],param2));
            }
         }
         return _loc3_;
      }
      
      public function triggerEvent(param1:String, param2:Boolean = false, param3:Boolean = true, param4:String = null) : void
      {
         if(param4 == null)
         {
            param4 = this.island;
         }
         var _loc5_:Boolean = this.gameEventManager.trigger(param1,param4,param2,param3);
         if(_loc5_)
         {
            if(param2 && AppConfig.storeToExternal)
            {
               siteProxy.store(DataStoreRequest.eventsCompletedStorageRequest([param1],param4));
            }
         }
      }
      
      public function getEvents(param1:String = null) : Vector.<String>
      {
         if(param1 == null)
         {
            param1 = this.island;
         }
         return this.gameEventManager.getEvents(param1);
      }
      
      public function setupEventTrigger(param1:*) : void
      {
         var _loc3_:uint = 0;
         var _loc2_:Vector.<String> = this.getEvents().slice();
         _loc2_.unshift("default");
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            param1.eventTriggered(_loc2_[_loc3_],true,true);
            _loc3_++;
         }
         this.eventTriggered.add(param1.eventTriggered);
      }
      
      public function getUserField(param1:String, param2:String = "", param3:Function = null, param4:Boolean = false) : *
      {
         var _loc5_:* = undefined;
         var _loc6_:ILegacyDataManager = null;
         _loc5_ = currentProfile.getUserField(param1,param2);
         if(AppConfig.storeToExternal && DataUtils.isNull(_loc5_))
         {
            _loc6_ = _managers[ILegacyDataManager];
            if(_loc6_ != null)
            {
               _loc5_ = _loc6_.getUserField(param1);
            }
            if(!DataUtils.isNull(_loc5_))
            {
               this.profileManager.active.setUserField(param1,_loc5_,param2);
               this.profileManager.save();
            }
            else if(param4)
            {
               if(AppConfig.storeToExternal)
               {
                  siteProxy.retrieve(DataStoreRequest.userFieldRetrievalRequest(param1,param2),param3);
                  return;
               }
            }
         }
         if(param3 != null)
         {
            param3(_loc5_);
         }
         return _loc5_;
      }
      
      public function getUserFields(param1:Array, param2:String = "", param3:Function = null, param4:Boolean = false) : Dictionary
      {
         var _loc8_:String = null;
         var _loc7_:* = undefined;
         var _loc5_:int = 0;
         var _loc9_:ILegacyDataManager = null;
         var _loc6_:Dictionary = new Dictionary();
         _loc5_ = 0;
         while(_loc5_ < param1.length)
         {
            _loc8_ = param1[_loc5_];
            _loc7_ = currentProfile.getUserField(_loc8_,param2);
            if(DataUtils.isNull(_loc7_))
            {
               trace(this,":: getUserFields : checked profile, value for userfield : " + _loc8_ + " was null");
               _loc6_ = null;
               break;
            }
            _loc6_[_loc8_] = _loc7_;
            _loc5_++;
         }
         if(_loc6_ == null && AppConfig.storeToExternal)
         {
            _loc9_ = _managers[ILegacyDataManager];
            if(_loc9_ != null)
            {
               _loc6_ = _loc9_.getUserFields(param1);
               if(_loc6_ != null)
               {
                  _loc5_ = 0;
                  while(_loc5_ < param1.length)
                  {
                     _loc8_ = param1[_loc5_];
                     currentProfile.setUserField(_loc8_,_loc6_[_loc8_],param2);
                     _loc5_++;
                  }
                  this.profileManager.save();
               }
            }
            if(_loc6_ == null && param4)
            {
               if(AppConfig.storeToExternal)
               {
                  siteProxy.retrieve(DataStoreRequest.userFieldsRetrievalRequest(param1,param2),param3);
                  return null;
               }
            }
         }
         if(param3 != null)
         {
            param3(_loc6_);
         }
         return _loc6_;
      }
      
      public function setUserField(param1:String, param2:*, param3:String = "", param4:Boolean = false, param5:Function = null, param6:Boolean = true) : void
      {
         var _loc7_:ILegacyDataManager = null;
         trace(this," :: setUserField : fieldId : " + param1 + " fieldValue: " + param2 + " islandName: " + param3 + " saving to server: " + param4);
         currentProfile.setUserField(param1,param2,param3);
         if(AppConfig.storeToExternal && param4)
         {
            _loc7_ = _managers[ILegacyDataManager];
            if(_loc7_ != null)
            {
               _loc7_.setUserField(param1,param2);
            }
            trace(this," :: setUserField : attempting storage request");
            siteProxy.store(DataStoreRequest.userFieldStorageRequest(param1,param2,param3),param5);
            param5 = null;
         }
         if(param6)
         {
            this.profileManager.save();
            SceneUtil.createSaveIcon(currentScene);
         }
         if(param5 != null)
         {
            param5();
         }
      }
      
      public function offsetX(param1:Number) : Number
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         if(this.camera)
         {
            if(this.viewportScale != 1)
            {
               _loc2_ = param1 + this.camera.x;
               _loc3_ = 1 - this.viewportScale;
               param1 -= _loc2_ * _loc3_;
            }
            if(this.camera.scale != 1)
            {
               _loc2_ = param1 + this.camera.x;
               _loc3_ = 1 - this.camera.scale;
               param1 -= _loc2_ * _loc3_;
            }
            return param1 + this.camera.x + this.viewportWidth * 0.5 * this.viewportScale;
         }
         return param1;
      }
      
      public function offsetY(param1:Number) : Number
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         if(this.camera)
         {
            if(this.viewportScale != 1)
            {
               _loc2_ = param1 + this.camera.y;
               _loc3_ = 1 - this.viewportScale;
               param1 -= _loc2_ * _loc3_;
            }
            if(this.camera.scale != 1)
            {
               _loc2_ = param1 + this.camera.y;
               _loc3_ = 1 - this.camera.scale;
               param1 -= _loc2_ * _loc3_;
            }
            return param1 + this.camera.y + this.viewportHeight * 0.5 * this.viewportScale;
         }
         return param1;
      }
      
      public function sceneToGlobal(param1:Number, param2:String) : Number
      {
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc3_:Number = NaN;
         if(this.camera)
         {
            if(param2 == "x")
            {
               _loc3_ = this.camera.x;
               _loc6_ = this.viewportWidth * 0.5;
            }
            else
            {
               _loc3_ = this.camera.y;
               _loc6_ = this.viewportHeight * 0.5;
            }
            if(this.camera.scale != 1)
            {
               _loc4_ = param1 + _loc3_;
               _loc5_ = 1 - this.camera.scale;
               param1 -= _loc4_ * _loc5_;
            }
            return param1 + _loc3_ + _loc6_;
         }
         return param1;
      }
      
      public function globalToScene(param1:Number, param2:String) : Number
      {
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc3_:Number = NaN;
         if(this.camera)
         {
            if(param2 == "x")
            {
               _loc3_ = this.camera.x;
               _loc6_ = this.viewportWidth * 0.5;
            }
            else
            {
               _loc3_ = this.camera.y;
               _loc6_ = this.viewportHeight * 0.5;
            }
            if(this.camera.scale != 1)
            {
               _loc4_ = (param1 - _loc6_) / this.camera.scale;
               _loc5_ = 1 - this.camera.scale;
               param1 += _loc4_ * _loc5_;
            }
            return param1 - _loc3_ - _loc6_;
         }
         return param1;
      }
      
      public function saveGame() : void
      {
         this.profileManager.save();
         if(this.currentScene)
         {
            SceneUtil.createSaveIcon(this.currentScene);
         }
      }
      
      public function testScenes() : void
      {
         siteProxy.call(new DataStoreRequest(2,9999),onTestScenesData);
      }
      
      private function onTestScenesData(param1:PopResponse) : void
      {
         trace("test scene data:",param1);
         trace(JSON.stringify(param1.data));
      }
      
      public function saveLook(param1:* = null, param2:Function = null) : void
      {
         var _loc3_:LookData = null;
         var _loc4_:ILegacyDataManager = null;
         if(param1 != null)
         {
            if(param1 is LookData)
            {
               _loc3_ = param1;
            }
            else if(param1 is Entity)
            {
               _loc3_ = SkinUtils.getLook(param1);
            }
         }
         else
         {
            _loc3_ = SkinUtils.getLook(this.player);
         }
         if(_loc3_ != null)
         {
            this.profileManager.active.look = new LookConverter().playerLookFromLookData(_loc3_);
            this.profileManager.save();
            if(AppConfig.storeToExternal)
            {
               _loc4_ = _managers[ILegacyDataManager];
               if(_loc4_ != null)
               {
                  _loc4_.savePlayerLook(_loc3_);
               }
               siteProxy.store(DataStoreRequest.playerLookStorageRequest(player,_loc3_),param2);
               this.setUserField("specialAbilities",profileManager.active.specialAbilities);
            }
            trace("ShellApi : saveLook : look saved.");
            this.profileManager.onLookSaved.dispatch(_loc3_);
         }
         else
         {
            trace("Warning :: ShellApi : saveLook : LookData is null and cannot be saved.");
         }
      }
      
      public function saveLookToCloset(param1:LookData, param2:Function = null, param3:Function = null) : void
      {
         var _loc4_:Vector.<PlayerLook> = undefined;
         var _loc5_:LookConverter = null;
         if(param1 != null)
         {
            if(PlatformUtils.inBrowser)
            {
               if(AppConfig.storeToExternal)
               {
                  siteProxy.store(DataStoreRequest.closetLookStorageRequest(param1),param2);
               }
            }
            else
            {
               _loc4_ = profileManager.active.closetLooks;
               if(_loc4_.length < 30)
               {
                  _loc5_ = new LookConverter();
                  _loc4_.unshift(_loc5_.playerLookFromLookData(param1));
                  saveGame();
               }
               else if(Boolean(param3))
               {
                  param3();
               }
            }
         }
      }
      
      public function resetData(param1:String = null) : void
      {
         profileManager.clear(param1);
         this.gameEventManager.reset();
         this.itemManager.reset();
         this.gameEventManager.reset(this.island);
         this.itemManager.reset(this.island);
      }
      
      public function resetIslandData(param1:String) : void
      {
         this.gameEventManager.reset(param1);
         this.itemManager.reset(param1);
         profileManager.active.resetUserFieldsForIsland(param1);
         profileManager.active.lastScene[param1] = null;
         profileManager.save();
      }
      
      public function get islandCanReset() : Boolean
      {
         if(islandEvents != null)
         {
            return islandEvents.canReset;
         }
         return false;
      }
      
      public function loadScene(param1:*, param2:Number = NaN, param3:Number = NaN, param4:String = null, param5:Number = NaN, param6:Number = NaN, param7:Function = null) : void
      {
         if(param1 is DoorData)
         {
            param2 = Number(DoorData(param1).destinationSceneX);
            param3 = Number(DoorData(param1).destinationSceneY);
            param4 = DoorData(param1).destinationSceneDirection;
            param1 = ClassUtils.getClassByName(DoorData(param1).destinationScene);
         }
         IIslandManager(this.getManager(IIslandManager)).loadScene(param1,param2,param3,param4,param5,param6,param7);
      }
      
      public function removeScene() : void
      {
         SceneManager(this.getManager(SceneManager)).removeScene();
      }
      
      public function resetIsland(param1:String = null, param2:Function = null, param3:Boolean = false) : void
      {
         if(param1 == null)
         {
            param1 = this.island;
         }
         if(AppConfig.storeToExternal)
         {
            siteProxy.store(DataStoreRequest.islandResetStorageRequest(param1,param3),param2);
            siteProxy.store(DataStoreRequest.islandStartStorageRequest(param1,param3));
         }
         this.resetIslandData(param1);
      }
      
      public function returnToIslandFirstScene() : void
      {
         var _loc1_:DoorData = null;
         if(this.islandEvents)
         {
            _loc1_ = this.islandEvents.sceneEntrance;
            if(_loc1_)
            {
               loadScene(_loc1_);
            }
         }
      }
      
      public function storeSceneVisit(param1:Scene, param2:Number, param3:Number, param4:String) : void
      {
         var _loc5_:String = ClassUtils.getNameByObject(param1);
         if("game.scenes.hub.town::Town" == _loc5_)
         {
            trace("SO SORRY, hub/town not for saving<<<<<<<<<<<<<<<<<<<<<");
            return;
         }
         if(AppConfig.storeToExternal)
         {
            siteProxy.store(DataStoreRequest.sceneVisitStorageRequest(param1,param2,param3,param4));
         }
      }
      
      public function completedIsland(param1:String, param2:Function) : void
      {
         if(!DataUtils.validString(param1))
         {
            param1 = island;
         }
         track("IslandCompleted",param1);
         if(!profileManager.active.isGuest && AppConfig.storeToExternal)
         {
            siteProxy.store(DataStoreRequest.islandFinishStorageRequest(param1),Command.create(onCompletionStored,param2));
         }
         else
         {
            onCompletionStored(new PopResponse(22,null,"External DataStore disallowed"),param2);
         }
      }
      
      private function onCompletionStored(param1:PopResponse, param2:Function) : void
      {
         var _loc4_:int = 0;
         if(PlatformUtils.inBrowser)
         {
            if(param1.data)
            {
               for(var _loc3_:String in param1.data.island_completions)
               {
                  profileManager.active.islandCompletes[_loc3_.charAt(0).toLowerCase() + _loc3_.substr(1)] = param1.data.island_completions[_loc3_];
               }
            }
            else
            {
               trace("WARNING :: number of completions were not received");
            }
         }
         else
         {
            _loc4_ = int(profileManager.active.islandCompletes[island]);
            _loc4_ = _loc4_ + 1;
            profileManager.active.islandCompletes[island] = _loc4_;
         }
         if(Boolean(param2))
         {
            param2(param1);
         }
         this.saveGame();
      }
      
      public function removeItem(param1:String, param2:String = null) : void
      {
         if(param2 == null)
         {
            param2 = this.island;
         }
         if(this.itemManager.remove(param1,param2))
         {
            this.gameEventManager.remove("hasItem_" + param1,param2,true);
            if(AppConfig.storeToExternal)
            {
               if(!profileManager.buildingProfile)
               {
                  siteProxy.store(DataStoreRequest.itemRemovedStorageRequest(param1,param2));
               }
            }
         }
      }
      
      public function clearItems(param1:String = null) : void
      {
         var _loc3_:CardSet = null;
         var _loc5_:Vector.<String> = undefined;
         var _loc2_:Vector.<CardSet> = undefined;
         if(param1 != null)
         {
            _loc3_ = this.itemManager.getMakeSet(param1);
            _loc5_ = _loc3_.cardIds.concat();
            for each(var _loc4_:String in _loc5_)
            {
               this.removeItem(_loc4_,param1);
            }
         }
         else
         {
            _loc2_ = this.itemManager.getSets();
            for each(_loc3_ in _loc2_)
            {
               clearItems(_loc3_.id);
            }
         }
      }
      
      public function getItem(param1:*, param2:String = null, param3:Boolean = false, param4:Function = null) : Boolean
      {
         return itemManager.getItem(param1,param2,param3,param4);
      }
      
      public function showItem(param1:String, param2:String, param3:Function = null) : void
      {
         itemManager.showItem(param1,param2,param3);
      }
      
      public function checkHasItem(param1:String, param2:String = null) : Boolean
      {
         if(param2 == null)
         {
            param2 = this.island;
         }
         return this.itemManager.checkHas(param1,param2);
      }
      
      public function getCardSet(param1:String = null, param2:Boolean = false) : CardSet
      {
         if(param1 == null)
         {
            param1 = this.island;
         }
         return this.itemManager.getMakeSet(param1,param2);
      }
      
      public function takePhoto(param1:String, param2:Function = null, param3:Boolean = true) : Boolean
      {
         var _loc5_:PhotoGroup = null;
         var _loc4_:PhotoManager = this.getManager(PhotoManager) as PhotoManager;
         if(_loc4_)
         {
            _loc5_ = this.currentScene.getGroupById("photoGroup") as PhotoGroup;
            if(_loc5_)
            {
               return _loc5_.takePhoto(param1,this.island,param2,param3);
            }
         }
         if(param3 && param2 != null)
         {
            param2();
         }
         return false;
      }
      
      public function takePhotoByEvent(param1:String, param2:Function = null, param3:Boolean = true) : Boolean
      {
         var _loc5_:PhotoGroup = null;
         var _loc4_:PhotoManager = this.getManager(PhotoManager) as PhotoManager;
         if(_loc4_)
         {
            _loc5_ = this.currentScene.getGroupById("photoGroup") as PhotoGroup;
            if(_loc5_)
            {
               return _loc5_.takePhotoByEvent(param1,param2,param3);
            }
         }
         if(param3 && param2 != null)
         {
            param2();
         }
         return false;
      }
      
      public function removePhoto(param1:String, param2:String = null) : void
      {
         if(null == param2)
         {
            param2 = island;
         }
         PhotoManager(this.getManager(PhotoManager)).remove(param1,param2);
      }
      
      public function logWWW(... rest) : void
      {
         var _loc2_:String = rest.join(" ");
         if(ExternalInterface.available)
         {
            ExternalInterface.call("dbug",_loc2_);
         }
         trace(this,"logWWW : " + _loc2_);
      }
      
      public function generateInternalLink(param1:String, ... rest) : String
      {
         var _loc3_:String = "pop://" + param1;
         for(var _loc4_:String in rest)
         {
            _loc3_ += "/" + rest[_loc4_];
         }
         logWWW("generateInternalLink(): popURL = |" + _loc3_ + "|");
         return _loc3_;
      }
      
      public function track(param1:String, param2:* = null, param3:* = null, param4:String = null, param5:String = null, param6:Number = NaN, param7:String = null, param8:URLVariables = null) : void
      {
         var _loc11_:ITrackingManager = null;
         var _loc12_:int = 0;
         var _loc9_:String = null;
         var _loc10_:String = null;
         trace(this," :: track : event:",param1," choice:",param2," subChoice:",param3," campaign:",param4," numValLabel:",param5," numVal:",param6," count:",param7);
         if(AppConfig.networkAllowed)
         {
            _loc11_ = this.trackManager;
            if(_loc11_ != null)
            {
               _loc9_ = "";
               if(this.profileManager.active)
               {
                  _loc12_ = this.profileManager.active.age;
                  _loc9_ = this.profileManager.active.gender;
               }
               if(_loc12_ == 0)
               {
                  _loc12_ = 6;
               }
               if(_loc9_ == "")
               {
                  _loc9_ = "M";
               }
               _loc10_ = String(_loc12_ - 5);
               _loc9_ = ProxyUtils.convertGenderToServerFormat(_loc9_);
               _loc11_.track(param1,AppConfig.platformType,param2,param3,param4,this.island,this.sceneName,_loc10_,_loc9_,param5,param6,param7,param8);
            }
         }
      }
      
      public function trackPageView() : void
      {
         var _loc1_:ITrackingManager = null;
         if("Lab1" != sceneName)
         {
            _loc1_ = getManager(ITrackingManager) as ITrackingManager;
            if(_loc1_)
            {
               _loc1_.trackPageView(island,sceneName);
            }
         }
      }
      
      public function log(param1:*, param2:* = null, param3:Boolean = true) : void
      {
         if(this.devTools)
         {
            this.devTools.console.log(param1,param2,param3);
         }
      }
      
      public function logError(param1:*, param2:* = null) : void
      {
         if(this.devTools)
         {
            this.devTools.console.logError(param1,param2);
         }
      }
      
      public function outputLog() : void
      {
         var _loc2_:FileReference = new FileReference();
         var _loc1_:ManifestCheckManager = this.fileManager.manifestCheckManager;
         if(_loc1_)
         {
            _loc2_.save(_loc1_.loadedFiles,"assetsInUse.csv");
         }
      }
      
      public function toggleConsole() : void
      {
         if(this.devTools)
         {
            this.devTools.toggleConsole();
         }
      }
      
      public function showConsole() : void
      {
         if(this.devTools)
         {
            this.devTools.showConsole();
         }
      }
      
      public function hideConsole() : void
      {
         if(this.devTools)
         {
            this.devTools.hideConsole();
         }
      }
      
      public function setFPS(param1:int) : void
      {
         screenManager.stage.frameRate = param1;
      }
      
      public function get invokeURLArgs() : Array
      {
         return appMethods ? appMethods.invokeURLArgs : null;
      }
      
      public function setupNativeAppMethods() : INativeAppMethods
      {
         appMethods = platform.getInstance(INativeAppMethods) as INativeAppMethods;
         return appMethods;
      }
      
      public function saveMovieClipToCameraRoll(param1:MovieClip, param2:Rectangle = null, param3:Function = null, param4:Function = null) : Boolean
      {
         var _loc5_:BitmapData = null;
         if(!appMethods)
         {
            if(Boolean(param4))
            {
               param4();
            }
            return false;
         }
         if(param2)
         {
            _loc5_ = new BitmapData(param2.width,param2.height,false);
            _loc5_.draw(param1,null,null,null,param2);
         }
         else
         {
            _loc5_ = new BitmapData(param1.width,param1.height,false);
            _loc5_.draw(param1);
         }
         return appMethods.exportToCameraRoll(_loc5_,param3,param4);
      }
      
      public function saveBitmapDataToCameraRoll(param1:BitmapData, param2:Function = null, param3:Function = null) : Boolean
      {
         if(!appMethods)
         {
            if(Boolean(param3))
            {
               param3();
            }
            return false;
         }
         return appMethods.exportToCameraRoll(param1,param2,param3);
      }
      
      public function set defaultCursor(param1:String) : void
      {
         var _loc2_:Cursor = null;
         if(this.inputEntity)
         {
            _loc2_ = this.inputEntity.get(Cursor);
            if(_loc2_)
            {
               _loc2_.defaultType = param1;
            }
         }
      }
      
      public function get defaultCursor() : String
      {
         var _loc1_:Cursor = null;
         if(this.inputEntity)
         {
            _loc1_ = this.inputEntity.get(Cursor);
            if(_loc1_)
            {
               return _loc1_.defaultType;
            }
         }
         return null;
      }
      
      public function get dataPrefix() : String
      {
         return this.fileManager.dataPrefix;
      }
      
      public function get assetPrefix() : String
      {
         return this.fileManager.assetPrefix;
      }
      
      public function get eventTriggered() : Signal
      {
         return this.gameEventManager.eventTriggered;
      }
      
      public function get backgroundContainer() : Sprite
      {
         return ScreenManager(this.getManager(ScreenManager)).backgroundContainer;
      }
      
      public function get currentScene() : Scene
      {
         return SceneManager(this.getManager(SceneManager)).currentScene;
      }
      
      public function get currentProfile() : ProfileData
      {
         return profileManager.active;
      }
      
      public function get smartFox() : SmartFox
      {
         return SmartFoxManager(this.getManager(SmartFoxManager)).smartFox;
      }
      
      public function get siteProxy() : IDataStore2
      {
         return _managers[IDataStore2];
      }
      
      public function get adManager() : IAdManager
      {
         return _managers[IAdManager];
      }
      
      public function get itemManager() : IItemManager
      {
         return _managers[IItemManager];
      }
      
      public function get islandManager() : IIslandManager
      {
         return _managers[IIslandManager];
      }
      
      public function get trackManager() : ITrackingManager
      {
         return _managers[ITrackingManager];
      }
      
      public function get sceneManager() : SceneManager
      {
         return _managers[SceneManager] as SceneManager;
      }
      
      public function get gameEventManager() : GameEventManager
      {
         return _managers[GameEventManager] as GameEventManager;
      }
      
      public function get profileManager() : ProfileManager
      {
         return _managers[ProfileManager] as ProfileManager;
      }
      
      public function get dlcManager() : DLCManager
      {
         return _managers[DLCManager] as DLCManager;
      }
      
      public function get screenManager() : ScreenManager
      {
         return _managers[ScreenManager] as ScreenManager;
      }
      
      public function get fileManager() : FileManager
      {
         return _managers[FileManager] as FileManager;
      }
      
      public function get groupManager() : GroupManager
      {
         return _managers[GroupManager] as GroupManager;
      }
      
      public function get textManager() : TextManager
      {
         return _managers[TextManager] as TextManager;
      }
      
      public function get languageManager() : LanguageManager
      {
         return _managers[LanguageManager] as LanguageManager;
      }
      
      public function get longTermMemoryManager() : LongTermMemoryManager
      {
         return _managers[LongTermMemoryManager] as LongTermMemoryManager;
      }
      
      public function get photoManager() : PhotoManager
      {
         return _managers[PhotoManager] as PhotoManager;
      }
      
      public function get specialAbilityManager() : SpecialAbilityManager
      {
         return _managers[SpecialAbilityManager] as SpecialAbilityManager;
      }
      
      public function get smartFoxManager() : SmartFoxManager
      {
         return _managers[SmartFoxManager] as SmartFoxManager;
      }
   }
}

