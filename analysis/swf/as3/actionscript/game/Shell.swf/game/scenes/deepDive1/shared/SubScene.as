package game.scenes.deepDive1.shared
{
   import ash.core.Entity;
   import com.greensock.easing.Back;
   import com.greensock.easing.Sine;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.components.Tween;
   import engine.creators.CameraLayerCreator;
   import engine.creators.InteractionCreator;
   import engine.group.Group;
   import engine.group.Scene;
   import engine.systems.PositionalAudioSystem;
   import engine.systems.TweenSystem;
   import engine.util.Command;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.text.TextFormat;
   import game.components.entity.Dialog;
   import game.components.entity.Sleep;
   import game.components.motion.Swarmer;
   import game.components.render.Light;
   import game.components.render.LightOverlay;
   import game.components.render.LightRange;
   import game.components.scene.SceneInteraction;
   import game.creators.ui.ToolTipCreator;
   import game.data.character.LookConverter;
   import game.data.character.LookData;
   import game.data.character.PlayerLook;
   import game.data.item.SceneItemData;
   import game.data.scene.SceneParser;
   import game.data.ui.TransitionData;
   import game.managers.EntityPool;
   import game.scene.template.AudioGroup;
   import game.scene.template.CameraGroup;
   import game.scene.template.CharacterDialogGroup;
   import game.scene.template.CollisionGroup;
   import game.scene.template.DoorGroup;
   import game.scene.template.ItemGroup;
   import game.scene.template.PhotoGroup;
   import game.scene.template.SceneUIGroup;
   import game.scenes.deepDive1.DeepDive1Events;
   import game.scenes.deepDive1.shared.components.Filmable;
   import game.scenes.deepDive1.shared.creators.SpawnFishCreator;
   import game.scenes.deepDive1.shared.groups.SubGroup;
   import game.scenes.deepDive1.shared.systems.FishMovementSystem;
   import game.scenes.deepDive1.shared.systems.SpawnSystem;
   import game.scenes.deepDive2.DeepDive2Events;
   import game.scenes.deepDive2.shared.AtlantisMessageWindow;
   import game.systems.audio.HitAudioSystem;
   import game.systems.entity.SleepSystem;
   import game.systems.hit.ItemHitSystem;
   import game.systems.input.InteractionSystem;
   import game.systems.motion.EdgeSystem;
   import game.systems.motion.FollowTargetSystem;
   import game.systems.motion.WaveMotionSystem;
   import game.systems.render.LightRangeSystem;
   import game.systems.render.LightSystem;
   import game.systems.scene.SceneInteractionSystem;
   import game.systems.timeline.TimelineClipSystem;
   import game.systems.timeline.TimelineControlSystem;
   import game.ui.hud.Hud;
   import game.ui.popup.CharacterDialogWindow;
   import game.util.BitmapUtils;
   import game.util.CharUtils;
   import game.util.MotionUtils;
   import game.util.SceneUtil;
   
   public class SubScene extends Scene
   {
      
      public static const PLAYER_ID:String = "dummyPlayer";
      
      private const CHARACTER_TEXT:TextFormat = new TextFormat("CreativeBlock BB",16,16777215,false,false,null,null,null,"left",null,10,null,0);
      
      public var uiLayer:Sprite;
      
      protected var showHits:Boolean = false;
      
      protected var _events:DeepDive1Events;
      
      protected var _events2:DeepDive2Events;
      
      protected var _hitContainer:DisplayObjectContainer;
      
      protected var _dialogWindow:AtlantisMessageWindow;
      
      protected var _useHud:Boolean = true;
      
      protected var _playerDummy:Entity;
      
      private var _playerSubLook:LookData;
      
      private var _totalSchoolFish:Number = 0;
      
      private var _fishCreator:SpawnFishCreator;
      
      private var _fishPool:EntityPool;
      
      public var initialScale:Number = 1;
      
      public function SubScene()
      {
         super();
         _events = new DeepDive1Events();
         _events2 = new DeepDive2Events();
      }
      
      override public function destroy() : void
      {
         super.shellApi.eventTriggered.removeAll();
         this.uiLayer = null;
         super.destroy();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.init(container);
         load();
      }
      
      override public function load() : void
      {
         super.loadFiles(["scene.xml"],false,true,parseSceneData);
      }
      
      override public function loaded() : void
      {
         (super.getGroupById("hud") as Hud).disableButton("Costumizer");
         super.loaded();
      }
      
      protected function parseSceneData() : void
      {
         var parser:SceneParser = new SceneParser();
         var sceneXml:XML = super.getData("scene.xml");
         super.sceneData = parser.parse(sceneXml);
         if(isNaN(super.shellApi.profileManager.active.lastX) || isNaN(super.shellApi.profileManager.active.lastY))
         {
            super.shellApi.profileManager.active.lastX = super.sceneData.startPosition.x;
            super.shellApi.profileManager.active.lastY = super.sceneData.startPosition.y;
            super.shellApi.profileManager.active.lastDirection = super.sceneData.startDirection;
         }
         if(super.sceneData.absoluteFilePaths.length > 0)
         {
            super.shellApi.fileLoadComplete.addOnce(loadData);
            super.loadFiles(super.sceneData.absoluteFilePaths,true,super.sceneData.prependTypePath);
         }
         else
         {
            loadData();
         }
      }
      
      protected function loadData() : void
      {
         super.loadFiles(super.sceneData.data,false,true,loadAssets);
      }
      
      protected function loadAssets() : void
      {
         super.loadFiles(super.sceneData.assets,false,true,onAssetsLoaded);
      }
      
      private function onAssetsLoaded() : void
      {
         var audioGroup:AudioGroup = addAudio();
         var cameraGroup:CameraGroup = new CameraGroup();
         cameraGroup.setupScene(this);
         var cameraLayerCreator:CameraLayerCreator = new CameraLayerCreator();
         this.uiLayer = new Sprite();
         this.uiLayer.name = "uiLayer";
         super.addEntity(cameraLayerCreator.create(this.uiLayer,1,"uiLayer"));
         super.groupContainer.addChild(this.uiLayer);
         _hitContainer = Display(super.getEntityById("interactive").get(Display)).displayObject;
         addCollisions(audioGroup);
         addDoors(audioGroup);
         addItems();
         super.addSystem(new SceneInteractionSystem(),103);
         super.addSystem(new InteractionSystem(),2);
         super.addSystem(new HitAudioSystem(),70);
         super.addSystem(new PositionalAudioSystem(),70);
         super.addSystem(new TimelineClipSystem());
         super.addSystem(new TimelineControlSystem(),4);
         super.addSystem(new FollowTargetSystem(),10);
         super.addSystem(new WaveMotionSystem(),10);
         super.addSystem(new TweenSystem(),10);
         super.addSystem(new EdgeSystem());
         addSubGroup();
         addPhotos();
      }
      
      protected function addAudio() : AudioGroup
      {
         var audioGroup:AudioGroup = null;
         var data:XML = SceneUtil.mergeSharedData(this,"sounds.xml","combine");
         if(data != null)
         {
            audioGroup = new AudioGroup();
            audioGroup.setupGroup(this,data);
         }
         return audioGroup;
      }
      
      protected function addCollisions(audioGroup:AudioGroup) : void
      {
         var collisionGroup:CollisionGroup = new CollisionGroup();
         var data:XML = SceneUtil.mergeSharedData(this,"hits.xml","ignore");
         collisionGroup.setupScene(this,data,_hitContainer,audioGroup,this.showHits);
      }
      
      protected function addDoors(audioGroup:AudioGroup) : void
      {
         var doorGroup:DoorGroup = null;
         if(super.getData("doors.xml") != null)
         {
            doorGroup = new shellApi.islandManager.doorGroupClass();
            doorGroup.setupScene(this,super.getData("doors.xml"),_hitContainer,audioGroup);
         }
      }
      
      protected function addItems() : void
      {
         var itemGroup:ItemGroup = new ItemGroup();
         var itemData:XML = super.getData("items.xml",true);
         if(itemData != null)
         {
            itemGroup.setupScene(this,itemData,_hitContainer,null);
         }
         else
         {
            itemGroup.setupScene(this);
            itemGroup.addItemHitSystem();
         }
      }
      
      protected function addSubGroup() : void
      {
         var subGroup:SubGroup = new SubGroup();
         subGroup.setupGroup(this,_hitContainer,"player","dummyPlayer",onSubGroupLoaded,this.playerSubLook);
      }
      
      protected function onSubGroupLoaded() : void
      {
         _playerDummy = getEntityById("dummyPlayer");
         MotionUtils.followInputEntity(super.shellApi.player,super.shellApi.inputEntity,true);
         addCharacterDialog(this.uiLayer);
         super.shellApi.defaultCursor = "target";
         createCharacterDialogWindow();
      }
      
      protected function addPhotos() : void
      {
         var photoGroup:PhotoGroup = null;
         var data:XML = super.getData("photos.xml",true);
         if(data != null)
         {
            photoGroup = new PhotoGroup();
            photoGroup.setupScene(this,data,_hitContainer);
            photoGroup.photoLook = this.playerSubLook;
         }
      }
      
      protected function addCharacterDialog(container:Sprite) : void
      {
         var characterDialogGroup:CharacterDialogGroup = new CharacterDialogGroup();
         var data:XML = SceneUtil.mergeSharedData(this,"dialog.xml","combine");
         characterDialogGroup.setupGroup(this,data,container);
      }
      
      protected function createCharacterDialogWindow(asset:String = "dialog_window.swf", groupPrefix:String = "scenes/deepDive1/shared/") : void
      {
         _dialogWindow = new AtlantisMessageWindow(super.overlayContainer);
         _dialogWindow.config(null,null,false,false,false,false);
         _dialogWindow.configData(groupPrefix,asset,true,false);
         _dialogWindow.ready.addOnce(characterDialogWindowReady);
         _dialogWindow.messageComplete.add(messageCompleteHandler);
         super.addChildGroup(_dialogWindow);
      }
      
      protected function characterDialogWindowReady(dialogWindow:CharacterDialogWindow = null) : void
      {
         dialogWindow.screen.x = super.shellApi.viewportWidth / 2 - dialogWindow.screen.width / 2;
         dialogWindow.screen.y = 0;
         dialogWindow.adjustChar("cam",dialogWindow.screen.content.charContainer);
         super.convertToBitmap(dialogWindow.screen.content.background);
         var transitionIn:TransitionData = new TransitionData();
         transitionIn.duration = 0.3;
         transitionIn.startPos = new Point(dialogWindow.screen.x,super.shellApi.viewportHeight + dialogWindow.screen.height);
         transitionIn.endPos = new Point(dialogWindow.screen.x,super.shellApi.viewportHeight);
         transitionIn.ease = Back.easeOut;
         var transitionOut:TransitionData = transitionIn.duplicateSwitch(Sine.easeIn);
         transitionOut.duration = 0.3;
         dialogWindow.transitionIn = transitionIn;
         dialogWindow.transitionOut = transitionOut;
         if(_useHud)
         {
            addUI();
         }
         else
         {
            updateCameraTarget();
         }
      }
      
      protected function addUI() : void
      {
         var dummyPlayer:Entity = getEntityById("dummyPlayer");
         CharUtils.assignDialog(dummyPlayer,this,"dummyPlayer",false,0,0.75,true);
         var sceneUIGroup:SceneUIGroup = new SceneUIGroup(super.overlayContainer,this.uiLayer);
         sceneUIGroup.ready.addOnce(uiLoaded);
         super.addChildGroup(sceneUIGroup);
      }
      
      private function uiLoaded(group:Group) : void
      {
         updateCameraTarget();
      }
      
      private function updateCameraTarget() : void
      {
         var cameraGroup:CameraGroup = super.getGroupById("cameraGroup") as CameraGroup;
         cameraGroup.setTarget(super.shellApi.player.get(Spatial),true);
         cameraGroup.ready.addOnce(cameraReady);
      }
      
      private function cameraReady(... args) : void
      {
         var sleep:SleepSystem = new SleepSystem();
         sleep.awakeArea = super.shellApi.camera.viewport;
         sleep.visibleArea = super.shellApi.backgroundContainer;
         super.addSystem(sleep,2);
         loaded();
      }
      
      public function lockControls(lock:Boolean) : void
      {
         CharUtils.lockControls(super.shellApi.player,lock,lock);
         SceneUtil.lockInput(this,lock);
         if(lock)
         {
            MotionUtils.zeroMotion(super.shellApi.player);
         }
      }
      
      public function playMessage(dialogId:String, callback:Function = null) : void
      {
         _dialogWindow.playMessage(dialogId,true,true);
         if(Boolean(callback))
         {
            _dialogWindow.messageComplete.addOnce(callback);
         }
      }
      
      public function playStaticMessage(dialogId:String, callback:Function = null) : void
      {
         _dialogWindow.playStaticMessage(dialogId);
         if(Boolean(callback))
         {
            _dialogWindow.messageComplete.addOnce(callback);
         }
      }
      
      public function playAlienMessage(alienId:String, englishId:String, level:int = 0, callback:Function = null) : void
      {
         _dialogWindow.playAlienMessage(alienId,englishId,level);
         if(Boolean(callback))
         {
            _dialogWindow.messageComplete.addOnce(callback);
         }
      }
      
      public function playerSay(dialogId:String, callback:Function = null) : void
      {
         var dialog:Dialog = _playerDummy.get(Dialog);
         dialog.sayById(dialogId);
         if(callback != null)
         {
            dialog.complete.addOnce(callback);
         }
      }
      
      public function addSceneItem(item:String, x:Number, y:Number) : void
      {
         var itemGroup:ItemGroup = super.getGroupById("itemGroup") as ItemGroup;
         if(!itemGroup)
         {
            itemGroup = new ItemGroup();
            itemGroup.setupScene(this,null,_hitContainer);
         }
         var itemData:SceneItemData = new SceneItemData();
         itemData.id = item;
         itemData.asset = item + ".swf";
         itemData.x = x;
         itemData.y = y;
         itemGroup.addSceneItemByData(itemData,true);
      }
      
      protected function messageCompleteHandler() : void
      {
      }
      
      public function addLight(entity:Entity, radius:Number = 200, darkAlpha:Number = 0.9, gradient:Boolean = true, useRange:Boolean = false, color:uint = 153, shipColor:uint = 0, lightAlpha:Number = 0, horizontalRange:Boolean = false, minRange:Number = NaN, maxRange:Number = NaN) : Entity
      {
         var lightOverlay:Sprite = null;
         var display:Display = null;
         var lightOverlayEntity:Entity = super.getEntityById("lightOverlay");
         if(lightOverlayEntity == null)
         {
            super.addSystem(new LightSystem());
            lightOverlay = new Sprite();
            super.overlayContainer.addChildAt(lightOverlay,0);
            lightOverlay.mouseEnabled = false;
            lightOverlay.mouseChildren = false;
            lightOverlay.graphics.clear();
            lightOverlay.graphics.beginFill(color,darkAlpha);
            lightOverlay.graphics.drawRect(0,0,super.shellApi.viewportWidth,super.shellApi.viewportHeight);
            display = new Display(lightOverlay);
            display.isStatic = true;
            lightOverlayEntity = new Entity();
            lightOverlayEntity.add(new Spatial());
            lightOverlayEntity.add(display);
            lightOverlayEntity.add(new Id("lightOverlay"));
            lightOverlayEntity.add(new LightOverlay(darkAlpha,color));
            super.addEntity(lightOverlayEntity);
            if(useRange)
            {
               super.addSystem(new LightRangeSystem());
               if(isNaN(minRange))
               {
                  minRange = 0;
               }
               if(isNaN(maxRange))
               {
                  if(horizontalRange)
                  {
                     maxRange = super.sceneData.cameraLimits.right;
                  }
                  else
                  {
                     maxRange = super.sceneData.cameraLimits.bottom;
                  }
               }
               entity.add(new LightRange(minRange,maxRange,radius,darkAlpha,lightAlpha,horizontalRange));
            }
         }
         if(useRange)
         {
            darkAlpha *= 2;
            radius *= 2;
            lightAlpha *= 2;
         }
         entity.add(new Light(radius,darkAlpha,lightAlpha,gradient,shipColor,color));
         return lightOverlayEntity;
      }
      
      protected function addSpawnFish(newContainer:DisplayObjectContainer = null) : void
      {
         _fishPool = new EntityPool();
         if(newContainer)
         {
            _fishCreator = new SpawnFishCreator(this,newContainer,_fishPool);
         }
         else
         {
            _fishCreator = new SpawnFishCreator(this,container,_fishPool);
         }
         _fishCreator.target = super.shellApi.player.get(Spatial);
         this.addSystem(new SpawnSystem(_fishCreator),114);
         this.addSystem(new FishMovementSystem(_fishCreator),15);
      }
      
      protected function loadSchoolFish(count:Number, maxSpeed:Number, location:Point, assetPath:String = "scenes/deepDive1/shared/fish/schoolFish.swf", swarmer:Swarmer = null, handler:Function = null) : void
      {
         _totalSchoolFish = count;
         this.shellApi.loadFile(this.shellApi.assetPrefix + assetPath,Command.create(schoolFishLoaded,maxSpeed,location,swarmer,handler));
      }
      
      private function schoolFishLoaded(clip:MovieClip, maxSpeed:Number, location:Point, swarmer:Swarmer, handler:Function) : void
      {
         var i:int = 0;
         var entity:Entity = null;
         var sprite:Sprite = null;
         var motion:Motion = null;
         var entities:Vector.<Entity> = new Vector.<Entity>();
         var bmd:BitmapData = BitmapUtils.createBitmapData(clip);
         for(i = 0; i < _totalSchoolFish; )
         {
            entity = new Entity();
            this.addEntity(entity);
            sprite = BitmapUtils.createBitmapSprite(clip,1,null,true,0,bmd);
            entity.add(new Display(sprite,_hitContainer));
            entity.add(new Spatial(location.x,location.y));
            entity.add(new Tween());
            motion = new Motion();
            motion.maxVelocity = new Point(maxSpeed,maxSpeed);
            motion.velocity = new Point(-10,10);
            motion.acceleration = new Point();
            entity.add(motion);
            if(swarmer != null)
            {
               entity.add(swarmer);
            }
            entities.push(entity);
            i++;
         }
         if(handler != null)
         {
            handler(entities);
         }
      }
      
      public function makeFilmable(entity:Entity, handler:Function = null, filmDistance:int = 300, filmDuration:Number = 4, isFilmable:Boolean = false, hasIntro:Boolean = false, isCaptured:Boolean = false) : Entity
      {
         var sceneInteraction:SceneInteraction = null;
         entity.add(new Sleep(false,true));
         var filmable:Filmable = new Filmable(filmDuration,isFilmable);
         filmable.stateSignal.add(handler);
         filmable.hasIntro = hasIntro;
         filmable.captured = isCaptured;
         entity.add(filmable);
         var interaction:Interaction = InteractionCreator.addToEntity(entity,["up"]);
         interaction.up.add(filmable.onPress);
         if(filmDistance > 0)
         {
            sceneInteraction = new SceneInteraction();
            sceneInteraction.offsetX = filmDistance;
            sceneInteraction.ignorePlatformTarget = false;
            sceneInteraction.offsetDirection = true;
            sceneInteraction.approach = false;
            entity.add(sceneInteraction);
         }
         ToolTipCreator.addToEntity(entity);
         return entity;
      }
      
      public function removeFilmable(entity:Entity) : void
      {
         entity.remove(Filmable);
         entity.remove(Interaction);
         entity.remove(SceneInteraction);
         ToolTipCreator.removeFromEntity(entity);
      }
      
      public function logFish(fishId:String, onCompleteHandler:Function = null) : void
      {
         if(super.shellApi.island == "deepDive2")
         {
            if(!super.shellApi.checkHasItem("glyph_files"))
            {
               shellApi.getItem("glyph_files");
            }
            shellApi.completeEvent(fishId);
         }
         var itemGroup:ItemGroup = super.getGroupById("itemGroup") as ItemGroup;
         if(itemGroup == null)
         {
            itemGroup = new ItemGroup();
            itemGroup.setupScene(this);
         }
         itemGroup.showItem(fishId,super.shellApi.island,null,onCompleteHandler);
      }
      
      public function setupPuzzlePiece(displayObject:DisplayObjectContainer, event:String) : Entity
      {
         var itemGroup:ItemGroup = null;
         var entity:Entity = null;
         var itemHitSystem:ItemHitSystem = null;
         if(!super.shellApi.checkEvent(event))
         {
            itemGroup = super.getGroupById("itemGroup") as ItemGroup;
            entity = itemGroup.addSceneItemFromDisplay(displayObject,event);
            itemHitSystem = super.getSystem(ItemHitSystem) as ItemHitSystem;
            itemHitSystem.gotItem.removeAll();
            itemHitSystem.gotItem.add(gotPuzzlePiece);
            return entity;
         }
         displayObject.parent.removeChild(displayObject);
         return null;
      }
      
      private function gotPuzzlePiece(itemId:Entity) : void
      {
         if(!super.shellApi.checkHasItem("puzzle_key"))
         {
            super.shellApi.getItem("puzzle_key");
         }
         super.shellApi.triggerEvent(itemId.get(Id).id,true);
         super.shellApi.completeEvent(itemId.get(Id).id);
         var itemGroup:ItemGroup = super.getGroupById("itemGroup") as ItemGroup;
         itemGroup.showItem("puzzle_key",super.shellApi.island);
      }
      
      protected function createPlayerSubLook() : LookData
      {
         var playerLook:PlayerLook = shellApi.profileManager.active.look;
         var lookData:LookData = playerLook != null ? new LookConverter().lookDataFromPlayerLook(shellApi.profileManager.active.look) : new LookData();
         lookData.setValue("facial","lc_mic2");
         lookData.setValue("marks","dd_wetsuit2");
         lookData.setValue("pants","dd_diver");
         lookData.setValue("overshirt","dd_diver");
         lookData.setValue("overpants","empty");
         lookData.setValue("hair","empty");
         lookData.setValue("shirt","empty");
         lookData.setValue("hair","empty");
         lookData.setValue("item","empty");
         return lookData;
      }
      
      public function get playerDummy() : Entity
      {
         return _playerDummy;
      }
      
      private function get playerSubLook() : LookData
      {
         if(_playerSubLook == null)
         {
            _playerSubLook = createPlayerSubLook();
         }
         return _playerSubLook;
      }
      
      public function get fishCreator() : SpawnFishCreator
      {
         return _fishCreator;
      }
      
      public function get hitContainer() : DisplayObjectContainer
      {
         return _hitContainer;
      }
   }
}

