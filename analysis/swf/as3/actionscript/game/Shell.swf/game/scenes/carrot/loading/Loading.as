package game.scenes.carrot.loading
{
   import ash.core.Entity;
   import engine.components.AudioRange;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.components.entity.Dialog;
   import game.components.entity.Sleep;
   import game.components.motion.FollowTarget;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.Timeline;
   import game.data.TimedEvent;
   import game.data.scene.characterDialog.DialogData;
   import game.scene.template.AudioGroup;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.carrot.CarrotEvents;
   import game.scenes.carrot.loading.components.Box;
   import game.scenes.carrot.loading.systems.BoxSystem;
   import game.scenes.carrot.shared.rabbotEars.RabbotEars;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   
   public class Loading extends PlatformerGameScene
   {
      
      private var _events:CarrotEvents;
      
      private var _systemPassword:Entity;
      
      private var _printer:Entity;
      
      private var _drone1_id:String = "drone1";
      
      private var _drone1:Entity;
      
      public function Loading()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/carrot/loading/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         var displayObject:MovieClip = null;
         _events = super.events as CarrotEvents;
         super.loaded();
         super.addSystem(new BoxSystem(),2);
         _drone1 = super.getEntityById(_drone1_id);
         _systemPassword = super.getEntityById("systemPassword");
         super.shellApi.eventTriggered.add(onEventTriggered);
         if(super.shellApi.checkEvent("destroyed_rabbot"))
         {
            super.removeEntity(super.getEntityById("drone1"));
            super.removeEntity(super.getEntityById("interaction1"));
         }
         else if(!super.shellApi.checkEvent("gotItem_" + "systemPassword"))
         {
            displayObject = EntityUtils.getDisplayObject(_systemPassword) as MovieClip;
            TimelineUtils.convertClip(displayObject.itemsystemPassword,null,_systemPassword);
            if(!super.shellApi.checkEvent("drone_freed_" + 1))
            {
               SceneInteraction(super.getEntityById("interaction1").get(SceneInteraction)).reached.add(sceneInteractionTriggered);
               Sleep(_systemPassword.get(Sleep)).ignoreOffscreenSleep = true;
               Sleep(_systemPassword.get(Sleep)).sleeping = true;
            }
            else
            {
               Timeline(_systemPassword.get(Timeline)).gotoAndStop("complete");
            }
         }
         else
         {
            super.removeEntity(super.getEntityById("interaction1"));
         }
         setupCrates();
      }
      
      private function sceneInteractionTriggered(character:Entity, interactionEntity:Entity) : void
      {
         if(Id(interactionEntity.get(Id)).id == "interaction1")
         {
            super.shellApi.triggerEvent("drone_denial",false,false);
         }
      }
      
      private function onEventTriggered(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var spatial:Spatial = null;
         var dialog:Dialog = null;
         switch(event)
         {
            case "drone_free":
               SceneUtil.lockInput(this,true);
               spatial = _drone1.get(Spatial);
               SceneInteraction(super.getEntityById("interaction1").get(SceneInteraction)).reached.remove(sceneInteractionTriggered);
               CharUtils.dialogComplete(_drone1,onDialogueComplete);
               break;
            case "gotItem_systemPassword":
               dialog = _drone1.get(Dialog);
               dialog.sayCurrent();
               super.removeEntity(super.getEntityById("interaction1"));
               break;
            case "drone_tricked_1":
               spatial = _drone1.get(Spatial);
               spatial.scaleX = spatial.scaleX * -1;
               SceneUtil.addTimedEvent(this,new TimedEvent(0.1,1,Command.create(loadPopup,1)));
               break;
            case "gotItem_systemPassword":
               onPrinterComplete();
         }
      }
      
      private function loadPopup(droneNum:int) : void
      {
         super.addChildGroup(new RabbotEars(super.overlayContainer,new Array("drone_freed_",droneNum)));
      }
      
      private function onDialogueComplete(dialog:DialogData) : void
      {
         CharUtils.moveToTarget(_drone1,680,1643,false,onReachedTarget).setDirectionOnReached("left");
      }
      
      private function onReachedTarget(char:Entity) : void
      {
         var sleep:Sleep = _systemPassword.get(Sleep);
         sleep.ignoreOffscreenSleep = false;
         sleep.sleeping = false;
         var timeline:Timeline = _systemPassword.get(Timeline);
         timeline.labelReached.add(onLabelReached);
         timeline.gotoAndPlay("start");
         super.shellApi.triggerEvent("printing_paper");
      }
      
      private function onLabelReached(label:String) : void
      {
         if(label == "complete")
         {
            onPrinterComplete();
         }
      }
      
      private function onPrinterComplete() : void
      {
         SceneUtil.lockInput(this,false);
      }
      
      private function setupCrates() : void
      {
         var crateHit:Entity = null;
         var crateDisplay:Entity = null;
         var box:Box = null;
         var motion:Motion = null;
         var i:int = 0;
         var followTarget:FollowTarget = null;
         var sleep:Sleep = null;
         var total:int = 3;
         var audioGroup:AudioGroup = super.getGroupById("audioGroup") as AudioGroup;
         for(i = 1; i <= total; )
         {
            crateHit = super.getEntityById("crateHit" + i);
            crateDisplay = super.getEntityById("crate" + i);
            EntityUtils.getDisplayObject(crateDisplay).mask = _hitContainer["crateMask" + i];
            followTarget = new FollowTarget(crateHit.get(Spatial));
            followTarget.properties = new <String>["x","y","rotation"];
            crateDisplay.add(followTarget);
            box = new Box();
            box.chute = i;
            box.level = box.chute * 2;
            box.currentLevel = box.level;
            box.start = crateHit.get(Spatial).y;
            box.initVelocity = 300;
            box.waitTime = 0.8;
            box.target = box.start + 250;
            box.display = crateDisplay.get(Display);
            crateHit.add(box);
            motion = new Motion();
            crateHit.add(motion);
            sleep = crateHit.get(Sleep);
            sleep.ignoreOffscreenSleep = true;
            sleep.sleeping = false;
            audioGroup.addAudioToEntity(crateHit);
            crateHit.add(new AudioRange(600,0.01,1));
            i++;
         }
      }
   }
}

