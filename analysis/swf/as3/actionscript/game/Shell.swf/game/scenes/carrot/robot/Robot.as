package game.scenes.carrot.robot
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   import engine.components.SpatialOffset;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.components.entity.Dialog;
   import game.components.entity.Sleep;
   import game.components.motion.Edge;
   import game.components.scene.SceneInteraction;
   import game.data.TimedEvent;
   import game.data.WaveMotionData;
   import game.data.scene.characterDialog.DialogData;
   import game.scene.template.AudioGroup;
   import game.scene.template.PhotoGroup;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.carrot.CarrotEvents;
   import game.scenes.carrot.computer.Computer;
   import game.scenes.carrot.shared.rabbotEars.RabbotEars;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.MotionUtils;
   import game.util.SceneUtil;
   
   public class Robot extends PlatformerGameScene
   {
      
      private var _events:CarrotEvents;
      
      private var _hoverPad:Entity;
      
      private var _drHare:Entity;
      
      public function Robot()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/carrot/robot/";
         super.init(container);
      }
      
      override public function loaded() : void
      {
         var climb:Entity = null;
         var photoGroup:PhotoGroup = null;
         var sceneInt:SceneInteraction = null;
         var spatial:Spatial = null;
         super.loaded();
         _events = super.events as CarrotEvents;
         _drHare = super.getEntityById("drHare");
         var sleep:Sleep = _drHare.get(Sleep);
         if(!shellApi.checkEvent("destroyed_rabbot"))
         {
            removeEntity(getEntityById("ropeExit"));
            climb = getEntityById("climb1");
            removeEntity(getEntityById("climb1"));
         }
         if(super.shellApi.checkEvent("destroyed_rabbot"))
         {
            sleep.sleeping = true;
            sleep.ignoreOffscreenSleep = true;
            super.removeEntity(super.getEntityById("interaction1"));
            super.removeEntity(super.getEntityById("rabbot"));
            if(super.shellApi.checkEvent("all_drones_free"))
            {
               super.removeEntity(super.getEntityById("drone4"));
            }
            else if(!super.shellApi.checkEvent("carrot_drone_congrats"))
            {
               shellApi.triggerEvent("carrot_drone_congrats",true);
               SceneUtil.getDialogComplete(this).addOnce(removeDrone);
            }
            photoGroup = super.getGroupById("photoGroup") as PhotoGroup;
            if(photoGroup)
            {
               photoGroup.takePhotoByEvent("destroyed_rabbot");
            }
         }
         else
         {
            super.shellApi.eventTriggered.add(onEventTriggered);
            sceneInt = super.getEntityById("interaction1").get(SceneInteraction);
            sceneInt.offsetY = 200;
            sceneInt.reached.add(sceneInteractionTriggered);
            if(!super.shellApi.checkEvent("carrot_drhare_talk_to"))
            {
               initHoverPad();
               spatial = super.player.get(Spatial) as Spatial;
               SceneUtil.lockInput(this,true,false);
               CharUtils.moveToTarget(super.player,spatial.x + 100,spatial.y,false,queueHare);
            }
            else
            {
               sleep.sleeping = true;
               sleep.ignoreOffscreenSleep = true;
            }
         }
      }
      
      private function removeDrone(dialog:DialogData) : void
      {
         var drone:Entity = super.getEntityById("drone4");
         var sleep:Sleep = drone.get(Sleep);
         sleep.ignoreOffscreenSleep = true;
         var path:Vector.<Point> = new Vector.<Point>();
         path.push(new Point(1400,800));
         path.push(new Point(1418,5));
         CharUtils.followPath(drone,path,onReachedTarget);
      }
      
      private function onReachedTarget(drone:Entity) : void
      {
         super.removeEntity(drone);
         super.shellApi.triggerEvent("all_drones_free",true,true);
         SceneUtil.lockInput(this,false,false);
      }
      
      private function armMoveHandler(armID:String) : void
      {
         switch(armID)
         {
            case "handHit1":
               super.shellApi.triggerEvent("move_left_hand");
               break;
            case "handHit2":
               super.shellApi.triggerEvent("move_right_hand");
         }
      }
      
      private function onEventTriggered(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         if(event == "drone_tricked_" + 4)
         {
            Spatial(Entity(super.getEntityById("drone4")).get(Spatial)).scaleX = Spatial(Entity(super.getEntityById("drone4")).get(Spatial)).scaleX * -1;
            SceneUtil.addTimedEvent(this,new TimedEvent(0.1,1,Command.create(loadPopup,4)));
         }
      }
      
      private function loadPopup(droneNum:int) : void
      {
         super.addChildGroup(new RabbotEars(super.overlayContainer,new Array("drone_freed_",droneNum)));
      }
      
      private function setupRabbotHands(number:int) : void
      {
         var handHit:Entity = super.getEntityById("handHit" + (number + 1));
         var spatial:Spatial = handHit.get(Spatial);
         var motion:Motion = new Motion();
         handHit.remove(Sleep);
         var hand:Entity = EntityUtils.createMovingEntity(this,super._hitContainer["hand" + (number + 1)]);
         hand.add(motion);
         var rotationalPlatform:RotatingPlatform = new RotatingPlatform(spatial.x,spatial.y);
         rotationalPlatform.spatial = hand.get(Spatial);
         rotationalPlatform.motion = motion;
         handHit.add(rotationalPlatform);
         var audioGroup:AudioGroup = super.getGroupById("audioGroup") as AudioGroup;
         audioGroup.addAudioToEntity(handHit);
      }
      
      private function initHoverPad() : void
      {
         _hoverPad = EntityUtils.createSpatialEntity(this,super.getAsset("hoverPad.swf"),super._hitContainer);
         Display(_hoverPad.get(Display)).moveToBack();
         EntityUtils.positionByEntity(_hoverPad,_drHare);
         _hoverPad.add(new SpatialOffset(0,Edge(super.player.get(Edge)).rectangle.bottom));
         MotionUtils.addWaveMotion(_hoverPad,new WaveMotionData("y",6,0.05),this);
         EntityUtils.followTarget(_drHare,_hoverPad);
         _drHare.add(_hoverPad.get(SpatialAddition));
      }
      
      private function queueHare(entity:Entity = null) : void
      {
         super.shellApi.triggerEvent("carrot_drhare_talk_to",true);
         Dialog(_drHare.get(Dialog)).sayById("drhare_talks");
         SceneUtil.getDialogComplete(this).addOnce(readyHare);
      }
      
      private function readyHare(dialog:DialogData) : void
      {
         Dialog(_drHare.get(Dialog)).sayById("drhare_move_it");
         SceneUtil.getDialogComplete(this).addOnce(onHareDialogComplete);
      }
      
      private function onHareDialogComplete(dialog:DialogData) : void
      {
         SceneUtil.lockInput(this,false,false);
         var motion:Motion = new Motion();
         motion.acceleration.y = -600;
         _hoverPad.add(motion);
         super.shellApi.triggerEvent("raise_platform");
         SceneUtil.addTimedEvent(this,new TimedEvent(2,1,onHareGone));
      }
      
      private function onHareGone() : void
      {
         super.removeEntity(_hoverPad);
         super.removeEntity(_drHare);
      }
      
      private function sceneInteractionTriggered(character:Entity, interactionEntity:Entity) : void
      {
         var display:Display = null;
         var bounds:Rectangle = null;
         var sp:Spatial = null;
         if(Id(interactionEntity.get(Id)).id == "interaction1")
         {
            if(super.shellApi.checkEvent("drone_freed_" + 4))
            {
               display = interactionEntity.get(Display);
               bounds = display.displayObject.getBounds(display.displayObject.parent);
               bounds.inflate(200,100);
               sp = character.get(Spatial) as Spatial;
               if(bounds.contains(sp.x,sp.y))
               {
                  super.shellApi.loadScene(Computer);
               }
            }
            else
            {
               super.shellApi.triggerEvent("drone_denial",false,false);
            }
         }
      }
   }
}

