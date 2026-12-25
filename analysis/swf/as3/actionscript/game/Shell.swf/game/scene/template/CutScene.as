package game.scene.template
{
   import ash.core.Entity;
   import engine.components.Audio;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.group.Scene;
   import engine.systems.RenderSystem;
   import engine.systems.TweenSystem;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import game.components.entity.Children;
   import game.components.entity.Dialog;
   import game.components.entity.character.Skin;
   import game.components.timeline.Timeline;
   import game.data.character.CharacterData;
   import game.data.character.CharacterSceneData;
   import game.data.character.LookConverter;
   import game.data.character.LookData;
   import game.data.character.NpcParser;
   import game.data.scene.SceneParser;
   import game.systems.input.InteractionSystem;
   import game.systems.motion.EdgeSystem;
   import game.systems.motion.FollowTargetSystem;
   import game.systems.timeline.TimelineClipSystem;
   import game.systems.timeline.TimelineControlSystem;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.PerformanceUtils;
   import game.util.PlatformUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   
   public class CutScene extends Scene
   {
      
      protected var _screen:MovieClip;
      
      private var _completeEvent:String = null;
      
      private var _player:Entity = null;
      
      protected var _sceneEntity:Entity;
      
      private var _border:Entity;
      
      private var _displayResolution:Point;
      
      private var _playerContainer:DisplayObjectContainer;
      
      private var _hasNpcs:Boolean = false;
      
      protected var _sceneAudio:Audio;
      
      private var _scale:Number;
      
      public var CUT_SCENE_RESOLUTION:Point = new Point(960,640);
      
      public var audioGroup:AudioGroup;
      
      public function CutScene()
      {
         super();
      }
      
      public function get player() : Entity
      {
         return _player;
      }
      
      public function get border() : Entity
      {
         return _border;
      }
      
      public function get sceneEntity() : Entity
      {
         return _sceneEntity;
      }
      
      public function get screen() : MovieClip
      {
         return _screen;
      }
      
      public function get resolution() : Point
      {
         return _displayResolution;
      }
      
      public function get completeEvent() : String
      {
         return _completeEvent;
      }
      
      public function get sceneAudio() : Audio
      {
         return _sceneAudio;
      }
      
      public function get scale() : Number
      {
         return _scale;
      }
      
      public function configData(param1:String, param2:String = null) : void
      {
         groupPrefix = param1;
         _completeEvent = param2;
      }
      
      override public function init(param1:DisplayObjectContainer = null) : void
      {
         super.init(param1);
         loadSceneConfiguration();
      }
      
      private function loadSceneConfiguration() : void
      {
         super.shellApi.fileLoadComplete.addOnce(loadData);
         super.loadFiles(["scene.xml"]);
      }
      
      private function loadData() : void
      {
         var _loc1_:SceneParser = new SceneParser();
         var _loc2_:XML = super.getData("scene.xml");
         super.sceneData = _loc1_.parse(_loc2_);
         if(super.sceneData.startPosition)
         {
            super.shellApi.profileManager.active.lastX = super.sceneData.startPosition.x;
            super.shellApi.profileManager.active.lastY = super.sceneData.startPosition.y;
            super.shellApi.profileManager.active.lastDirection = super.sceneData.startDirection;
         }
         if(super.sceneData.data.length > 0)
         {
            super.shellApi.fileLoadComplete.addOnce(loadSceneAssets);
            super.loadFiles(super.sceneData.data);
         }
         else
         {
            loadSceneAssets();
         }
      }
      
      private function loadSceneAssets() : void
      {
         super.shellApi.fileLoadComplete.addOnce(sceneAssetsLoaded);
         super.loadFiles(super.sceneData.assets);
      }
      
      protected function sceneAssetsLoaded() : void
      {
         var _loc1_:CharacterDialogGroup = null;
         _screen = super.getAsset(sceneData.assets[0],true) as MovieClip;
         groupContainer.addChild(_screen);
         addSystems();
         if(super.getData("sounds.xml") != null)
         {
            audioGroup = new AudioGroup();
            audioGroup.setupGroup(this,super.getData("sounds.xml"));
         }
         if(getData("dialog.xml") != null)
         {
            _loc1_ = new CharacterDialogGroup();
            _loc1_.setupGroup(this,getData("dialog.xml"),_screen);
         }
         _sceneEntity = convertScreen();
         if(_sceneEntity == null)
         {
            _sceneEntity = EntityUtils.createSpatialEntity(this,_screen,super.container);
         }
         else
         {
            _sceneEntity.add(new Spatial(_screen.x,_screen.y)).add(new Display(_screen,super.container));
         }
         _sceneEntity.add(new Id("cutscene_screen"));
         loadCharacters();
      }
      
      protected function convertScreen() : Entity
      {
         return TimelineUtils.convertAllClips(_screen,null,this,false);
      }
      
      protected function loadCharacters() : void
      {
         var _loc6_:Dictionary = null;
         var _loc4_:NpcParser = null;
         var _loc8_:CharacterData = null;
         var _loc3_:LookConverter = null;
         var _loc10_:LookData = null;
         var _loc9_:CharacterSceneData = null;
         var _loc5_:Entity = null;
         var _loc7_:Skin = null;
         var _loc1_:XML = super.getData("npcs.xml");
         if(_loc1_ != null)
         {
            _loc4_ = new NpcParser();
            _loc6_ = _loc4_.parse(_loc1_);
         }
         if(super.sceneData.startPosition != null)
         {
            if(_loc6_ == null)
            {
               _loc6_ = new Dictionary();
            }
            _loc8_ = new CharacterData();
            _loc8_.id = "player";
            _loc8_.type = "dummy";
            _loc8_.variant = "human";
            _loc8_.dynamicParts = true;
            _loc8_.position.x = super.sceneData.startPosition.x;
            _loc8_.position.y = super.sceneData.startPosition.y;
            _loc8_.direction = super.sceneData.startDirection;
            _loc8_.event = "default";
            if(shellApi.profileManager.active.look)
            {
               _loc3_ = new LookConverter();
               _loc10_ = _loc3_.lookDataFromPlayerLook(shellApi.profileManager.active.look);
               _loc8_.look = _loc10_;
            }
            else
            {
               _loc8_.look = new LookData();
            }
            _loc9_ = new CharacterSceneData(_loc8_.id);
            _loc9_.addCharData(_loc8_);
            _loc6_[_loc8_.id] = _loc9_;
         }
         var _loc11_:CharacterGroup = new CharacterGroup();
         if(_loc6_ != null)
         {
            _hasNpcs = true;
            _loc11_.setupGroup(this,_screen,null,loaded);
            for each(var _loc2_:CharacterSceneData in _loc6_)
            {
               _loc7_ = new Skin();
               _loc7_.allowSpecialAbilities = false;
               _loc2_.setType("dummy");
               _loc5_ = _loc11_.characterCreator.createFromCharSceneData(this,_loc2_,container);
               _loc5_.add(_loc7_);
               _loc11_.addLoadCheck(_loc5_);
               if(_loc2_.charId == "player")
               {
                  super.shellApi.player = _loc5_;
               }
            }
         }
         else
         {
            _loc11_.setupGroup(this,container);
            loaded();
         }
      }
      
      protected function addSystems() : void
      {
         addSystem(new TweenSystem());
         addSystem(new InteractionSystem());
         addSystem(new TimelineControlSystem());
         addSystem(new TimelineClipSystem());
         addSystem(new RenderSystem());
         addSystem(new FollowTargetSystem());
         addSystem(new EdgeSystem());
      }
      
      override public function loaded() : void
      {
         audioGroup.addAudioToEntity(_sceneEntity);
         _sceneAudio = _sceneEntity.get(Audio);
         _scale = DisplayUtils.fitDisplayToScreen(this,container,CUT_SCENE_RESOLUTION);
         if(PlatformUtils.isMobileOS)
         {
            convertContainer(screen,PerformanceUtils.defaultBitmapQuality);
         }
         _player = shellApi.player;
         SceneUtil.lockInput(this);
         setTimelineHandler();
         if(_hasNpcs)
         {
            setUpCharacters();
         }
         else
         {
            start();
         }
      }
      
      public function setUpCharacters() : void
      {
         start();
      }
      
      protected function setTimelineHandler() : void
      {
         var _loc1_:Timeline = _sceneEntity.get(Timeline);
         if(_loc1_ != null)
         {
            _loc1_.handleLabel("ending",end);
         }
      }
      
      public function start(... rest) : void
      {
         childrenPlay(_sceneEntity);
         super.groupReady();
      }
      
      protected function childrenPlay(param1:Entity) : void
      {
         var _loc4_:int = 0;
         if(param1.has(Id))
         {
            trace(" CutScene :: childrenPlay : id : " + param1.get(Id).id);
         }
         var _loc3_:Timeline = param1.get(Timeline);
         if(_loc3_ != null)
         {
            _loc3_.labelReached.add(onLabelReached);
            _loc3_.play();
         }
         var _loc2_:Children = param1.get(Children);
         if(_loc2_ != null)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc2_.children.length)
            {
               childrenPlay(_loc2_.children[_loc4_]);
               _loc4_++;
            }
         }
      }
      
      public function setEntityContainer(param1:Entity, param2:DisplayObjectContainer, param3:Number = NaN, param4:Number = NaN, param5:Boolean = false) : void
      {
         var _loc7_:Point = null;
         var _loc8_:Display = param1.get(Display);
         var _loc6_:Dialog = param1.get(Dialog);
         if(param5)
         {
            _loc7_ = DisplayUtils.localToLocalPoint(new Point(),_loc8_.container,param2);
            if(isNaN(param3))
            {
               param3 = _loc7_.x;
            }
            else
            {
               param3 += _loc7_.x;
            }
            if(isNaN(param4))
            {
               param4 = _loc7_.y;
            }
            else
            {
               param4 += _loc7_.y;
            }
         }
         _loc8_.setContainer(param2);
         var _loc9_:Spatial = param1.get(Spatial);
         if(!isNaN(param3))
         {
            _loc9_.x = param3;
         }
         if(!isNaN(param4))
         {
            _loc9_.y = param4;
         }
      }
      
      public function onLabelReached(param1:String) : void
      {
      }
      
      public function end() : void
      {
         var _loc1_:Timeline = _sceneEntity.get(Timeline);
         if(_loc1_ != null)
         {
            _loc1_.gotoAndStop(_loc1_.currentIndex);
         }
         if(completeEvent != null)
         {
            shellApi.triggerEvent(completeEvent,true);
         }
      }
   }
}

