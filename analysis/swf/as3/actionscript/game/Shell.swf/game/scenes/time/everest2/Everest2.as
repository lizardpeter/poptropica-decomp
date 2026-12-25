package game.scenes.time.everest2
{
   import ash.core.Entity;
   import engine.components.MotionBounds;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.components.entity.Sleep;
   import game.components.entity.character.CharacterMotionControl;
   import game.components.scene.SceneInteraction;
   import game.creators.entity.EmitterCreator;
   import game.particles.emitter.Snow;
   import game.scene.template.CharacterGroup;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.time.TimeEvents;
   import game.scenes.time.shared.TimeDeviceButton;
   import game.util.CharUtils;
   import game.util.PerformanceUtils;
   import game.util.SkinUtils;
   import org.flintparticles.common.counters.Random;
   
   public class Everest2 extends PlatformerGameScene
   {
      
      private var timeButton:Entity;
      
      private var _returnedBool:Boolean = false;
      
      private var _events:TimeEvents;
      
      public function Everest2()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/time/everest2/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         var char1:Entity = null;
         var char2:Entity = null;
         super.loaded();
         _events = super.events as TimeEvents;
         placeTimeDeviceButton();
         super.shellApi.eventTriggered.add(handleEventTriggered);
         if(super.shellApi.checkItemUsedUp("goggles"))
         {
            char1 = getEntityById("char1");
            char2 = getEntityById("char2");
            removeEntity(char1);
            removeEntity(char2);
            _returnedBool = true;
         }
         if(PerformanceUtils.qualityLevel > 60)
         {
            createSnowEmitter();
         }
         var fallDoor:Entity = super.getEntityById("door3");
         Sleep(fallDoor.get(Sleep)).ignoreOffscreenSleep = true;
         Sleep(fallDoor.get(Sleep)).sleeping = false;
      }
      
      private function handleEventTriggered(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         if(event == "gotItem_" + "goggles")
         {
            if(!super.shellApi.checkHasItem("goggles") && !_returnedBool)
            {
               shellApi.triggerEvent("item_returned_sound");
               if(timeButton)
               {
                  timeButton.get(TimeDeviceButton).flashButton();
               }
               _returnedBool = true;
               moveNPCs();
            }
         }
      }
      
      private function moveNPCs() : void
      {
         var navClip:MovieClip = null;
         var i:uint = 0;
         var char1:Entity = getEntityById("char1");
         var char2:Entity = getEntityById("char2");
         SkinUtils.setSkinPart(char1,"facial","hillary");
         var charGroup:CharacterGroup = super.getGroupById("characterGroup") as CharacterGroup;
         charGroup.addFSM(char1);
         charGroup.addFSM(char2);
         CharacterMotionControl(char1.get(CharacterMotionControl)).maxVelocityX = 250;
         MotionBounds(char1.get(MotionBounds)).box.top = -300;
         CharacterMotionControl(char2.get(CharacterMotionControl)).maxVelocityX = 250;
         MotionBounds(char2.get(MotionBounds)).box.top = -300;
         SceneInteraction(char1.get(SceneInteraction)).reached.removeAll();
         SceneInteraction(char2.get(SceneInteraction)).reached.removeAll();
         var totalNavPoints:uint = 6;
         var path:Vector.<Point> = new Vector.<Point>();
         for(i = 1; i <= totalNavPoints; )
         {
            navClip = this._hitContainer["nav" + i];
            path.push(new Point(navClip.x,navClip.y));
            i++;
         }
         CharUtils.followPath(char1,path,finishedPath);
         CharUtils.followPath(char2,path,finishedPath);
      }
      
      private function finishedPath(entity:Entity) : void
      {
         removeEntity(entity);
      }
      
      private function createSnowEmitter() : void
      {
         var snow:Snow = new Snow();
         snow.init(new Random(20,25),new Rectangle(0,0,this.shellApi.viewportWidth,this.shellApi.viewportHeight));
         EmitterCreator.createSceneWide(this,snow);
      }
      
      private function placeTimeDeviceButton() : void
      {
         if(shellApi.checkHasItem("timeDevice"))
         {
            timeButton = new Entity();
            timeButton.add(new TimeDeviceButton());
            TimeDeviceButton(timeButton.get(TimeDeviceButton)).placeButton(timeButton,this);
         }
      }
   }
}

