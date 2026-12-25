package game.util
{
   import ash.core.Entity;
   import com.poptropica.AppConfig;
   import engine.ShellApi;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.components.SpriteSheet;
   import engine.group.Group;
   import engine.group.Scene;
   import engine.systems.CameraSystem;
   import engine.systems.MotionSystem;
   import engine.util.Command;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.ui.Mouse;
   import flash.utils.Dictionary;
   import game.components.Timer;
   import game.components.entity.Sleep;
   import game.components.entity.character.CharacterMotionControl;
   import game.components.input.Input;
   import game.components.timeline.Timeline;
   import game.components.ui.Cursor;
   import game.creators.entity.EmitterCreator;
   import game.data.TimedEvent;
   import game.data.character.LookConverter;
   import game.data.character.LookData;
   import game.data.scene.CameraLayerData;
   import game.data.scene.SceneData;
   import game.managers.ScreenManager;
   import game.particles.emitter.CoinEmitter;
   import game.scene.template.CameraGroup;
   import game.scene.template.GameScene;
   import game.scene.template.SceneUIGroup;
   import game.systems.TimerSystem;
   import game.systems.motion.NavigationSystem;
   import game.systems.motion.PositionSmoothingSystem;
   import game.systems.ui.WordBalloonSystem;
   import game.ui.hud.Hud;
   import org.osflash.signals.Signal;
   
   public class SceneUtil
   {
      
      public static const TIMER_ID:String = "timer";
      
      public static const LOCK_ICON:String = "lockIcon";
      
      public static const SAVE_ICON:String = "saveIcon";
      
      public static const FILES_MERGE:String = "merge";
      
      public static const FILES_COMBINE:String = "combine";
      
      public static const FILES_IGNORE:String = "ignore";
      
      public function SceneUtil()
      {
         super();
      }
      
      public static function getDialogComplete(param1:Group) : Signal
      {
         var _loc2_:WordBalloonSystem = param1.getSystem(WordBalloonSystem) as WordBalloonSystem;
         if(_loc2_)
         {
            return _loc2_.dialogComplete;
         }
         trace(" Error :: SceneUtil :: getDialogComplete :: WordBalloonSystem has not been added to scene ");
         return null;
      }
      
      public static function removeIslandParts(param1:Group) : void
      {
         var _loc3_:LookConverter = null;
         var _loc9_:LookData = null;
         var _loc8_:String = null;
         var _loc7_:String = null;
         var _loc2_:String = null;
         var _loc5_:int = 0;
         var _loc4_:ShellApi = param1.shellApi;
         var _loc6_:Vector.<Vector.<String>> = _loc4_.islandEvents.removeIslandParts;
         if(_loc6_.length > 0 && _loc4_.profileManager.active.look != null)
         {
            _loc3_ = new LookConverter();
            _loc9_ = _loc3_.lookDataFromPlayerLook(_loc4_.profileManager.active.look);
            _loc5_ = 0;
            while(_loc5_ < _loc6_.length)
            {
               _loc8_ = _loc6_[_loc5_][0];
               _loc7_ = _loc6_[_loc5_][1];
               if(_loc6_[_loc5_][1] == _loc9_.getValue(_loc8_))
               {
                  _loc2_ = _loc6_[_loc5_].length > 2 ? _loc6_[_loc5_][2] : null;
                  if(_loc2_ == null)
                  {
                     _loc2_ = SkinUtils.PARTS_REQUIRED.indexOf(_loc8_) > -1 ? SkinUtils.getDefaultPart(_loc8_) : "empty";
                  }
                  _loc9_.setValue(_loc8_,_loc2_);
               }
               _loc5_++;
            }
            _loc4_.saveLook(_loc9_);
         }
      }
      
      public static function mergeSharedData(param1:Scene, param2:String, param3:String = null) : XML
      {
         var _loc7_:Array = null;
         var _loc4_:XML = null;
         var _loc5_:int = 0;
         var _loc6_:XML = param1.getData(param2);
         if(param1.sceneData.absoluteFilePaths.length > 0)
         {
            _loc7_ = ArrayUtils.getMatchingElements(param2,param1.sceneData.absoluteFilePaths);
         }
         if(_loc7_ != null)
         {
            _loc5_ = 0;
            while(_loc5_ < _loc7_.length)
            {
               _loc4_ = param1.getData(_loc7_[_loc5_],false,true,true);
               if(_loc4_ == null)
               {
                  _loc4_ = param1.getData(_loc7_[_loc5_],false,true,false);
               }
               if(_loc4_ != null)
               {
                  if(_loc6_ == null)
                  {
                     _loc6_ = _loc4_;
                  }
                  else
                  {
                     DataUtils.mergeXML(_loc6_,_loc4_,param3);
                  }
               }
               _loc5_++;
            }
         }
         return _loc6_;
      }
      
      public static function mainStreetClass(param1:String) : Class
      {
         return ClassUtils.getClassByName("game.scenes." + param1 + ".mainStreet.MainStreet");
      }
      
      public static function isMainStreetClass(param1:*) : Boolean
      {
         var _loc2_:String = ClassUtils.getNameByObject(param1);
         return _loc2_.indexOf("mainStreet") > -1;
      }
      
      public static function addTimedEvent(param1:Group, param2:TimedEvent, param3:String = "") : TimedEvent
      {
         var _loc4_:Timer = SceneUtil.getTimer(param1,param3);
         _loc4_.addTimedEvent(param2);
         return param2;
      }
      
      public static function delay(param1:Group, param2:Number, param3:Function) : TimedEvent
      {
         var _loc4_:Timer = SceneUtil.getTimer(param1);
         var _loc5_:TimedEvent = new TimedEvent(param2,1,param3);
         _loc4_.addTimedEvent(_loc5_);
         return _loc5_;
      }
      
      public static function getTimer(param1:Group, param2:String = "") : Timer
      {
         var _loc3_:Timer = null;
         var _loc4_:Id = null;
         param2 = param2 == "" ? "timer" : param2;
         var _loc5_:Entity = param1.getEntityById(param2);
         if(_loc5_)
         {
            return _loc5_.get(Timer);
         }
         _loc5_ = new Entity();
         _loc3_ = new Timer();
         _loc5_.add(_loc3_);
         param1.addSystem(new TimerSystem(),2);
         _loc4_ = new Id();
         _loc4_.id = param2;
         _loc5_.add(_loc4_);
         param1.addEntity(_loc5_);
         return _loc3_;
      }
      
      public static function hideCustomCursor(param1:Entity) : void
      {
         param1.remove(SpriteSheet);
         var _loc2_:Display = param1.get(Display);
         if(_loc2_)
         {
            if(_loc2_.container && _loc2_.displayObject)
            {
               _loc2_.container.removeChild(_loc2_.displayObject);
            }
         }
         Mouse.show();
      }
      
      public static function showCustomCursor(param1:Entity) : void
      {
         param1.add(new SpriteSheet());
         var _loc2_:Cursor = param1.get(Cursor);
         if(_loc2_)
         {
            _loc2_._invalidate = true;
         }
         Mouse.hide();
      }
      
      public static function getInput(param1:Group) : Input
      {
         if(param1.shellApi.inputEntity)
         {
            return param1.shellApi.inputEntity.get(Input) as Input;
         }
         return null;
      }
      
      public static function timedLockInput(param1:Group, param2:Boolean = true, param3:Boolean = false, param4:Number = 0) : void
      {
         SceneUtil.lockInput(param1,param2,param3);
         addTimedEvent(param1,new TimedEvent(param4,1,Command.create(SceneUtil.lockInput,param1,false,false)));
      }
      
      public static function lockInput(param1:Group, param2:Boolean = true, param3:Boolean = false) : void
      {
         if(!param1.shellApi.inputEntity)
         {
            return;
         }
         var _loc4_:Input = param1.shellApi.inputEntity.get(Input);
         _loc4_.lockInput = param2;
         _loc4_.lockPosition = param3;
         _loc4_.inputActive = false;
         _loc4_.inputStateDown = false;
         if(AppConfig.mobile)
         {
            SceneUtil.createLockIcon(param1,param2);
         }
      }
      
      public static function createLockIcon(param1:Group, param2:Boolean) : void
      {
         var _loc3_:Entity = param1.getEntityById("lockIcon");
         if(param2)
         {
            if(!_loc3_)
            {
               param1.shellApi.loadFile(param1.shellApi.assetPrefix + "ui/general/load_wheel.swf",Command.create(lockIconLoaded,param1));
            }
         }
         else if(_loc3_)
         {
            param1.removeEntity(_loc3_);
         }
      }
      
      private static function lockIconLoaded(param1:MovieClip, param2:Group) : void
      {
         if(!param2.groupManager.hasGroup(param2))
         {
            return;
         }
         if(!param2.shellApi.inputEntity)
         {
            return;
         }
         if(!param2.shellApi.inputEntity.get(Input).lockInput)
         {
            return;
         }
         if(param2.getEntityById("lockIcon"))
         {
            return;
         }
         var _loc4_:Entity = new Entity();
         param2.addEntity(_loc4_);
         _loc4_.add(new Id("lockIcon"));
         _loc4_.add(new Spatial(param2.shellApi.viewportWidth - 50,param2.shellApi.viewportHeight - 70));
         _loc4_.add(new Display(param1,ScreenManager(param2.shellApi.getManager(ScreenManager)).overlayContainer));
         var _loc3_:Motion = new Motion();
         _loc3_.rotationVelocity = 350;
         _loc4_.add(_loc3_);
         if(!param2.getSystem(MotionSystem))
         {
            param2.addSystem(new MotionSystem(),10);
         }
         if(!param2.getSystem(PositionSmoothingSystem))
         {
            param2.addSystem(new PositionSmoothingSystem(),81);
         }
      }
      
      public static function createSaveIcon(param1:Group) : void
      {
         var _loc2_:Entity = param1.getEntityById("saveIcon");
         if(_loc2_ || param1.removalPending)
         {
            return;
         }
         param1.shellApi.loadFile(param1.shellApi.assetPrefix + "ui/general/saving.swf",Command.create(saveIconLoaded,param1));
      }
      
      private static function saveIconLoaded(param1:MovieClip, param2:Group) : void
      {
         if(!param2.groupManager.hasGroup(param2) || param2.removalPending)
         {
            return;
         }
         var _loc3_:Entity = param2.getEntityById("saveIcon");
         if(_loc3_)
         {
            return;
         }
         var _loc6_:Entity = new Entity("saveIcon");
         param2.addEntity(_loc6_);
         var _loc5_:Spatial = new Spatial(param2.shellApi.viewportWidth - 75,param2.shellApi.viewportHeight - 25);
         param1.x = _loc5_.x;
         param1.y = _loc5_.y;
         _loc6_.add(new Id("saveIcon"));
         _loc6_.add(_loc5_);
         _loc6_.add(new Display(param1,ScreenManager(param2.shellApi.getManager(ScreenManager)).overlayContainer));
         _loc6_.add(new Sleep(false,true));
         _loc6_.ignoreGroupPause = true;
         TimelineUtils.convertClip(param1,param2,_loc6_);
         var _loc4_:Timeline = _loc6_.get(Timeline);
         _loc4_.handleLabel("ending",Command.create(param2.removeEntity,_loc6_,true));
      }
      
      public static function setCameraTarget(param1:Scene, param2:Entity, param3:Boolean = false, param4:Number = 0.2) : void
      {
         var _loc5_:Sleep = null;
         var _loc6_:CameraGroup = null;
         var _loc7_:Spatial = param2.get(Spatial) as Spatial;
         if(_loc7_)
         {
            _loc5_ = param2.get(Sleep);
            if(_loc5_)
            {
               _loc5_.sleeping = false;
            }
            _loc6_ = param1.getGroupById("cameraGroup") as CameraGroup;
            if(_loc6_)
            {
               _loc6_.target = _loc7_;
               _loc6_.rate = param4;
               CameraSystem(_loc6_.getSystem(CameraSystem)).jumpToTarget = param3;
            }
         }
      }
      
      public static function setCameraPoint(param1:Scene, param2:Number, param3:Number, param4:Boolean = false, param5:Number = 0.2) : void
      {
         var _loc6_:CameraGroup = param1.getGroupById("cameraGroup") as CameraGroup;
         if(_loc6_)
         {
            _loc6_.target = new Spatial(param2,param3);
            _loc6_.rate = param5;
            CameraSystem(_loc6_.getSystem(CameraSystem)).jumpToTarget = param4;
         }
      }
      
      public static function getCameraLayerDataById(param1:SceneData, param2:String) : CameraLayerData
      {
         var _loc4_:CameraLayerData = null;
         var _loc3_:Dictionary = null;
         for each(_loc3_ in param1.layers)
         {
            for each(_loc4_ in _loc3_)
            {
               if(_loc4_.id == param2)
               {
                  return _loc4_;
               }
            }
         }
         return null;
      }
      
      public static function zeroRotation(param1:Entity) : void
      {
         MotionUtils.zeroMotion(param1);
         var _loc3_:CharacterMotionControl = param1.get(CharacterMotionControl);
         if(_loc3_)
         {
            _loc3_.spinning = false;
            _loc3_.spinEnd = true;
         }
         var _loc2_:Motion = param1.get(Motion);
         if(_loc2_)
         {
            _loc2_.rotation = _loc2_.rotationVelocity = _loc2_.rotationAcceleration = 0;
         }
      }
      
      public static function showPath(param1:Scene, param2:Boolean = true) : void
      {
         var _loc3_:NavigationSystem = param1.getSystem(NavigationSystem) as NavigationSystem;
         if(_loc3_)
         {
            _loc3_.debug = param2;
         }
      }
      
      public static function showHud(param1:Group, param2:Boolean = true) : void
      {
         var _loc3_:Hud = null;
         var _loc4_:SceneUIGroup = param1.getGroupById("ui") as SceneUIGroup;
         if(_loc4_ != null)
         {
            _loc3_ = _loc4_.getGroupById("hud") as Hud;
            if(_loc3_ != null)
            {
               _loc3_.show(param2);
            }
         }
      }
      
      public static function getCoins(param1:GameScene, param2:int, param3:Entity = null) : void
      {
         if(param3 == null)
         {
            param3 = param1.player;
         }
         var _loc8_:Point = DisplayUtils.localToLocal(EntityUtils.getDisplayObject(param3),param1.overlayContainer);
         var _loc7_:Hud = param1.getGroupById("hud") as Hud;
         var _loc5_:Entity = _loc7_.getButtonById("Hud");
         var _loc4_:Spatial = _loc5_.get(Spatial);
         var _loc6_:CoinEmitter = new CoinEmitter(param2,new Point(_loc4_.x,_loc4_.y),_loc8_);
         var _loc9_:Entity = EmitterCreator.create(param1,param1.overlayContainer,_loc6_);
         delay(param1,2,Command.create(gaveCoins,param1,_loc7_,_loc9_));
      }
      
      private static function gaveCoins(param1:GameScene, param2:Hud, param3:Entity) : void
      {
         param1.removeEntity(param3);
         param2.whiten();
      }
   }
}

