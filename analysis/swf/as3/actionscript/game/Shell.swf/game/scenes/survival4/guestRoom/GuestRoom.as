package game.scenes.survival4.guestRoom
{
   import ash.core.Entity;
   import com.greensock.easing.Sine;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Camera;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   import engine.creators.InteractionCreator;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import game.components.animation.FSMControl;
   import game.components.entity.Detector;
   import game.components.entity.Dialog;
   import game.components.entity.character.CharacterMotionControl;
   import game.components.hit.Bounce;
   import game.components.hit.Platform;
   import game.components.motion.WaveMotion;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.Timeline;
   import game.creators.entity.BitmapTimelineCreator;
   import game.creators.ui.ButtonCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.data.WaveMotionData;
   import game.data.animation.entity.character.Dizzy;
   import game.data.animation.entity.character.Place;
   import game.data.animation.entity.character.PointPistol;
   import game.data.animation.entity.character.Sleep;
   import game.data.animation.entity.character.Tremble;
   import game.data.scene.characterDialog.DialogData;
   import game.scene.template.CharacterGroup;
   import game.scene.template.ItemGroup;
   import game.scenes.survival4.Survival4Events;
   import game.scenes.survival4.shared.Survival4Scene;
   import game.systems.entity.DetectionSystem;
   import game.systems.motion.WaveMotionSystem;
   import game.ui.elements.DialogPicturePopup;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   import game.util.TimelineUtils;
   import org.osflash.signals.Signal;
   
   public class GuestRoom extends Survival4Scene
   {
      
      private var _tapestry:Entity;
      
      private var redOn:Boolean = false;
      
      private var yellowOn:Boolean = false;
      
      private var blueOn:Boolean = false;
      
      private var _camerasOn:Boolean = true;
      
      private var _bearClaw:Entity;
      
      private var _randomGlint:TimedEvent;
      
      private var _glint:Entity;
      
      private var _roomDoor:Entity;
      
      private var _cameras:Vector.<Entity>;
      
      public function GuestRoom()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/survival4/guestRoom/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         var sceneInteraction:SceneInteraction = null;
         super.loaded();
         shellApi.eventTriggered.add(handleEventTrigger);
         _events = super.events as Survival4Events;
         setupDoor();
         setupCameras();
         setupLightGame();
         setupWindow();
         if(shellApi.checkEvent("guest_room_intro"))
         {
            showIntro();
         }
         if(!shellApi.checkItemEvent("bearClaw"))
         {
            _bearClaw = EntityUtils.createSpatialEntity(this,_hitContainer["bearClaw"]);
            InteractionCreator.addToEntity(_bearClaw,["click"]);
            ToolTipCreator.addToEntity(_bearClaw);
            _glint = TimelineUtils.convertClip(_hitContainer["clawSparkle"],this,null,null,false);
            randomGlint(_glint);
            sceneInteraction = new SceneInteraction();
            sceneInteraction.reached.addOnce(reachedBearClaw);
            _bearClaw.add(sceneInteraction);
         }
         else
         {
            _hitContainer.removeChild(_hitContainer["bearClaw"]);
            _hitContainer.removeChild(_hitContainer["clawSparkle"]);
         }
      }
      
      private function handleEventTrigger(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         if(event == "use_bear_claw")
         {
            CharUtils.moveToTarget(player,850,690,true,Command.create(playerAtDoor,null,true),new Point(30,100)).validCharStates = new <String>["stand"];
         }
         else if(event == "use_empty_pitcher" || event == "use_full_pitcher" || event == "use_armory_key" || event == "use_spear" || event == "use_tainted_meat" || event == "use_trophy_room_key")
         {
            player.get(Dialog).sayById("no_use");
         }
      }
      
      private function randomGlint(glint:Entity) : void
      {
         _randomGlint = SceneUtil.addTimedEvent(this,new TimedEvent(Math.random() * 4 + 2,1,Command.create(playGlint,glint)));
      }
      
      private function playGlint(glint:Entity) : void
      {
         glint.get(Timeline).gotoAndPlay("glint");
         randomGlint(glint);
      }
      
      private function reachedBearClaw(clicker:Entity, claw:Entity) : void
      {
         SceneUtil.lockInput(this,true);
         CharUtils.moveToTarget(player,565,680,true,pickUpClaw,new Point(20,80)).validCharStates = new <String>["stand"];
         _randomGlint.stop();
         _randomGlint = null;
      }
      
      private function pickUpClaw(player:Entity) : void
      {
         CharUtils.setDirection(player,true);
         CharUtils.setAnim(player,Place);
         CharUtils.getTimeline(player).handleLabel("trigger",pickedUpClaw);
         CharUtils.getTimeline(player).handleLabel("ending",giveBearClaw);
      }
      
      private function pickedUpClaw() : void
      {
         AudioUtils.play(this,"effects/flint_strike_03.mp3");
         SkinUtils.setSkinPart(player,"item","bearclaw",false);
         this.removeEntity(_bearClaw);
         this.removeEntity(_glint);
      }
      
      private function giveBearClaw() : void
      {
         SkinUtils.setSkinPart(player,"item","empty");
         var itemGroup:ItemGroup = super.getGroupById("itemGroup") as ItemGroup;
         itemGroup.showAndGetItem("bearClaw",null);
         SceneUtil.lockInput(this,false);
      }
      
      private function showIntro() : void
      {
         var playerSpatial:Spatial = player.get(Spatial);
         playerSpatial.x = 150;
         playerSpatial.y = 580;
         CharUtils.setAnim(player,Sleep);
         var bounce:Entity = getEntityById("bounce");
         bounce.remove(Bounce);
         bounce.add(new Platform());
         SceneUtil.lockInput(this,true);
         var butler:Entity = getEntityById("butler");
         var characterGroup:CharacterGroup = getGroupById("characterGroup") as CharacterGroup;
         characterGroup.addAudio(butler);
         SceneUtil.setCameraTarget(this,butler);
         CharUtils.setAnim(butler,PointPistol);
         CharUtils.getTimeline(butler).handleLabel("ending",Command.create(butlerLockedDoor,butler));
      }
      
      private function butlerLockedDoor(butler:Entity) : void
      {
         var motionControl:CharacterMotionControl = new CharacterMotionControl();
         motionControl.maxVelocityX = 300;
         butler.add(motionControl);
         SceneUtil.addTimedEvent(this,new TimedEvent(3,1,Command.create(butlerGone,butler)));
         CharUtils.moveToTarget(butler,2500,920,true,null,new Point(10,100));
      }
      
      private function butlerGone(butler:Entity) : void
      {
         SceneUtil.setCameraTarget(this,player,true);
         SceneUtil.addTimedEvent(this,new TimedEvent(2,1,playerAwake));
         var camera:Camera = shellApi.camera.camera;
         camera.resize(camera.viewport.width,camera.viewport.height,shellApi.viewportWidth,shellApi.viewportHeight,0,100);
         this.removeEntity(butler,true);
         shellApi.removeEvent("guest_room_intro");
      }
      
      private function playerAwake() : void
      {
         CharUtils.setAnim(player,Dizzy);
         CharUtils.getTimeline(player).gotoAndPlay("loop");
         SkinUtils.setEyeStates(player,"squint");
         var dialog:Dialog = player.get(Dialog);
         dialog.sayById("wake_up");
         dialog.complete.addOnce(moveOffBed);
      }
      
      private function moveOffBed(dialogData:DialogData) : void
      {
         CharUtils.stateDrivenOn(player);
         CharUtils.moveToTarget(player,385,690,false,awakeAndUp).validCharStates = new <String>["stand"];
      }
      
      private function awakeAndUp(entity:Entity) : void
      {
         SceneUtil.lockInput(this,false);
         var bounce:Entity = getEntityById("bounce");
         var bounceComponent:Bounce = new Bounce();
         bounceComponent.velocity = new Point(0,-1100);
         bounce.add(bounceComponent);
         bounce.remove(Platform);
      }
      
      private function playerAtDoor(entity:Entity, other:Entity, claw:Boolean) : void
      {
         CharUtils.setDirection(player,true);
         if(claw)
         {
            SkinUtils.setSkinPart(player,"item","bearclaw",false);
            AudioUtils.play(this,"effects/lock_jiggle_01.mp3");
         }
         CharUtils.setAnim(player,PointPistol);
         CharUtils.getTimeline(player).handleLabel("ending",Command.create(breakClaw,claw));
      }
      
      private function breakClaw(claw:Boolean) : void
      {
         if(claw)
         {
            SkinUtils.setSkinPart(player,"item","empty");
            AudioUtils.play(this,"effects/lock_click_01.mp3");
         }
         else
         {
            AudioUtils.play(this,"effects/door_light_open_creak_03.mp3");
         }
         EntityUtils.removeInteraction(_roomDoor);
         var doorTimeline:Timeline = _roomDoor.get(Timeline);
         doorTimeline.gotoAndPlay("open");
         doorTimeline.handleLabel("opened",Command.create(doorOpened,claw));
      }
      
      private function doorOpened(claw:Boolean) : void
      {
         var dialog:Dialog = null;
         var i:int = 0;
         var doorDisplay:* = _roomDoor.get(Display).displayObject;
         doorDisplay.mouseEnabled = false;
         doorDisplay.mouseChildren = false;
         if(claw)
         {
            dialog = player.get(Dialog);
            dialog.sayById("picked_lock");
            dialog.complete.addOnce(doorDialogDone);
            shellApi.removeItem("bearClaw");
            shellApi.completeEvent("opened_guest_door");
         }
         var camera:Camera = shellApi.camera.camera;
         camera.resize(camera.viewport.width,camera.viewport.height,2880,740,0,0);
         if(!shellApi.checkEvent("cameras_disabled"))
         {
            this.addSystem(new DetectionSystem(),12);
            this.addSystem(new WaveMotionSystem());
            for(i = 0; i < _cameras.length; )
            {
               _cameras[i].get(Timeline).gotoAndStop("on");
               _cameras[i].get(Audio).play("effects/robot_move_01_L.mp3",true,["position","fade"]);
               i++;
            }
         }
         removeEntity(getEntityById("doorWall"));
         CharUtils.stateDrivenOn(player,true);
      }
      
      private function doorDialogDone(dialogData:DialogData) : void
      {
         SceneUtil.lockInput(this,false,false);
      }
      
      private function setupWindow() : void
      {
         var window:Entity = ButtonCreator.createButtonEntity(_hitContainer["windowButton"],this,windowClicked,_hitContainer,["click"],"click");
      }
      
      private function windowClicked(entity:Entity) : void
      {
         Dialog(player.get(Dialog)).sayById("window_bars");
      }
      
      private function setupDoor() : void
      {
         var camera:Camera = null;
         var sceneInter:SceneInteraction = null;
         _roomDoor = EntityUtils.createSpatialEntity(this,_hitContainer["roomDoor"]);
         _roomDoor = TimelineUtils.convertClip(_hitContainer["roomDoor"],this,_roomDoor);
         if(shellApi.player.get(Spatial).x < 600)
         {
            if(!shellApi.checkEvent("guest_room_intro"))
            {
               camera = shellApi.camera.camera;
               camera.resize(camera.viewport.width,camera.viewport.height,shellApi.viewportWidth,shellApi.viewportHeight,0,64000 / shellApi.viewportHeight);
            }
            _roomDoor.get(Timeline).gotoAndStop("closed");
            InteractionCreator.addToEntity(_roomDoor,["click"]);
            ToolTipCreator.addToEntity(_roomDoor);
            if(!shellApi.checkEvent("opened_guest_door"))
            {
               Interaction(_roomDoor.get(Interaction)).click.add(roomDoorClicked);
            }
            else
            {
               sceneInter = new SceneInteraction();
               sceneInter.reached.addOnce(Command.create(playerAtDoor,false));
               _roomDoor.add(sceneInter);
            }
         }
         else
         {
            _roomDoor.get(Timeline).gotoAndStop("opened");
            removeEntity(getEntityById("doorWall"));
         }
      }
      
      private function roomDoorClicked(entity:Entity) : void
      {
         player.get(Dialog).sayById("door_locked");
      }
      
      private function setupCameras() : void
      {
         var i:int = 0;
         var camera:Entity = null;
         var detector:Detector = null;
         var waveMotion:WaveMotion = null;
         var start:Number = NaN;
         var cameraAudio:Audio = null;
         _cameras = new Vector.<Entity>();
         for(i = 1; i <= 2; )
         {
            _hitContainer["camera" + i].mouseEnabled = false;
            _hitContainer["camera" + i].mouseChildren = false;
            DisplayUtils.moveToTop(_hitContainer["camera" + i]);
            camera = EntityUtils.createSpatialEntity(this,_hitContainer["camera" + i]);
            BitmapTimelineCreator.convertToBitmapTimeline(camera);
            camera.get(Timeline).gotoAndStop("off");
            if(shellApi.checkEvent("cameras_disabled"))
            {
               _cameras = null;
            }
            else
            {
               detector = new Detector(16,715,90);
               detector.detectorHit.addOnce(playerDetected);
               camera.add(detector);
               camera.add(new SpatialAddition());
               waveMotion = new WaveMotion();
               camera.add(waveMotion);
               start = i == 1 ? -1 : 1;
               waveMotion.data.push(new WaveMotionData("rotation",32 * start,0.012,"sin",0));
               _cameras.push(camera);
               cameraAudio = new Audio();
               camera.add(cameraAudio);
               camera.add(new AudioRange(800,0,1,Sine.easeIn));
               if(shellApi.checkEvent("opened_guest_door"))
               {
                  this.addSystem(new WaveMotionSystem());
                  camera.get(Timeline).gotoAndStop("on");
                  cameraAudio.play("effects/robot_move_01_L.mp3",true,["position","fade"]);
               }
            }
            i++;
         }
         var doorLight:Entity = EntityUtils.createSpatialEntity(this,_hitContainer["doorLight"]);
         BitmapTimelineCreator.convertToBitmapTimeline(doorLight);
         var securityPanel:Entity = getEntityById("securityPanelInteraction");
         securityPanel = TimelineUtils.convertClip(_hitContainer["securityPanelInteraction"],this,securityPanel);
         SceneInteraction(securityPanel.get(SceneInteraction)).reached.addOnce(Command.create(securityPanelClicked,doorLight));
         if(shellApi.checkEvent("cameras_disabled"))
         {
            doorLight.get(Timeline).gotoAndStop("off");
            EntityUtils.removeInteraction(securityPanel);
            securityPanel.get(Timeline).gotoAndStop("off");
         }
         else if(shellApi.checkEvent("opened_guest_door"))
         {
            this.addSystem(new DetectionSystem(),12);
         }
      }
      
      private function securityPanelClicked(clicker:Entity, panel:Entity, doorLight:Entity) : void
      {
         shellApi.triggerEvent("cameras_disabled",true);
         panel.get(Timeline).gotoAndStop("off");
         EntityUtils.removeInteraction(panel);
         doorLight.get(Timeline).gotoAndStop("off");
         this.removeSystemByClass(DetectionSystem);
         this.removeSystemByClass(WaveMotionSystem);
         for each(var cam:Entity in _cameras)
         {
            cam.get(Timeline).gotoAndPlay("turnOff");
            cam.get(Audio).stop("effects/robot_move_01_L.mp3");
         }
      }
      
      private function setupLightGame() : void
      {
         _tapestry = EntityUtils.createSpatialEntity(this,_hitContainer["tapestry"],_hitContainer);
         BitmapTimelineCreator.convertToBitmapTimeline(_tapestry);
         _tapestry.get(Timeline).gotoAndStop("yellow");
         yellowOn = true;
         var redLight:Entity = getEntityById("interactionRed");
         SceneInteraction(redLight.get(SceneInteraction)).reached.add(lightClicked);
         var yellowLight:Entity = getEntityById("interactionYellow");
         SceneInteraction(yellowLight.get(SceneInteraction)).reached.add(lightClicked);
         var blueLight:Entity = getEntityById("interactionBlue");
         SceneInteraction(blueLight.get(SceneInteraction)).reached.add(lightClicked);
      }
      
      private function playerDetected(player:Entity) : void
      {
         CharUtils.lockControls(player);
         SceneUtil.lockInput(this,true);
         this.removeSystemByClass(WaveMotionSystem);
         AudioUtils.play(this,"effects/alarm_06.mp3",1,true);
         var control:FSMControl = player.get(FSMControl);
         if(control.state.type == "stand")
         {
            caught("stand",player);
         }
         else
         {
            control.stateChange = new Signal();
            control.stateChange.add(caught);
         }
      }
      
      private function caught(state:String, player:Entity) : void
      {
         if(state == "stand")
         {
            CharUtils.setAnim(player,Tremble);
            SceneUtil.addTimedEvent(this,new TimedEvent(2,1,showButlerPopup));
         }
      }
      
      private function showButlerPopup() : void
      {
         SceneUtil.lockInput(this,false);
         var butlerPopup:DialogPicturePopup = new DialogPicturePopup(overlayContainer);
         butlerPopup.updateText("You were caught sneaking around! Back to your room...","Try Again");
         butlerPopup.configData("butlerPopup.swf","scenes/survival4/shared/butlerPopup/");
         butlerPopup.popupRemoved.addOnce(butlerPopupClosed);
         addChildGroup(butlerPopup);
      }
      
      private function butlerPopupClosed() : void
      {
         shellApi.loadScene(GuestRoom);
      }
      
      private function lightClicked(clicker:Entity, light:Entity) : void
      {
         AudioUtils.play(this,"effects/button_01.mp3");
         var id:Id;
         switch((id = light.get(Id)).id)
         {
            case "interactionRed":
               redOn = !redOn;
               break;
            case "interactionBlue":
               blueOn = !blueOn;
               break;
            case "interactionYellow":
               yellowOn = !yellowOn;
         }
         var tapestryTimeline:Timeline = _tapestry.get(Timeline);
         if(redOn && blueOn && yellowOn)
         {
            tapestryTimeline.gotoAndStop("all");
         }
         else if(!redOn && !blueOn && !yellowOn)
         {
            tapestryTimeline.gotoAndStop("none");
         }
         else if(redOn && blueOn && !yellowOn)
         {
            if(!shellApi.checkItemEvent("securityCode"))
            {
               tapestryTimeline.handleLabel("purple",waitForCard);
            }
            tapestryTimeline.gotoAndStop("purple");
         }
         else if(redOn && !blueOn && !yellowOn)
         {
            tapestryTimeline.gotoAndStop("red");
         }
         else if(blueOn && yellowOn && !redOn)
         {
            tapestryTimeline.gotoAndStop("green");
         }
         else if(blueOn && !yellowOn && !redOn)
         {
            tapestryTimeline.gotoAndStop("blue");
         }
         else if(yellowOn && redOn && !blueOn)
         {
            tapestryTimeline.gotoAndStop("orange");
         }
         else if(yellowOn && !redOn && !blueOn)
         {
            tapestryTimeline.gotoAndStop("yellow");
         }
      }
      
      private function waitForCard() : void
      {
         SceneUtil.addTimedEvent(this,new TimedEvent(1,1,Command.create(Dialog(player.get(Dialog)).sayById,"code")));
         SceneUtil.addTimedEvent(this,new TimedEvent(4,1,Command.create(shellApi.getItem,"securityCode",null,true)));
      }
   }
}

