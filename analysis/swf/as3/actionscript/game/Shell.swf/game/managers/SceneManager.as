package game.managers
{
   import ash.core.Entity;
   import ash.core.NodeList;
   import com.poptropica.AppConfig;
   import com.smartfoxserver.v2.core.SFSEvent;
   import engine.Manager;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.components.SpatialOffset;
   import engine.components.SpriteSheet;
   import engine.group.Group;
   import engine.group.Scene;
   import engine.managers.GroupManager;
   import engine.managers.SoundManager;
   import engine.nodes.AudioNode;
   import engine.util.Command;
   import flash.desktop.NativeApplication;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.filters.DropShadowFilter;
   import flash.geom.Point;
   import flash.net.SharedObject;
   import flash.system.System;
   import flash.text.TextField;
   import flash.ui.MouseCursorData;
   import flash.utils.Dictionary;
   import flash.utils.getQualifiedClassName;
   import game.components.entity.Sleep;
   import game.components.input.Input;
   import game.components.motion.FollowInput;
   import game.components.ui.Cursor;
   import game.components.ui.CursorLabel;
   import game.components.ui.NavigationArrow;
   import game.data.game.GameData;
   import game.data.profile.ProfileData;
   import game.data.text.TextStyleData;
   import game.scene.SceneSound;
   import game.scene.template.SFSceneGroup;
   import game.systems.PerformanceMonitorSystem;
   import game.systems.input.InputMapSystem;
   import game.systems.motion.FollowInputSystem;
   import game.systems.ui.CursorSystem;
   import game.ui.elements.ConfirmationDialogBox;
   import game.ui.transitions.ITransition;
   import game.ui.transitions.LogoLoadingScreen;
   import game.util.*;
   import org.osflash.signals.Signal;
   
   public class SceneManager extends Manager
   {
      
      public var sceneLoaded:Signal = new Signal(Group);
      
      public var connectingSceneDoors:Dictionary;
      
      public var loadingTransitionClass:Class = LogoLoadingScreen;
      
      public var toolTipData:Dictionary;
      
      public var previousScene:String;
      
      public var previousSceneX:Number;
      
      public var previousSceneY:Number;
      
      public var previousSceneDirection:String;
      
      private var _scene:Scene;
      
      private var _sceneX:Number;
      
      private var _sceneY:Number;
      
      private var _sceneDirection:String;
      
      private var _newScene:*;
      
      private var _newSceneX:Number;
      
      private var _newSceneY:Number;
      
      private var _newSceneDirection:String;
      
      private var _container:DisplayObjectContainer;
      
      private var _sceneSound:SceneSound;
      
      private var _blackScreen:Sprite;
      
      private var _sceneFadeInTime:Number = 0.7;
      
      private var _sceneFadeOutTime:Number = 0.5;
      
      private var _isSceneFaded:Boolean = false;
      
      private var _gameData:GameData;
      
      private var _eventGroups:String;
      
      private var _language:String;
      
      private var _languageFile:String;
      
      private const DEFAULT_SCENE_FADE_IN_TIME:Number = 0.7;
      
      private const DEFAULT_SCENE_FADE_OUT_TIME:Number = 0.5;
      
      private const LOADING_SCREEN_ID:String = "loadingScreen";
      
      private const INPUT_ID:String = "input";
      
      public function SceneManager()
      {
         super();
         if(!PlatformUtils.inBrowser)
         {
            NativeApplication.nativeApplication.addEventListener("exiting",onApplicationExiting);
         }
      }
      
      private function onApplicationExiting(param1:Event) : void
      {
         trace(this,"onApplicationExiting()");
         NativeApplication.nativeApplication.removeEventListener("exiting",onApplicationExiting);
         this.removeScene();
      }
      
      override protected function construct() : void
      {
         super.construct();
         if(shellApi.getManager(ScreenManager))
         {
            getScreenManager(shellApi.getManager(ScreenManager));
         }
         else
         {
            super.shellApi.managerAdded.add(getScreenManager);
         }
      }
      
      private function getScreenManager(param1:Manager) : void
      {
         if(param1 is ScreenManager)
         {
            super.shellApi.managerAdded.remove(getScreenManager);
            _container = ScreenManager(param1).sceneContainer;
         }
      }
      
      public function loadScene(param1:*, param2:Number = NaN, param3:Number = NaN, param4:String = null, param5:Number = NaN, param6:Number = NaN) : void
      {
         _newScene = param1;
         _newSceneX = param2;
         _newSceneY = param3;
         _newSceneDirection = param4;
         if(!isNaN(param5))
         {
            _sceneFadeInTime = param5;
         }
         if(!isNaN(param6))
         {
            _sceneFadeOutTime = param6;
         }
         shellApi.profileManager.active.lastX = _newSceneX;
         shellApi.profileManager.active.lastY = _newSceneY;
         shellApi.profileManager.active.lastDirection = _newSceneDirection;
         if(_scene != null)
         {
            fadeOutScene();
         }
         else
         {
            createScene(param1);
         }
      }
      
      public function removeScene() : void
      {
         var _loc2_:Point = null;
         var _loc1_:String = null;
         if(_scene)
         {
            if(_scene.sceneData)
            {
               if(_scene.sceneData.saveLocation)
               {
                  this.previousScene = ClassUtils.getNameByObject(_scene);
                  _loc2_ = EntityUtils.getPosition(shellApi.player);
                  if(_loc2_ != null)
                  {
                     this.previousSceneX = int(_loc2_.x);
                     this.previousSceneY = int(_loc2_.y);
                  }
                  else
                  {
                     this.previousSceneX = _sceneX;
                     this.previousSceneY = _sceneY;
                  }
                  this.previousSceneDirection = _sceneDirection;
                  _loc1_ = ProxyUtils.getIslandFromScene(_scene);
                  trace("UPDATING PREVIOUS ISLAND",_loc1_);
                  shellApi.profileManager.active.previousIsland = _loc1_;
               }
               else
               {
                  trace("ABSOLUTELY WILL NOT CHANGE PREVIOUS SCENE from",previousScene,"to",_scene,"because saveLocation is false");
               }
            }
            shellApi.clearFileCache();
            _scene.removed.addOnce(sceneRemoved);
            GroupManager(shellApi.getManager(GroupManager)).remove(_scene);
            shellApi.eventTriggered.removeAll();
         }
      }
      
      public function reloadScene() : void
      {
         var _loc2_:String = ClassUtils.getNameByObject(_scene);
         var _loc1_:Class = ClassUtils.getClassByName(_loc2_);
         loadScene(_loc1_);
      }
      
      private function createScene(param1:*) : void
      {
         var _loc2_:GroupManager = GroupManager(shellApi.getManager(GroupManager));
         shellApi.gameEventManager.checkEventGroups(shellApi.island);
         if(_sceneSound == null)
         {
            _sceneSound = new SceneSound();
            shellApi.injector.map(SceneSound).toValue(_sceneSound);
            shellApi.injector.injectInto(_sceneSound);
         }
         if(param1 is Class)
         {
            _scene = _loc2_.create(param1) as Scene;
         }
         else
         {
            _scene = param1;
            _loc2_.add(_scene);
         }
         _loc2_.defaultGroup = _scene;
         _scene.ready.addOnce(sceneReady);
         var _loc3_:Sprite = new Sprite();
         _loc3_.mouseEnabled = false;
         _loc3_.name = "cameraContainer";
         _container.addChild(_loc3_);
         _scene.init(_loc3_);
         if(_scene.getEntityById("input") == null)
         {
            shellApi.inputEntity = createInputEntity(shellApi.backgroundContainer,_scene,_container,this.toolTipData);
         }
         if(_sceneFadeInTime > 0 && _sceneFadeOutTime > 0)
         {
            showLoadingTransition(_scene);
         }
      }
      
      public function gotoMultiplayerScene(param1:Class, param2:Boolean = false) : void
      {
         var parse:Array;
         var parse2:Array;
         var sceneName:String;
         var currentScene:Scene;
         var sceneClass:Class = param1;
         var softCapped:Boolean = param2;
         var enterSFScene:* = function():void
         {
            var _loc1_:SFSEvent = null;
            if(shellApi.smartFox.isConnected && shellApi.smartFox.currentZone == AppConfig.multiplayerZone)
            {
               shellApi.track("SFSConnect",sceneName);
               shellApi.loadScene(sceneClass);
            }
            else
            {
               _loc1_ = new SFSEvent("error",{"popupMsg":"Error trying to load the " + sceneName + "."});
               cancel(_loc1_);
            }
            shellApi.smartFoxManager.loginError.removeAll();
         };
         var cancel:* = function(param1:SFSEvent):void
         {
            var _loc2_:ConfirmationDialogBox = null;
            SceneUtil.lockInput(currentScene,false);
            if(param1.params.type == "timeout" || param1.params.popupMsg == "Your connection timed out, please try again later.")
            {
               _loc2_ = currentScene.addChildGroup(new ConfirmationDialogBox(1,"It\'s taking too long to enter the " + sceneName + "! Please make sure you are connected to the internet.")) as ConfirmationDialogBox;
            }
            else
            {
               _loc2_ = currentScene.addChildGroup(new ConfirmationDialogBox(1,param1.params.popupMsg)) as ConfirmationDialogBox;
            }
            _loc2_.darkenBackground = true;
            _loc2_.pauseParent = true;
            _loc2_.init(currentScene.overlayContainer);
            shellApi.smartFoxManager.loggedIn.removeAll();
            if(shellApi.smartFox.isConnected)
            {
               shellApi.smartFoxManager.disconnect();
            }
         };
         SceneUtil.lockInput(this.currentScene);
         parse = getQualifiedClassName(sceneClass).split(".");
         parse2 = parse[parse.length - 1].split("::");
         sceneName = parse2[parse2.length - 1];
         currentScene = this.currentScene;
         if(!shellApi.smartFox.isConnected || !shellApi.smartFox.currentZone != AppConfig.multiplayerZone)
         {
            shellApi.smartFoxManager.loggedIn.addOnce(enterSFScene);
            shellApi.smartFoxManager.loginError.addOnce(cancel);
            shellApi.smartFoxManager.connect(softCapped);
         }
         else
         {
            enterSFScene();
         }
      }
      
      public function enableMultiplayer(param1:Boolean = false, param2:Boolean = true, param3:Boolean = true) : void
      {
         var _loc4_:SFSceneGroup = new SFSceneGroup(param1,param2,param3);
         currentScene.addChildGroup(_loc4_);
      }
      
      public function createInputEntity(param1:DisplayObjectContainer, param2:Group = null, param3:DisplayObjectContainer = null, param4:Dictionary = null) : Entity
      {
         var _loc6_:Cursor = null;
         var _loc7_:MouseCursorData = null;
         var _loc8_:CursorSystem = null;
         var _loc12_:Entity = new Entity();
         var _loc9_:Input = new Input();
         var _loc11_:Spatial = new Spatial();
         var _loc10_:Sprite = new Sprite();
         if(param2 != null)
         {
            param2.addSystem(new FollowInputSystem());
            param2.addSystem(new InputMapSystem());
            param2.addEntity(_loc12_);
         }
         if(param1 != null)
         {
            _loc9_.addInput(param1);
         }
         if(param3)
         {
            if(param3)
            {
               param3.addChild(_loc10_);
            }
         }
         _loc12_.add(new Display(_loc10_,param3));
         _loc12_.add(_loc11_);
         _loc12_.add(new FollowInput(0.25));
         _loc12_.add(_loc9_);
         _loc12_.add(new Id("input"));
         var _loc5_:Sleep = new Sleep();
         _loc5_.ignoreOffscreenSleep = true;
         _loc5_.sleeping = false;
         _loc12_.add(_loc5_);
         _loc12_.ignoreGroupPause = true;
         if(PlatformUtils.isDesktop)
         {
            _loc6_ = new Cursor("click");
            _loc7_ = new MouseCursorData();
            _loc6_._cursorData = _loc7_;
            _loc12_.add(new SpriteSheet());
            _loc12_.add(_loc6_);
            _loc12_.add(new SpatialOffset());
            if(param2 != null)
            {
               _loc8_ = new CursorSystem(param4);
               param2.addSystem(_loc8_,2);
               if(!PlatformUtils.inBrowser)
               {
                  _loc8_.neverUseNativeCursors = true;
               }
            }
            addCursorLabel(param2,param3,_loc9_);
         }
         else if(param2 != null)
         {
            addMobileNavCursor(_loc12_,param2);
         }
         return _loc12_;
      }
      
      private function addCursorLabel(param1:Group, param2:DisplayObjectContainer, param3:Input) : void
      {
         var _loc7_:Entity = new Entity();
         var _loc6_:Display = new Display();
         _loc6_.displayObject = new Sprite();
         var _loc5_:DropShadowFilter = new DropShadowFilter(0,0,16777215,1,3,3,12,3);
         var _loc8_:TextField = new TextField();
         _loc8_.autoSize = "center";
         _loc8_.filters = [_loc5_];
         var _loc4_:TextStyleData = param1.shellApi.textManager.getStyleData("ui","tooltip");
         if(_loc4_)
         {
            TextUtils.applyStyle(_loc4_,_loc8_);
         }
         _loc6_.displayObject.addChild(_loc8_);
         _loc6_.displayObject.mouseEnabled = false;
         _loc6_.displayObject.mouseChildren = false;
         param2.addChild(_loc6_.displayObject);
         _loc7_.add(_loc6_);
         _loc7_.add(new Spatial());
         _loc7_.add(new FollowInput(0.2));
         _loc7_.add(param3);
         _loc7_.add(new CursorLabel(_loc8_));
         param1.addEntity(_loc7_);
      }
      
      private function addMobileNavCursor(param1:Entity, param2:Group) : void
      {
         param1.add(new Cursor("navigationArrow"));
         param2.shellApi.loadFile(param2.shellApi.assetPrefix + "ui/toolTip/navigationArrow.swf",mobileNavCursorLoaded,param1);
      }
      
      private function mobileNavCursorLoaded(param1:MovieClip, param2:Entity) : void
      {
         var _loc3_:Display = param2.get(Display);
         _loc3_.displayObject = Sprite(_loc3_.container.addChild(param1));
         _loc3_.displayObject.mouseChildren = false;
         _loc3_.displayObject.mouseEnabled = false;
         param2.get(Spatial).scale = 2;
         param1.visible = _loc3_.visible = false;
         if(param1.totalFrames > 1)
         {
            TimelineUtils.convertClip(MovieClip(_loc3_.displayObject),null,param2);
         }
         param2.add(new NavigationArrow());
      }
      
      private function sceneRemoved(param1:Scene) : void
      {
         _scene = null;
         shellApi.camera = null;
         shellApi.inputEntity = null;
         shellApi.player = null;
         if(param1.container && _container.contains(param1.container))
         {
            _container.removeChild(param1.container);
         }
         GroupManager(shellApi.getManager(GroupManager)).removeAll();
         SoundManager(shellApi.getManager(SoundManager)).clearSoundCache();
         System.gc();
         if(_newScene != null)
         {
            createScene(_newScene);
         }
      }
      
      private function sceneReady(param1:Group) : void
      {
         var _loc6_:String = null;
         var _loc7_:Boolean = false;
         var _loc9_:SharedObject = null;
         var _loc5_:ProfileManager = shellApi.profileManager;
         var _loc4_:ProfileData = _loc5_.active;
         var _loc2_:Number = _newSceneX;
         var _loc8_:Number = _newSceneY;
         var _loc3_:String = _newSceneDirection;
         if(_scene.sceneData)
         {
            if(_scene.sceneData.startPosition)
            {
               if(isNaN(_loc2_))
               {
                  _newSceneX = _loc2_ = _scene.sceneData.startPosition.x;
               }
               if(isNaN(_loc8_))
               {
                  _newSceneY = _loc8_ = _scene.sceneData.startPosition.y;
               }
            }
            if(_loc3_ == null)
            {
               _newSceneDirection = _loc3_ = _scene.sceneData.startDirection;
            }
            if(_loc4_ != null)
            {
               _loc6_ = shellApi.island;
               _loc7_ = true;
               if(shellApi.islandEvents)
               {
                  _loc7_ = shellApi.islandEvents.canSaveIslandLocation;
               }
               if("hub" == _loc6_)
               {
                  _loc7_ = false;
               }
               if(_loc7_ && _scene.sceneData.saveLocation)
               {
                  if(_loc4_.island)
                  {
                     trace("\nSceneManager::sceneReady() updates profile prevIsle to",_loc4_.island);
                     _loc4_.previousIsland = _loc4_.island;
                  }
                  else
                  {
                     trace("NOT GONNA NULL OUT profile\'s prevIsle:",_loc4_.previousIsland);
                  }
                  trace("NOW WE UPDATE PROFILE island to shellApi.island:",shellApi.island);
                  trace("LET\'S TRY UPDATING CHAR. last_island will be",_loc4_.previousIsland,"last_room",_loc4_.lastScene[_loc4_.previousIsland]);
                  trace("isle",shellApi.island,"room (storage)",ProxyUtils.convertSceneToStorageFormat(_scene),"room (server)",ProxyUtils.convertSceneToServerFormat(_scene));
                  _loc9_ = ProxyUtils.as2lso;
                  _loc9_.data.last_island = shellApi.island;
                  _loc9_.data.last_room = ProxyUtils.convertSceneToServerFormat(_scene);
                  _loc4_.island = shellApi.island;
                  _loc4_.scene = ClassUtils.getNameByObject(_newScene);
                  _loc5_.save();
                  shellApi.storeSceneVisit(currentScene,_loc2_,_loc8_,_loc3_);
               }
               else
               {
                  _loc4_.lastX = NaN;
                  _loc4_.lastY = NaN;
                  _loc4_.lastDirection = null;
               }
            }
         }
         _sceneSound.initScene(_scene.getData("sounds.xml",true),_scene);
         this.fadeIn(_sceneFadeInTime);
         hideLoadingTransition(_scene);
         _scene.addSystem(new PerformanceMonitorSystem(_container),1);
         _sceneX = _newSceneX;
         _sceneY = _newSceneY;
         _sceneDirection = _newSceneDirection;
         _sceneFadeInTime = 0.7;
         _sceneFadeOutTime = 0.5;
         _newScene = null;
         _newSceneX = NaN;
         _newSceneY = NaN;
         _newSceneDirection = null;
         if(shellApi.player && shellApi.specialAbilityManager)
         {
            shellApi.specialAbilityManager.restore(_loc4_.specialAbilities);
         }
         sceneLoaded.dispatch(param1);
      }
      
      public function fadeOutScene(param1:Boolean = true) : void
      {
         var _loc2_:Function = null;
         if(param1)
         {
            _sceneSound.exitScene();
            fadeOutSceneSounds();
            _scene.removalPending = true;
            _loc2_ = removeScene;
         }
         hideLoadingTransition(_scene);
         if(!_isSceneFaded)
         {
            _scene.screenEffects.fadeToBlack(_sceneFadeOutTime,Command.create(fadeOutComplete,_loc2_));
         }
         else if(_loc2_ != null)
         {
            _loc2_();
         }
      }
      
      private function fadeOutComplete(param1:Function = null) : void
      {
         _isSceneFaded = true;
         if(param1 != null)
         {
            param1();
         }
      }
      
      private function fadeOutSceneSounds() : void
      {
         var _loc1_:AudioNode = null;
         var _loc2_:NodeList = GroupManager(shellApi.getManager(GroupManager)).systemManager.getNodeList(AudioNode);
         var _loc3_:Number = 1 / (_sceneFadeOutTime * 60);
         _loc1_ = _loc2_.head;
         while(_loc1_)
         {
            _loc1_.audio.fadeAll(0,_loc3_);
            _loc1_ = _loc1_.next;
         }
      }
      
      private function fadeIn(param1:Number = NaN) : void
      {
         _isSceneFaded = false;
         if(isNaN(param1))
         {
            param1 = _sceneFadeInTime;
         }
         _scene.screenEffects.fadeFromBlack(param1);
      }
      
      private function hideLoadingTransition(param1:Scene) : void
      {
         var _loc2_:ITransition = param1.getGroupById("loadingScreen") as ITransition;
         if(_loc2_)
         {
            if(_loc2_.manualClose)
            {
               SceneUtil.showHud(param1,false);
               param1.groupContainer.visible = false;
               param1.pause();
               Group(_loc2_).unpause();
               _loc2_.transitionReady();
            }
            else
            {
               trace(this,"hideLoadingTransition()","transition = true","manualClose = false");
               Group(_loc2_).ready.remove(loadingTransitionReady);
               _loc2_.transitionOut();
            }
         }
      }
      
      private function showLoadingTransition(param1:Scene) : void
      {
         var _loc2_:ITransition = null;
         if(!param1.isReady)
         {
            if(loadingTransitionClass)
            {
               if(param1.getGroupById("loadingScreen") != null)
               {
                  trace(this," :: WARNING :: showLoadingTransition : transition class already exists");
               }
               else
               {
                  _loc2_ = new loadingTransitionClass(param1.transitionContainer);
                  Group(_loc2_).id = "loadingScreen";
                  param1.addChildGroup(Group(_loc2_));
                  Group(_loc2_).ready.addOnce(loadingTransitionReady);
               }
            }
         }
      }
      
      private function loadingTransitionReady(param1:ITransition) : void
      {
         param1.transitionIn();
      }
      
      public function get gameData() : GameData
      {
         return this._gameData;
      }
      
      public function set gameData(param1:GameData) : void
      {
         if(!_gameData)
         {
            _gameData = param1;
         }
      }
      
      public function get currentScene() : Scene
      {
         return _scene;
      }
      
      public function get sceneX() : Number
      {
         return this._sceneX;
      }
      
      public function get sceneY() : Number
      {
         return this._sceneY;
      }
   }
}

