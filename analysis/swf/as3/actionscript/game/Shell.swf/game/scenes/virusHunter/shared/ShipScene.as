package game.scenes.virusHunter.shared
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.group.Group;
   import engine.group.Scene;
   import engine.systems.CameraZoomSystem;
   import engine.systems.PositionalAudioSystem;
   import engine.systems.TweenSystem;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.text.TextFormat;
   import game.data.TimedEvent;
   import game.data.item.SceneItemData;
   import game.data.scene.SceneParser;
   import game.scene.template.AudioGroup;
   import game.scene.template.CameraGroup;
   import game.scene.template.CollisionGroup;
   import game.scene.template.DoorGroup;
   import game.scene.template.ItemGroup;
   import game.scene.template.PhotoGroup;
   import game.scene.template.SceneUIGroup;
   import game.scenes.virusHunter.shared.components.WeaponControlInput;
   import game.scenes.virusHunter.shared.systems.PickupSystem;
   import game.scenes.virusHunter.shared.ui.ShipDialogWindow;
   import game.systems.audio.HitAudioSystem;
   import game.systems.entity.SleepSystem;
   import game.systems.hit.ItemHitSystem;
   import game.systems.input.InteractionSystem;
   import game.systems.motion.FollowTargetSystem;
   import game.systems.motion.WaveMotionSystem;
   import game.systems.scene.SceneInteractionSystem;
   import game.systems.timeline.TimelineClipSystem;
   import game.systems.timeline.TimelineControlSystem;
   import game.ui.hud.Hud;
   import game.ui.popup.CharacterDialogWindow;
   import game.util.CharUtils;
   import game.util.MotionUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   import game.util.TextUtils;
   import game.util.TimelineUtils;
   
   public class ShipScene extends Scene
   {
      
      protected var _hitContainer:DisplayObjectContainer;
      
      protected var minCameraScale:Number = 1;
      
      protected var initialScale:Number = 1;
      
      protected var showHits:Boolean = false;
      
      protected var _dialogWindow:ShipDialogWindow;
      
      protected var _bodyMap:Entity;
      
      protected var _useHud:Boolean = true;
      
      public function ShipScene()
      {
         super();
      }
      
      override public function destroy() : void
      {
         super.shellApi.eventTriggered.removeAll();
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
      
      private function setupShipGroup() : void
      {
         var audioGroup:AudioGroup = addAudio();
         addCamera();
         addCollisions(audioGroup);
         addDoors(audioGroup);
         var itemHitSystem:ItemHitSystem = new ItemHitSystem();
         super.addSystem(itemHitSystem,12);
         itemHitSystem.gotItem.add(gotItem);
         addItems();
         addPhotos();
         var shipGroup:ShipGroup = new ShipGroup(null);
         shipGroup.setupScene(this,_hitContainer,allShipsLoaded,audioGroup);
         shipGroup.loadShip(super.shellApi.profileManager.active.lastX,super.shellApi.profileManager.active.lastY,true,"player");
         super.addSystem(new SceneInteractionSystem(),103);
         super.addSystem(new InteractionSystem(),2);
         super.addSystem(new HitAudioSystem(),70);
         super.addSystem(new PositionalAudioSystem(),70);
         super.addSystem(new TimelineClipSystem());
         super.addSystem(new TimelineControlSystem(),4);
         super.addSystem(new FollowTargetSystem(),10);
         super.addSystem(new WaveMotionSystem(),10);
         super.addSystem(new PickupSystem(this,shipGroup.shipCreator),14);
         super.addSystem(new TweenSystem(),10);
      }
      
      protected function addCamera() : void
      {
         var cameraGroup:CameraGroup = new CameraGroup();
         cameraGroup.setupScene(this,this.initialScale);
         _hitContainer = Display(super.getEntityById("interactive").get(Display)).displayObject;
      }
      
      protected function addCollisions(audioGroup:AudioGroup) : void
      {
         var collisionGroup:CollisionGroup = new CollisionGroup();
         var data:XML = SceneUtil.mergeSharedData(this,"hits.xml","ignore");
         collisionGroup.setupScene(this,data,_hitContainer,audioGroup,this.showHits);
      }
      
      protected function addUI() : void
      {
         var sceneUIGroup:SceneUIGroup = new SceneUIGroup(super.overlayContainer);
         sceneUIGroup.ready.addOnce(uiLoaded);
         super.addChildGroup(sceneUIGroup);
      }
      
      public function gotItem(item:Entity) : void
      {
         var itemID:String = item.get(Id).id;
         var shipGroup:ShipGroup = super.getGroupById("shipGroup") as ShipGroup;
         var cameraZoom:CameraZoomSystem = super.getSystem(CameraZoomSystem) as CameraZoomSystem;
         cameraZoom.scaleTarget = 1.5;
         lockControls(true);
         if(itemID != "shield" && itemID != "antiGrav")
         {
            SceneUtil.addTimedEvent(this,new TimedEvent(1.5,1,showWeapons));
            if(!super.shellApi.checkEvent("got_" + itemID))
            {
               shipGroup.addWeapon(super.shellApi.player,itemID);
            }
         }
         else
         {
            SceneUtil.addTimedEvent(this,new TimedEvent(1.5,1,Command.create(delayedAddWeapon,itemID)));
         }
         super.shellApi.completeEvent("got_" + itemID);
         playMessage(itemID + "_online",false,itemID + "_online");
         SceneUtil.addTimedEvent(this,new TimedEvent(3,1,restoreZoom));
      }
      
      private function delayedAddWeapon(weapon:String) : void
      {
         var shipGroup:ShipGroup = super.getGroupById("shipGroup") as ShipGroup;
         shipGroup.addWeapon(super.shellApi.player,weapon);
      }
      
      private function showWeapons() : void
      {
         var weaponControlInput:WeaponControlInput = super.shellApi.player.get(WeaponControlInput);
         weaponControlInput.triggerWeaponSelection = true;
      }
      
      private function restoreZoom() : void
      {
         var cameraZoom:CameraZoomSystem = super.getSystem(CameraZoomSystem) as CameraZoomSystem;
         cameraZoom.scaleTarget = 1;
         lockControls(false);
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
      
      public function playMessage(id:String, useCharacter:Boolean = true, graphicsFrame:String = null, characterId:String = "drLang", callback:Function = null) : void
      {
         if(graphicsFrame == null)
         {
            graphicsFrame = id;
         }
         _dialogWindow.playShipMessage(id,useCharacter,graphicsFrame,characterId);
         if(Boolean(callback))
         {
            _dialogWindow.messageComplete.addOnce(callback);
         }
      }
      
      protected function addItems() : void
      {
         var itemGroup:ItemGroup = new ItemGroup();
         var itemData:XML = super.getData("items.xml",true);
         if(itemData != null)
         {
            itemGroup.setupScene(this,super.getData("items.xml",true),_hitContainer);
         }
      }
      
      protected function addPhotos() : void
      {
         var photoGroup:PhotoGroup = null;
         var data:XML = super.getData("photos.xml",true);
         trace(shellApi.sceneName,"ShipScene::addPhotos(): data is",data);
         if(data != null)
         {
            photoGroup = new PhotoGroup();
            photoGroup.setupScene(this,data,_hitContainer);
         }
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
         super.loadFiles(super.sceneData.assets,false,true,setupShipGroup);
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
      
      protected function allShipsLoaded() : void
      {
         super.shellApi.player = super.getEntityById("player");
         MotionUtils.followInputEntity(super.shellApi.player,super.shellApi.inputEntity,true);
         super.shellApi.defaultCursor = "target";
         createCharacterDialogWindow();
      }
      
      protected function createCharacterDialogWindow(asset:String = "dialogWindow.swf", groupPrefix:String = "scenes/virusHunter/shared/") : void
      {
         _dialogWindow = new ShipDialogWindow(super.overlayContainer);
         _dialogWindow.config(null,null,false,false,false,false);
         _dialogWindow.configData(groupPrefix,asset);
         _dialogWindow.ready.addOnce(characterDialogWindowReady);
         _dialogWindow.messageComplete.add(messageCompleteHandler);
         super.addChildGroup(_dialogWindow);
      }
      
      protected function messageCompleteHandler() : void
      {
      }
      
      protected function characterDialogWindowReady(charDialog:CharacterDialogWindow) : void
      {
         charDialog.screen.x = super.shellApi.viewportWidth / 2 - charDialog.screen.width / 2;
         charDialog.adjustChar("player",charDialog.screen.shipText,new Point(20,45),0.5);
         if(super.shellApi.profileManager.active.look)
         {
            SkinUtils.setSkinPart(charDialog.charEntity,"eyes",super.shellApi.profileManager.active.look.eyes);
            SkinUtils.setSkinPart(charDialog.charEntity,"skinColor",super.shellApi.profileManager.active.look.skinColor);
            SkinUtils.setSkinPart(charDialog.charEntity,"mouth",super.shellApi.profileManager.active.look.mouth);
            SkinUtils.setSkinPart(charDialog.charEntity,"eyeState",super.shellApi.profileManager.active.look.eyeState);
            SkinUtils.setSkinPart(charDialog.charEntity,"marks",super.shellApi.profileManager.active.look.marks);
            SkinUtils.setSkinPart(charDialog.charEntity,"facial",super.shellApi.profileManager.active.look.facial);
            SkinUtils.setSkinPart(charDialog.charEntity,"hair",super.shellApi.profileManager.active.look.hair);
            SkinUtils.setSkinPart(charDialog.charEntity,"hairColor",super.shellApi.profileManager.active.look.hairColor);
         }
         charDialog.adjustChar("drLang",charDialog.screen.shipText,new Point(20,45),0.5);
         charDialog.textField = TextUtils.refreshText(charDialog.screen.shipText.text);
         charDialog.textField.embedFonts = true;
         charDialog.textField.defaultTextFormat = new TextFormat("CreativeBlock BB",16,16777215);
         _bodyMap = TimelineUtils.convertClip(MovieClip(charDialog.screen.shipText.bodyMap),this);
         if(_useHud)
         {
            addUI();
         }
         else
         {
            updateCameraTarget();
         }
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
      
      private function uiLoaded(group:Group) : void
      {
         updateCameraTarget();
      }
   }
}

