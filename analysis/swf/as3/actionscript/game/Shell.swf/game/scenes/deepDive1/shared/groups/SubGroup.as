package game.scenes.deepDive1.shared.groups
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.group.DisplayGroup;
   import engine.group.Group;
   import engine.group.Scene;
   import engine.systems.MotionSystem;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import game.components.entity.Dialog;
   import game.components.entity.character.Player;
   import game.components.entity.character.Talk;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.data.character.CharacterData;
   import game.data.character.LookConverter;
   import game.data.character.LookData;
   import game.data.character.PlayerLook;
   import game.scene.template.CharacterGroup;
   import game.scenes.deepDive1.shared.creators.SubCreator;
   import game.scenes.deepDive1.shared.systems.SubCameraSystem;
   import game.scenes.deepDive1.shared.systems.SubMotionSystem;
   import game.systems.hit.MovieClipHitSystem;
   import game.systems.hit.ResetColliderFlagSystem;
   import game.systems.input.MotionControlInputMapSystem;
   import game.systems.motion.DestinationSystem;
   import game.systems.motion.MotionControlBaseSystem;
   import game.systems.motion.MotionTargetSystem;
   import game.systems.motion.MoveToTargetSystem;
   import game.systems.motion.NavigationSystem;
   import game.systems.motion.PositionSmoothingSystem;
   import game.systems.motion.RotateToTargetSystem;
   import game.systems.motion.TargetEntitySystem;
   import game.systems.ui.ProgressBarSystem;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.PerformanceUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   
   public class SubGroup extends Group
   {
      
      public static const GROUP_ID:String = "subGroup";
      
      private var _container:DisplayObjectContainer;
      
      private var _shipParticleContainer:DisplayObjectContainer;
      
      private var _subCreator:SubCreator;
      
      private var _loading:int = 0;
      
      private var _group:DisplayGroup;
      
      public function SubGroup()
      {
         super();
         this.id = "subGroup";
      }
      
      public function setupGroup(group:DisplayGroup, container:DisplayObjectContainer, subId:String = null, characterId:String = null, handler:Function = null, lookData:LookData = null) : void
      {
         _container = container;
         _group = group;
         _shipParticleContainer = new Sprite();
         container.addChild(_shipParticleContainer);
         _shipParticleContainer.mouseChildren = false;
         _shipParticleContainer.mouseEnabled = false;
         _subCreator = new SubCreator();
         group.addChildGroup(this);
         group.addSystem(new SubCameraSystem(),2);
         group.addSystem(new SubMotionSystem(),8);
         group.addSystem(new RotateToTargetSystem(),10);
         group.addSystem(new MovieClipHitSystem(),12);
         group.addSystem(new ResetColliderFlagSystem(),11);
         group.addSystem(new MoveToTargetSystem(super.shellApi.viewportWidth,super.shellApi.viewportHeight),7);
         group.addSystem(new MotionSystem(),10);
         group.addSystem(new PositionSmoothingSystem(),81);
         group.addSystem(new MotionControlInputMapSystem(),2);
         group.addSystem(new MotionTargetSystem(),10);
         group.addSystem(new MotionControlBaseSystem(),10);
         group.addSystem(new NavigationSystem(),2);
         group.addSystem(new DestinationSystem(),2);
         group.addSystem(new TargetEntitySystem(),2);
         group.addSystem(new ProgressBarSystem(),114);
         super.shellApi.loadFile(super.shellApi.assetPrefix + "scenes/deepDive1/shared/sub.swf",subLoaded,subId,characterId,handler,lookData);
      }
      
      private function subLoaded(clip:MovieClip, subId:String = null, characterId:String = null, handler:Function = null, lookData:LookData = null) : void
      {
         var playerLook:PlayerLook = null;
         var subEntity:Entity = _subCreator.create(_group,_container,clip,shellApi.profileManager.active.lastX,shellApi.profileManager.active.lastY,shellApi.profileManager.active.lastDirection,Scene(_group).sceneData.bounds,_shipParticleContainer,subId);
         super.shellApi.player = subEntity;
         subEntity.add(new Player());
         var charGroup:CharacterGroup = new CharacterGroup();
         charGroup.setupGroup(_group);
         var characterData:CharacterData = new CharacterData();
         characterData.id = characterId;
         characterData.type = "portrait";
         characterData.event = "default";
         if(lookData == null)
         {
            playerLook = shellApi.profileManager.active.look;
            lookData = playerLook != null ? new LookConverter().lookDataFromPlayerLook(shellApi.profileManager.active.look) : new LookData();
         }
         characterData.look = lookData;
         charGroup.createDummyFromData(characterData,subEntity.get(Display).displayObject["content"]["char"],_group,Command.create(onCharacterLoaded,handler));
      }
      
      private function onCharacterLoaded(charEntity:Entity, handler:Function = null) : void
      {
         ToolTipCreator.removeFromEntity(charEntity);
         charEntity.add(new Talk());
         var dialog:Dialog = new Dialog();
         charEntity.add(dialog);
         if(PerformanceUtils.qualityLevel <= 40)
         {
            SkinUtils.setEyeStates(charEntity,"casual_still","front",true);
         }
         SceneUtil.addTimedEvent(this,new TimedEvent(6,1,Command.create(bitmapParts,charEntity))).countByUpdate = true;
         super.groupReady();
         if(handler != null)
         {
            handler();
         }
      }
      
      private function bitmapParts(charEntity:Entity) : void
      {
         if(PerformanceUtils.qualityLevel <= 40)
         {
            _group.convertToBitmap(EntityUtils.getDisplayObject(charEntity));
         }
         else
         {
            CharUtils.bitmapPart(charEntity,"arm2");
            CharUtils.bitmapPart(charEntity,"arm1");
            CharUtils.bitmapPart(charEntity,"hand2");
            CharUtils.bitmapPart(charEntity,"hand1");
            CharUtils.bitmapPart(charEntity,"headSkin");
            CharUtils.bitmapPart(charEntity,"bodySkin");
            CharUtils.bitmapPart(charEntity,"hair");
            CharUtils.bitmapPart(charEntity,"item");
            CharUtils.bitmapPart(charEntity,"overpants");
            CharUtils.bitmapPart(charEntity,"overshirt");
            CharUtils.bitmapPart(charEntity,"marks");
            CharUtils.bitmapPart(charEntity,"pack");
            CharUtils.bitmapPart(charEntity,"facial");
            CharUtils.bitmapPart(charEntity,"pants");
            CharUtils.bitmapPart(charEntity,"shirt");
         }
      }
   }
}

