package game.scenes.deepDive3.mainDeck
{
   import ash.core.Entity;
   import com.greensock.easing.Quad;
   import engine.components.Display;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.entity.Dialog;
   import game.components.entity.Sleep;
   import game.components.hit.Zone;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.Timeline;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.data.WaveMotionData;
   import game.scenes.deepDive1.shared.SubScene;
   import game.scenes.deepDive3.DeepDive3Events;
   import game.scenes.deepDive3.shared.DroneGroup;
   import game.scenes.deepDive3.shared.MemoryModuleGroup;
   import game.scenes.deepDive3.shared.SubsceneLightingGroup;
   import game.scenes.deepDive3.shared.components.TriggerDoor;
   import game.scenes.deepDive3.shared.groups.LifeSupportGroup;
   import game.scenes.deepDive3.shared.groups.ShipTakeOffGroup;
   import game.scenes.deepDive3.shared.groups.TriggerDoorGroup;
   import game.systems.motion.WaveMotionSystem;
   import game.util.AudioUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.MotionUtils;
   import game.util.PerformanceUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   import game.util.TweenUtils;
   
   public class MainDeck extends SubScene
   {
      
      public var galaxySound:String = "effects/computer_processing_01_loop.mp3";
      
      private var _lowQuality:Boolean;
      
      private var _redClosed:Boolean;
      
      private var _events3:DeepDive3Events;
      
      private var _moduleGroup:MemoryModuleGroup;
      
      private var _triggerDoorGroup:TriggerDoorGroup;
      
      private var _droneGroup:DroneGroup;
      
      private var _lightingGroup:SubsceneLightingGroup;
      
      private var _lifeSupportGroup:LifeSupportGroup;
      
      private var _lightOverlay:Entity;
      
      private var _doorButton:Entity;
      
      private var _doorButton2:Entity;
      
      private var _galaxyInteraction:Entity;
      
      private var _doorOn:Entity;
      
      public function MainDeck()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/deepDive3/mainDeck/";
         super.init(container);
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
      
      override public function loaded() : void
      {
         if(PerformanceUtils.qualityLevel < 60)
         {
            _lowQuality = true;
         }
         else
         {
            _lowQuality = false;
         }
         _moduleGroup = MemoryModuleGroup(addChildGroup(new MemoryModuleGroup(this,_hitContainer,"stage_2_active")));
         _triggerDoorGroup = super.addChildGroup(new TriggerDoorGroup()) as TriggerDoorGroup;
         setupTriggerDoor();
         setupButtons();
         _lightingGroup = super.addChildGroup(new SubsceneLightingGroup(this)) as SubsceneLightingGroup;
         setupLights();
         setupTank();
         _lifeSupportGroup = super.addChildGroup(new LifeSupportGroup(this)) as LifeSupportGroup;
         setupPipes();
         setupCockpitDoor();
         setupLabDoor();
         setupFirstAlienContact();
         if(!shellApi.checkEvent("stage_2_active"))
         {
            _moduleGroup.startMemory.addOnce(startMemory);
            _moduleGroup.finishedMemory.addOnce(finishedMemory);
         }
         if(shellApi.checkEvent("spoke_with_ai"))
         {
            SceneUtil.addTimedEvent(this,new TimedEvent(2.2,0,toggleDoors));
            AudioUtils.play(this,"ambient/alarm_01.mp3",1,true);
         }
         if(super.shellApi.checkEvent("stage_3_active") && !super.shellApi.checkEvent("spoke_with_ai"))
         {
            _droneGroup = new DroneGroup(this,super._hitContainer);
            _droneGroup.dronesCreated.addOnce(setupDrones);
            this.addChildGroup(_droneGroup);
            _droneGroup.createSceneDrones(2,new <Spatial>[new Spatial(352,1354),new Spatial(804,2652)]);
         }
         if(this.shellApi.checkEvent("spoke_with_ai"))
         {
            addChildGroup(new ShipTakeOffGroup(this,_lightingGroup.lightOverlayEntity));
         }
         super.loaded();
      }
      
      private function setupDrones(... p) : void
      {
         _droneGroup.setNeanderSpatials(new <Spatial>[new Spatial(980,566),new Spatial(1048,2700),new Spatial(1650,550)]);
      }
      
      private function setupLabDoor() : void
      {
         var d1:Entity = null;
         var d2:Entity = null;
         var door:Entity = getEntityById("door2");
         var wall:Entity = getEntityById("labGate");
         convertContainer(_hitContainer["droid0"],PerformanceUtils.defaultBitmapQuality);
         convertContainer(_hitContainer["droid1"],PerformanceUtils.defaultBitmapQuality);
         if(shellApi.checkEvent("spoke_with_ai"))
         {
            addSystem(new WaveMotionSystem());
            removeEntity(door);
            d1 = EntityUtils.createMovingEntity(this,_hitContainer["droid0"]);
            MotionUtils.addWaveMotion(d1,new WaveMotionData("y",10,0.04),this);
            d2 = EntityUtils.createMovingEntity(this,_hitContainer["droid1"]);
            MotionUtils.addWaveMotion(d2,new WaveMotionData("y",10,0.042),this);
         }
         else
         {
            _hitContainer.removeChild(_hitContainer["droid0"]);
            _hitContainer.removeChild(_hitContainer["droid1"]);
            removeEntity(wall);
         }
      }
      
      private function startMemory(... p) : void
      {
         super.playerSay("happenAgain");
      }
      
      private function finishedMemory(... p) : void
      {
         super.playerSay("something",alienTalk);
      }
      
      private function alienTalk(... p) : void
      {
         lifesupportOn();
         this.playAlienMessage("this","that",2,what);
      }
      
      private function what(... p) : void
      {
         super.playerSay("what");
      }
      
      private function lifesupportOn() : void
      {
         _lightingGroup.updateToStage2();
         setupTank();
         setupPipes();
      }
      
      private function setupCockpitDoor() : void
      {
         var clip:MovieClip = null;
         if(shellApi.checkEvent("stage_3_active"))
         {
            _hitContainer.removeChild(_hitContainer["doorOff"]);
            if(shellApi.checkEvent("spoke_with_ai"))
            {
               clip = _hitContainer["doorOn"];
               clip.gotoAndStop("open");
               super.convertToBitmap(clip);
               removeEntity(getEntityById("door0"));
            }
            else
            {
               clip = _hitContainer["doorOn"];
               convertContainer(clip,PerformanceUtils.defaultBitmapQuality);
               _doorOn = EntityUtils.createSpatialEntity(this,clip);
               TimelineUtils.convertClip(clip,this,_doorOn,null,false);
               removeEntity(getEntityById("bigGate"));
               if(!shellApi.checkEvent("cockpit_unlocked"))
               {
                  seeGateOpen();
                  shellApi.completeEvent("cockpit_unlocked");
               }
               else
               {
                  Timeline(_doorOn.get(Timeline)).gotoAndStop("opened");
               }
            }
         }
         else
         {
            _hitContainer.removeChild(_hitContainer["doorOn"]);
            super.convertToBitmap(_hitContainer["doorOff"]);
            removeEntity(getEntityById("door0"));
         }
      }
      
      private function seeGateOpen() : void
      {
         SceneUtil.lockInput(this,true,false);
         var tl:Timeline = Timeline(_doorOn.get(Timeline));
         var handler:Function = Command.create(tl.gotoAndPlay,"open");
         tl.handleLabel("opened",cameraToPlayer);
         tl.handleLabel("opened",Command.create(playerSay,"heyDoor"));
         SceneUtil.setCameraTarget(this,_doorOn,false,0.2);
         SceneUtil.delay(this,1.8,handler);
      }
      
      private function cameraToPlayer(... p) : void
      {
         SceneUtil.setCameraTarget(this,shellApi.player,false,0.05);
         SceneUtil.lockInput(this,false,false);
      }
      
      private function setupTank() : void
      {
         var clip:MovieClip = null;
         var quality:Number = PerformanceUtils.defaultBitmapQuality;
         if(shellApi.checkEvent("stage_2_active"))
         {
            clip = _hitContainer["tankOn"];
            clip.visible = true;
            super.convertToBitmapSprite(clip,null,true,quality);
            _hitContainer.removeChild(_hitContainer["tankOff"]);
         }
         else
         {
            clip = _hitContainer["tankOff"];
            super.convertToBitmapSprite(clip,null,true,quality);
            clip = _hitContainer["tankOn"];
            clip.visible = false;
         }
      }
      
      private function setupPipes() : void
      {
         var foregroundId:String = null;
         var foreground:DisplayObjectContainer = null;
         var pipeId:String = "lsPipe";
         if(super.shellApi.checkEvent("stage_2_active"))
         {
            foregroundId = PerformanceUtils.qualityLevel >= 100 ? "foreground" : "foreground_mobile";
            foreground = super.getEntityById(foregroundId).get(Display).displayObject;
            _lifeSupportGroup.activatePipes(super._hitContainer,foreground,pipeId);
         }
         else if(super.shellApi.checkEvent("stage_1_active"))
         {
            _lifeSupportGroup.pipesOff(super._hitContainer,pipeId);
         }
         else
         {
            _lifeSupportGroup.pipesRemove(super._hitContainer,pipeId);
         }
      }
      
      private function setupLights() : void
      {
         var clip:MovieClip = null;
         var galaxy:Entity = null;
         var inter:Interaction = null;
         var i:int = 0;
         var totalLights:int = 3;
         if(shellApi.checkEvent("stage_3_active"))
         {
            i;
            while(i <= totalLights)
            {
               clip = _hitContainer["light" + i];
               DisplayUtils.moveToTop(clip);
               super.convertToBitmap(clip,PerformanceUtils.defaultBitmapQuality);
               i++;
            }
            clip = _hitContainer["galaxy"];
            convertContainer(clip,PerformanceUtils.defaultBitmapQuality);
            if(!this._lowQuality)
            {
               galaxy = EntityUtils.createSpatialEntity(this,clip);
               TimelineUtils.convertClip(clip,this,galaxy);
            }
            else
            {
               clip.stop();
            }
            _galaxyInteraction = EntityUtils.createSpatialEntity(this,_hitContainer["galaxyArea"]);
            ToolTipCreator.addToEntity(_galaxyInteraction);
            inter = InteractionCreator.addToEntity(_galaxyInteraction,["click"]);
            inter.click.addOnce(lookGalaxy);
            AudioUtils.playSoundFromEntity(_galaxyInteraction,galaxySound,700,0.1,1.2,Quad.easeInOut);
         }
         else
         {
            i;
            while(i <= totalLights)
            {
               _hitContainer.removeChild(_hitContainer["light" + i]);
               i++;
            }
            _hitContainer.removeChild(_hitContainer["galaxy"]);
            _hitContainer.removeChild(_hitContainer["galaxyArea"]);
         }
      }
      
      private function lookGalaxy(... p) : void
      {
         SceneUtil.setCameraTarget(this,_galaxyInteraction,false,0.1);
         SceneUtil.lockInput(this,true,false);
         playerSay("notAtlantis",finishMap);
      }
      
      private function finishMap(... p) : void
      {
         _galaxyInteraction.get(Interaction).click.addOnce(lookGalaxy);
         cameraToPlayer();
      }
      
      private function setupButtons() : void
      {
         convertContainer(_hitContainer["doorButton"],1);
         _doorButton = EntityUtils.createMovingTimelineEntity(this,_hitContainer["doorButton"]);
         var inter:Interaction = InteractionCreator.addToEntity(_doorButton,["click"]);
         var sceneInter:SceneInteraction = new SceneInteraction();
         sceneInter.autoSwitchOffsets = false;
         sceneInter.offsetY = 60;
         sceneInter.minTargetDelta.y = 30;
         sceneInter.minTargetDelta.x = 30;
         sceneInter.reached.add(Command.create(pushButton,0,50));
         _doorButton.add(sceneInter);
         _doorButton.add(new Sleep(false,true));
         ToolTipCreator.addToEntity(_doorButton);
         convertContainer(_hitContainer["doorButton1"],1);
         _doorButton2 = EntityUtils.createMovingTimelineEntity(this,_hitContainer["doorButton1"]);
         inter = InteractionCreator.addToEntity(_doorButton2,["click"]);
         sceneInter = new SceneInteraction();
         sceneInter.autoSwitchOffsets = false;
         sceneInter.offsetX = 50;
         sceneInter.minTargetDelta.y = 20;
         sceneInter.minTargetDelta.x = 20;
         sceneInter.reached.add(Command.create(pushButton,50,0));
         _doorButton2.add(sceneInter);
         _doorButton2.add(new Sleep(false,true));
         ToolTipCreator.addToEntity(_doorButton2);
      }
      
      private function pushButton(player:Entity, button:Entity, offX:Number, offY:Number) : void
      {
         shellApi.triggerEvent("switchHit");
         Timeline(button.get(Timeline)).gotoAndPlay("up");
         var targ:Point = EntityUtils.getPosition(shellApi.player);
         targ.x = targ.x - offX;
         targ.y -= offY;
         TweenUtils.globalTo(this,shellApi.player.get(Spatial),0.9,{
            "x":targ.x,
            "y":targ.y,
            "onComplete":buttonPressed,
            "onCompleteParams":[button]
         },"button_go");
      }
      
      public function buttonPressed(button:Entity) : void
      {
         if(shellApi.checkEvent("stage_1_active"))
         {
            toggleDoors();
         }
         else
         {
            SceneUtil.addTimedEvent(this,new TimedEvent(0.5,1,Command.create(playerSay,"buttonPower")));
         }
         Timeline(button.get(Timeline)).gotoAndPlay("down");
      }
      
      private function toggleDoors() : void
      {
         if(_redClosed)
         {
            _triggerDoorGroup.closeDoors("set2");
            _triggerDoorGroup.openDoors("set1");
            _redClosed = false;
         }
         else
         {
            _triggerDoorGroup.closeDoors("set1");
            _triggerDoorGroup.openDoors("set2");
            _redClosed = true;
         }
         shellApi.triggerEvent("openDoor");
      }
      
      private function setupTriggerDoor() : void
      {
         _triggerDoorGroup.setupDoors(this,super._hitContainer,"dclip","d");
         super.getEntityById("dclip2").get(TriggerDoor).doorSets = ["set1"];
         super.getEntityById("dclip3").get(TriggerDoor).doorSets = ["set1"];
         super.getEntityById("dclip4").get(TriggerDoor).doorSets = ["set1"];
         super.getEntityById("dclip1").get(TriggerDoor).doorSets = ["set2"];
         super.getEntityById("dclip5").get(TriggerDoor).doorSets = ["set2"];
         super.getEntityById("dclip6").get(TriggerDoor).doorSets = ["set2"];
         _triggerDoorGroup.openDoors("set1");
      }
      
      private function setupFirstAlienContact() : void
      {
         var doorZone:Entity = getEntityById("doorTalkZone");
         if(!shellApi.checkEvent("heard_alien_in_cb"))
         {
            Zone(doorZone.get(Zone)).entered.addOnce(runAlienContact);
         }
         else
         {
            removeEntity(doorZone);
         }
      }
      
      private function runAlienContact(... p) : void
      {
         SceneUtil.lockInput(this,true);
         this.playAlienMessage("alienSpeak","englishSpeak",0,endAlienTransmission);
      }
      
      private function endAlienTransmission() : void
      {
         shellApi.completeEvent("heard_alien_in_cb");
         var dummy:Entity = getEntityById("dummyPlayer");
         var dialog:Dialog = dummy.get(Dialog);
         dialog.sayById("whatWasThat");
         SceneUtil.lockInput(this,false);
      }
   }
}

