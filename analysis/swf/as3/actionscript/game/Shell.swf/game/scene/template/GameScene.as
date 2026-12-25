package game.scene.template
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Spatial;
   import engine.creators.CameraLayerCreator;
   import engine.group.Scene;
   import engine.systems.CameraSystem;
   import engine.systems.MotionSystem;
   import engine.systems.RenderSystem;
   import engine.systems.TweenSystem;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   import game.components.motion.TargetSpatial;
   import game.managers.PhotoManager;
   import game.managers.SceneDataManager;
   import game.systems.entity.SleepSystem;
   import game.systems.entity.character.DialogInteractionSystem;
   import game.systems.input.InteractionSystem;
   import game.systems.input.MotionControlInputMapSystem;
   import game.systems.motion.EdgeSystem;
   import game.systems.motion.FollowTargetSystem;
   import game.systems.motion.NavigationSystem;
   import game.systems.motion.PositionSmoothingSystem;
   import game.systems.motion.TargetEntitySystem;
   import game.systems.scene.SceneInteractionSystem;
   import game.util.ArrayUtils;
   import game.util.DataUtils;
   import game.util.GroupUtils;
   import game.util.MotionUtils;
   import game.util.SceneUtil;
   
   public class GameScene extends Scene
   {
      
      public static const SCENE_FILE_NAME:String = "scene.xml";
      
      public static const DIALOG_FILE_NAME:String = "dialog.xml";
      
      public static const NPCS_FILE_NAME:String = "npcs.xml";
      
      public static const ITEMS_FILE_NAME:String = "items.xml";
      
      public static const SOUNDS_FILE_NAME:String = "sounds.xml";
      
      public static const PHOTOS_FILE_NAME:String = "photos.xml";
      
      public static const DOORS_FILE_NAME:String = "doors.xml";
      
      public static const HITS_FILE_NAME:String = "hits.xml";
      
      public var minCameraScale:Number = 1;
      
      public var initialScale:Number = 1;
      
      public var uiLayer:Sprite;
      
      public var defaultCursor:String = "target";
      
      protected var _hitContainer:DisplayObjectContainer;
      
      protected var showHits:Boolean = false;
      
      private var _sceneDataManager:SceneDataManager;
      
      private var _allItemsLoaded:Boolean = false;
      
      private var _waitingOnItemLoad:Boolean = false;
      
      private var _waitingOnCameraUpdate:Boolean = true;
      
      public function GameScene()
      {
         super();
      }
      
      override public function destroy() : void
      {
         _hitContainer = null;
         this.uiLayer = null;
         super.destroy();
      }
      
      override public function init(param1:DisplayObjectContainer = null) : void
      {
         if(!DataUtils.validString(super.groupPrefix))
         {
            super.groupPrefix = GroupUtils.generateGroupPrefixFromClassPath(this);
         }
         super.init(param1);
         load();
      }
      
      override public function load() : void
      {
         _sceneDataManager = new SceneDataManager(this);
         _sceneDataManager.loaded.addOnce(addGroups);
         _sceneDataManager.loadSceneConfiguration("scene.xml");
      }
      
      override public function loaded() : void
      {
         addSleep();
         super.loaded();
         super.shellApi.defaultCursor = defaultCursor;
      }
      
      override public function resize(param1:Number, param2:Number) : void
      {
         var _loc3_:CameraSystem = this.systemManager.getSystem(CameraSystem) as CameraSystem;
         _loc3_.resize(param1,param2,_loc3_.areaWidth,_loc3_.areaHeight);
         super.container.x = _loc3_.viewportWidth * 0.5;
         super.container.y = _loc3_.viewportHeight * 0.5;
         super.resize(param1,param2);
      }
      
      protected function addGroups() : void
      {
         var _loc3_:AudioGroup = addAudio();
         var _loc1_:XML = super.getData("dialog.xml");
         var _loc2_:Boolean = ArrayUtils.getMatchingElements("dialog.xml",sceneData.absoluteFilePaths) || _loc1_ != null;
         if(super.sceneData.layers || _loc2_)
         {
            addCamera();
         }
         if(_hitContainer)
         {
            addCollisions(_loc3_);
         }
         if((super.getData("npcs.xml") != null || super.sceneData.hasPlayer) && !super.sceneData.noCharacters)
         {
            addCharacters();
            if(_loc2_)
            {
               addCharacterDialog(this.uiLayer);
            }
         }
         else if(super.getGroupById("cameraGroup") != null)
         {
            _waitingOnCameraUpdate = false;
         }
         else
         {
            cameraReady();
         }
         addDoors(_loc3_);
         addItems();
         addActions();
         if(shellApi.getManager(PhotoManager))
         {
            addPhotos();
         }
         addBaseSystems();
      }
      
      protected function addBaseSystems() : void
      {
         super.addSystem(new SceneInteractionSystem(),103);
         super.addSystem(new InteractionSystem(),2);
         super.addSystem(new MotionControlInputMapSystem(),2);
         super.addSystem(new TargetEntitySystem(),2);
         super.addSystem(new FollowTargetSystem(),10);
         super.addSystem(new RenderSystem(),92);
         super.addSystem(new EdgeSystem(),93);
         super.addSystem(new TweenSystem(),2);
         super.addSystem(new MotionSystem(),10);
         super.addSystem(new PositionSmoothingSystem(),81);
      }
      
      protected function addCamera() : void
      {
         var _loc1_:CameraGroup = super.getGroupById("cameraGroup") as CameraGroup;
         if(_loc1_ == null)
         {
            _loc1_ = new CameraGroup();
         }
         var _loc2_:Boolean = true;
         if(super.sceneData.cameraLimits == null)
         {
            _loc2_ = false;
            super.sceneData.cameraLimits = new Rectangle(0,0,super.shellApi.viewportWidth,super.shellApi.viewportHeight);
         }
         _loc1_.setupScene(this,this.initialScale,_loc2_);
         var _loc3_:Entity = super.getEntityById("interactive");
         if(_loc3_ == null)
         {
            _loc3_ = super.getEntityById("hits");
         }
         if(_loc3_ != null)
         {
            _hitContainer = Display(_loc3_.get(Display)).displayObject;
         }
         var _loc4_:CameraLayerCreator = new CameraLayerCreator();
         this.uiLayer = new Sprite();
         this.uiLayer.name = "uiLayer";
         super.addEntity(_loc4_.create(this.uiLayer,1,"uiLayer"));
         super.groupContainer.addChild(this.uiLayer);
      }
      
      protected function addCharacterDialog(param1:Sprite) : void
      {
         var _loc3_:CharacterDialogGroup = new CharacterDialogGroup();
         var _loc2_:XML = SceneUtil.mergeSharedData(this,"dialog.xml","combine");
         _loc3_.setupGroup(this,_loc2_,param1);
      }
      
      protected function addCharacters() : void
      {
         var _loc2_:DisplayObjectContainer = _hitContainer ? _hitContainer : super.groupContainer;
         var _loc1_:CharacterGroup = new CharacterGroup();
         _loc1_.setupScene(this,_loc2_,super.getData("npcs.xml"),allCharactersLoaded,super.sceneData.hasPlayer);
         super.addSystem(new DialogInteractionSystem(),114);
         super.addSystem(new NavigationSystem(),2);
      }
      
      protected function addSleep() : void
      {
         var _loc1_:SleepSystem = new SleepSystem();
         if(super.shellApi.camera)
         {
            _loc1_.awakeArea = super.shellApi.camera.viewport;
         }
         if(super.shellApi.backgroundContainer)
         {
            _loc1_.visibleArea = super.shellApi.backgroundContainer;
         }
         super.addSystem(_loc1_,2);
      }
      
      protected function addCollisions(param1:AudioGroup) : void
      {
         var _loc3_:CollisionGroup = new CollisionGroup();
         var _loc2_:XML = SceneUtil.mergeSharedData(this,"hits.xml","ignore");
         _loc3_.setupScene(this,_loc2_,_hitContainer,param1,this.showHits);
      }
      
      protected function addItems() : void
      {
         var _loc1_:ItemGroup = new ItemGroup();
         _loc1_.setupScene(this,super.getData("items.xml",true),_hitContainer,allItemsLoaded);
      }
      
      protected function addAudio() : AudioGroup
      {
         var _loc2_:AudioGroup = null;
         var _loc1_:XML = SceneUtil.mergeSharedData(this,"sounds.xml","combine");
         if(_loc1_ != null)
         {
            _loc2_ = new AudioGroup();
            _loc2_.setupGroup(this,_loc1_);
         }
         return _loc2_;
      }
      
      protected function addActions() : void
      {
         var _loc2_:ActionsGroup = null;
         var _loc1_:XML = super.getData("actions.xml",true);
         if(_loc1_)
         {
            _loc2_ = new ActionsGroup();
            _loc2_.setupGroup(this,_loc1_);
         }
      }
      
      protected function addPhotos() : void
      {
         var _loc2_:PhotoGroup = null;
         var _loc1_:XML = super.getData("photos.xml",true);
         if(_loc1_ != null)
         {
            _loc2_ = new PhotoGroup();
            _loc2_.setupScene(this,_loc1_,_hitContainer);
         }
      }
      
      protected function addDoors(param1:AudioGroup, param2:XML = null) : void
      {
         var _loc3_:DoorGroup = null;
         if(param2 == null)
         {
            param2 = super.getData("doors.xml",true);
         }
         if(param2 != null)
         {
            _loc3_ = new shellApi.islandManager.doorGroupClass();
            _loc3_.setupScene(this,param2,_hitContainer,param1);
         }
      }
      
      protected function setTarget(param1:Entity) : void
      {
         var _loc2_:CameraGroup = super.getGroupById("cameraGroup") as CameraGroup;
         if(_loc2_ != null)
         {
            _loc2_.setTarget(param1.get(Spatial),true);
            waitForCameraUpdate();
         }
         MotionUtils.followInputEntity(param1,super.shellApi.inputEntity,true);
      }
      
      protected function allCharactersLoaded() : void
      {
         if(super.shellApi.player)
         {
            setTarget(super.shellApi.player);
            super.shellApi.inputEntity.add(new TargetSpatial(super.shellApi.player.get(Spatial)));
            Display(super.shellApi.player.get(Display)).displayObject.mouseEnabled = false;
         }
         else
         {
            _waitingOnCameraUpdate = false;
         }
         if(!_waitingOnCameraUpdate)
         {
            cameraReady();
         }
      }
      
      private function waitForCameraUpdate() : void
      {
         _waitingOnCameraUpdate = true;
         var _loc1_:CameraGroup = super.getGroupById("cameraGroup") as CameraGroup;
         _loc1_.ready.addOnce(cameraReady);
      }
      
      private function cameraReady(... rest) : void
      {
         _waitingOnCameraUpdate = false;
         if(_allItemsLoaded)
         {
            loaded();
         }
         else
         {
            _waitingOnItemLoad = true;
         }
      }
      
      private function allItemsLoaded() : void
      {
         _allItemsLoaded = true;
         if(!_waitingOnCameraUpdate)
         {
            loaded();
         }
      }
      
      public function get player() : Entity
      {
         return super.shellApi.player;
      }
      
      public function get hitContainer() : DisplayObjectContainer
      {
         return _hitContainer;
      }
      
      public function get sceneDataManager() : SceneDataManager
      {
         return _sceneDataManager;
      }
   }
}

