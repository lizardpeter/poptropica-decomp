package game.scenes.con3.throneRoom
{
   import ash.core.Entity;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Motion;
   import engine.components.OwningGroup;
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   import engine.components.Tween;
   import engine.creators.InteractionCreator;
   import engine.util.Command;
   import fl.motion.easing.Quadratic;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.ColorTransform;
   import flash.geom.Point;
   import game.components.animation.FSMControl;
   import game.components.entity.Dialog;
   import game.components.entity.Sleep;
   import game.components.entity.character.CharacterMotionControl;
   import game.components.hit.HitTest;
   import game.components.motion.FollowTarget;
   import game.components.motion.ShakeMotion;
   import game.components.motion.Threshold;
   import game.components.motion.WaveMotion;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.BitmapSequence;
   import game.components.timeline.Timeline;
   import game.creators.entity.BitmapTimelineCreator;
   import game.creators.entity.EmitterCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.data.WaveMotionData;
   import game.data.animation.entity.character.FistPunch;
   import game.data.animation.entity.character.Grief;
   import game.data.animation.entity.character.PlacePitcher;
   import game.data.animation.entity.character.Proud;
   import game.data.animation.entity.character.RobotDance;
   import game.data.animation.entity.character.Stand;
   import game.data.animation.entity.character.Sword;
   import game.data.animation.entity.character.Tremble;
   import game.data.display.BitmapWrapper;
   import game.data.scene.characterDialog.DialogData;
   import game.data.scene.hit.MovingHitData;
   import game.scene.template.CharacterGroup;
   import game.scenes.con3.Con3Scene;
   import game.scenes.con3.portal.Portal;
   import game.scenes.con3.shared.BarrierGroup;
   import game.scenes.con3.shared.ElectricPulseGroup;
   import game.scenes.con3.shared.GauntletResponder;
   import game.scenes.con3.shared.PortalGroup;
   import game.scenes.con3.shared.WrappedSignal;
   import game.scenes.con3.throneRoom.components.InwardSpiralComponent;
   import game.scenes.con3.throneRoom.systems.InwardSpiralSystem;
   import game.scenes.survival1.shared.components.TriggerHit;
   import game.scenes.survival1.shared.systems.TriggerHitSystem;
   import game.systems.actionChain.ActionChain;
   import game.systems.actionChain.actions.CallFunctionAction;
   import game.systems.actionChain.actions.MoveAction;
   import game.systems.actionChain.actions.PanAction;
   import game.systems.actionChain.actions.TalkAction;
   import game.systems.actionChain.actions.WaitAction;
   import game.systems.motion.ShakeMotionSystem;
   import game.systems.motion.ThresholdSystem;
   import game.systems.motion.WaveMotionSystem;
   import game.util.AudioUtils;
   import game.util.BitmapUtils;
   import game.util.CharUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.GeomUtils;
   import game.util.PerformanceUtils;
   import game.util.PlatformUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   import org.flintparticles.common.actions.Age;
   import org.flintparticles.common.actions.Fade;
   import org.flintparticles.common.actions.ScaleImage;
   import org.flintparticles.common.counters.Blast;
   import org.flintparticles.common.counters.Random;
   import org.flintparticles.common.displayObjects.Droplet;
   import org.flintparticles.common.displayObjects.Ring;
   import org.flintparticles.common.initializers.BitmapImage;
   import org.flintparticles.common.initializers.ColorInit;
   import org.flintparticles.common.initializers.ImageClass;
   import org.flintparticles.common.initializers.Lifetime;
   import org.flintparticles.twoD.actions.Move;
   import org.flintparticles.twoD.actions.MutualGravity;
   import org.flintparticles.twoD.actions.RotateToDirection;
   import org.flintparticles.twoD.emitters.Emitter2D;
   import org.flintparticles.twoD.initializers.Position;
   import org.flintparticles.twoD.initializers.Velocity;
   import org.flintparticles.twoD.zones.EllipseZone;
   import org.osflash.signals.Signal;
   
   public class ThroneRoom extends Con3Scene
   {
      
      private var _laserSequence:BitmapSequence;
      
      private var _wiresSequence:BitmapSequence;
      
      private var _coreWiresBackSequence:BitmapSequence;
      
      private var _coreWiresFrontSequence:BitmapSequence;
      
      private var _coreSequence:BitmapSequence;
      
      private var omegonIdle:Boolean = true;
      
      private var _portalGroup:PortalGroup;
      
      private var _box5Hit:Boolean = false;
      
      private var crystalState:Number = 1;
      
      private const BASIC_PULSE:Number = 4;
      
      private const BATTERY:String = "battery";
      
      private const LIFT:String = "lift";
      
      private const LIFT_BASE:String = "lift_base";
      
      private const PANEL:String = "panel";
      
      private const TARGET:String = "target";
      
      private const THRONE:String = "throne";
      
      private const TAB:String = "tab";
      
      private const TAB_BLOCKER:String = "tab_blocker";
      
      private const CORE:String = "core";
      
      private const CORE_LASER:String = "core_laser";
      
      private const CORE_WIRES:String = "core_wires_";
      
      private const WIRES:String = "wires";
      
      private const TRIGGER:String = "trigger";
      
      public function ThroneRoom()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/con3/throneRoom/";
         super.init(container);
      }
      
      override protected function addCharacters() : void
      {
         super.addCharacters();
         var characterGroup:CharacterGroup = super.getGroupById("characterGroup") as CharacterGroup;
         characterGroup.preloadAnimations(new <Class>[RobotDance]);
      }
      
      override protected function addBaseSystems() : void
      {
         super.addBaseSystems();
         addSystem(new WaveMotionSystem());
         addSystem(new InwardSpiralSystem());
         addSystem(new ThresholdSystem());
         addSystem(new TriggerHitSystem());
         if(PlatformUtils.isDesktop)
         {
            addSystem(new ShakeMotionSystem());
         }
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function destroy() : void
      {
         if(_laserSequence)
         {
            _laserSequence.destroy();
            _laserSequence = null;
         }
         if(_wiresSequence)
         {
            _wiresSequence.destroy();
            _wiresSequence = null;
         }
         if(_coreWiresBackSequence)
         {
            _coreWiresBackSequence.destroy();
            _coreWiresBackSequence = null;
         }
         if(_coreWiresFrontSequence)
         {
            _coreWiresFrontSequence.destroy();
            _coreWiresFrontSequence = null;
         }
         if(_coreSequence)
         {
            _coreSequence.destroy();
            _coreSequence = null;
         }
         super.destroy();
      }
      
      override public function setUpScene() : void
      {
         super.setUpScene();
         var electricPulseGroup:ElectricPulseGroup = this.addChildGroup(new ElectricPulseGroup()) as ElectricPulseGroup;
         electricPulseGroup.createPanels(_hitContainer["panel1"],this,_hitContainer,startLift,"tab_blocker","lift",endLift);
         var barrierGroup:BarrierGroup = this.addChildGroup(new BarrierGroup()) as BarrierGroup;
         barrierGroup.createBarriers(this,_hitContainer);
         _portalGroup = this.addChildGroup(new PortalGroup()) as PortalGroup;
         _portalGroup.createPortal(this,_hitContainer);
         if(!shellApi.checkItemEvent("medal_con3"))
         {
            createPulseResponders();
            setupAssets();
            hideFutureAssets();
            setupOmegonDialog();
            tweekLasers();
            checkUpOnActor();
         }
         else
         {
            removePreBattleAssets();
         }
         var spatial:Spatial = player.get(Spatial);
         spatial.x = this.sceneData.startPosition.x;
         spatial.y = this.sceneData.startPosition.y;
      }
      
      private function createPulseResponders() : void
      {
         var entity:Entity = null;
         var gauntletResponder:GauntletResponder = null;
         var spatial:Spatial = null;
         var entities:Vector.<Entity> = new <Entity>[getEntityById("tab_blocker1"),getEntityById("tab_blocker2"),getEntityById("tab_blocker3")];
         for each(entity in entities)
         {
            gauntletResponder = entity.get(GauntletResponder);
            gauntletResponder.oneLoop = false;
            spatial = entity.get(Spatial);
            spatial.y = 572;
         }
      }
      
      private function removePreBattleAssets() : void
      {
         var asset:String = null;
         var assets:Vector.<String> = new <String>["after","portal","tab_blocker1","tab_blocker2","tab_blocker3","core_wires_back","core_wires_front","force_shield","core","wires","core_laser1","core_laser2","core_laser3","core_laser0","force_field","throne","target_core","henchbot1","henchbot2","omegon","meowbot","battery1","battery2","battery3","tab1","tab2","tab3"];
         for each(asset in assets)
         {
            if(getEntityById(asset))
            {
               removeEntity(getEntityById(asset));
            }
            else
            {
               _hitContainer.removeChild(_hitContainer[asset]);
            }
         }
         getEntityById("panel1").remove(SceneInteraction);
         getEntityById("panel2").remove(SceneInteraction);
         getEntityById("panel3").remove(SceneInteraction);
      }
      
      private function setupAssets() : void
      {
         var audio:Audio = null;
         var battery:Entity = null;
         var clip:MovieClip = null;
         var coreLaser:Entity = null;
         var coreLaserBeam:* = null;
         var entity:Entity = null;
         var follower:Entity = null;
         var number:int = 0;
         var timeline:Timeline = null;
         clip = _hitContainer["core_laser1"];
         _laserSequence = BitmapTimelineCreator.createSequence(clip,this,PerformanceUtils.defaultBitmapQuality + 0.3);
         for(number = 1; number < 4; )
         {
            coreLaser = makeEntity(_hitContainer["core_laser" + number],_laserSequence,true);
            battery = makeEntity(_hitContainer["battery" + number],null,true);
            if(shellApi.checkEvent("soda_placed_" + number))
            {
               Audio(coreLaser.get(Audio)).playCurrentAction("trigger");
               Timeline(coreLaser.get(Timeline)).gotoAndStop("on");
               crystalState++;
            }
            else
            {
               Display(battery.get(Display)).alpha = 0;
               Timeline(coreLaser.get(Timeline)).gotoAndStop("off");
            }
            entity = getEntityById("tab_blocker" + number);
            follower = makeEntity(_hitContainer["tab" + number],null,true);
            follower.add(new FollowTarget(entity.get(Spatial)));
            Display(entity.get(Display)).alpha = 0;
            number++;
         }
         clip = _hitContainer["batteryClick"];
         if(crystalState == 4)
         {
            crystalReady();
            _hitContainer.removeChild(clip);
         }
         else
         {
            makeEntity(clip,null,false,weirdAlienMachine);
         }
         number = 1;
         while(number < 3)
         {
            entity = getEntityById("lift" + number);
            follower = makeEntity(_hitContainer["lift_base" + number],null,true);
            follower.add(new FollowTarget(entity.get(Spatial)));
            Display(entity.get(Display)).alpha = 0;
            number++;
         }
         coreLaser = makeEntity(_hitContainer["core_laser0"],null,true);
         Audio(coreLaser.get(Audio)).playCurrentAction("trigger");
         var target:Entity = getEntityById("target_core");
         var sig:WrappedSignal = new WrappedSignal();
         sig.signal.add(shatterCrystal);
         target.add(sig);
         _wiresSequence = BitmapTimelineCreator.createSequence(_hitContainer["wires"],true,PerformanceUtils.defaultBitmapQuality + 0.3);
         entity = makeEntity(_hitContainer["wires"],_wiresSequence,false);
         Timeline(entity.get(Timeline)).gotoAndStop(crystalState - 1);
         _coreWiresBackSequence = BitmapTimelineCreator.createSequence(_hitContainer["core_wires_back"],true,PerformanceUtils.defaultBitmapQuality + 0.3);
         entity = makeEntity(_hitContainer["core_wires_back"],_coreWiresBackSequence,false);
         timeline = entity.get(Timeline);
         if(crystalState > 3)
         {
            timeline.gotoAndStop(2);
         }
         else
         {
            timeline.gotoAndStop(crystalState - 1);
         }
         _coreWiresFrontSequence = BitmapTimelineCreator.createSequence(_hitContainer["core_wires_front"],true,PerformanceUtils.defaultBitmapQuality + 0.3);
         entity = makeEntity(_hitContainer["core_wires_front"],_coreWiresFrontSequence,false);
         if(crystalState > 3)
         {
            Timeline(entity.get(Timeline)).gotoAndStop(1);
         }
         _coreSequence = BitmapTimelineCreator.createSequence(_hitContainer["core"],true,PerformanceUtils.defaultBitmapQuality + 0.3);
         entity = makeEntity(_hitContainer["core"],_coreSequence,true,critiqueCrystal);
         timeline = entity.get(Timeline);
         timeline.gotoAndStop(crystalState - 1);
         if(PlatformUtils.isDesktop)
         {
            entity.add(new ShakeMotion(new EllipseZone(new Point(0,0),crystalState - 1,crystalState - 1))).add(new SpatialAddition());
            pulseForceField(makeEntity(_hitContainer["force_field"],null));
         }
         entity = makeEntity(_hitContainer["throne"],null,true);
         if(PlatformUtils.isDesktop)
         {
            entity.add(new ShakeMotion(new EllipseZone(new Point(0,0),crystalState - 1,crystalState - 1))).add(new SpatialAddition());
         }
         audio = getEntityById("throne").get(Audio);
         if(crystalState > 1)
         {
            audio.playCurrentAction("trigger1");
            if(crystalState > 2)
            {
               audio.playCurrentAction("trigger2");
               if(crystalState > 3)
               {
                  audio.playCurrentAction("trigger3");
                  audio.playCurrentAction("trigger4");
               }
            }
         }
      }
      
      private function makeEntity(clip:MovieClip, sequence:BitmapSequence = null, addAudioRange:Boolean = true, interactionHandler:Function = null, isEmpty:Boolean = false) : Entity
      {
         var display:* = null;
         var entity:Entity = null;
         var interaction:Interaction = null;
         var timeline:* = null;
         var wrapper:BitmapWrapper = null;
         if(sequence)
         {
            entity = EntityUtils.createMovingTimelineEntity(this,clip,null,false);
            entity = BitmapTimelineCreator.convertToBitmapTimeline(entity,clip,true,sequence,PerformanceUtils.defaultBitmapQuality + 0.3);
         }
         else if(!isEmpty)
         {
            wrapper = super.convertToBitmapSprite(clip,null,true,PerformanceUtils.defaultBitmapQuality + 0.3);
            entity = EntityUtils.createSpatialEntity(this,wrapper.sprite);
         }
         else
         {
            entity = EntityUtils.createSpatialEntity(this,clip);
         }
         entity.add(new Id(clip.name));
         _audioGroup.addAudioToEntity(entity);
         if(addAudioRange)
         {
            entity.add(new AudioRange(500));
         }
         if(Boolean(interactionHandler))
         {
            if(!entity.group || entity.get(OwningGroup))
            {
               entity.group = this;
               entity.add(new OwningGroup(this));
            }
            ToolTipCreator.addToEntity(entity);
            interaction = InteractionCreator.addToEntity(entity,["click"]);
            interaction.click.add(interactionHandler);
         }
         return entity;
      }
      
      private function weirdAlienMachine(... args) : void
      {
         var dialog:Dialog = player.get(Dialog);
         if(crystalState < 2)
         {
            dialog.sayById("pre_soda");
         }
         else
         {
            dialog.sayById("needs_more_soda");
         }
      }
      
      private function hideFutureAssets() : void
      {
         var afterMath:Entity = getEntityById("after");
         var display:Display = afterMath.get(Display);
         display.visible = false;
         var sleep:Sleep = afterMath.get(Sleep);
         if(!sleep)
         {
            sleep = new Sleep();
            afterMath.add(sleep);
         }
         sleep.sleeping = true;
         sleep.ignoreOffscreenSleep = false;
      }
      
      private function startLift(responder:Entity) : void
      {
         var motion:Motion = responder.get(Motion);
         motion.maxVelocity = new Point(Infinity,Infinity);
         var movingHitData:MovingHitData = responder.get(MovingHitData);
         movingHitData.pause = false;
         var gauntletResponder:GauntletResponder = responder.get(GauntletResponder);
         gauntletResponder.iteration = 0;
      }
      
      private function endLift(controller:Entity, responder:Entity) : void
      {
         var movingHitData:MovingHitData = null;
         var motion:Motion = null;
         var timeline:Timeline = null;
         var spatial:Spatial = null;
         var audio:Audio = null;
         var threshold:Threshold = null;
         var gauntletResponder:GauntletResponder = responder.get(GauntletResponder);
         if(gauntletResponder.invalidate)
         {
            movingHitData = responder.get(MovingHitData);
            motion = responder.get(Motion);
            movingHitData.pause = true;
            movingHitData.pointIndex = 0;
            motion.maxVelocity = new Point(0,0);
            timeline = controller.get(Timeline);
            timeline.play();
            spatial = responder.get(Spatial);
            spatial.x = gauntletResponder.endPoint.x;
            spatial.y = gauntletResponder.endPoint.y;
            gauntletResponder.invalidate = false;
            audio = controller.get(Audio);
            audio.stopActionAudio("trigger");
            audio = responder.get(Audio);
            audio.stopActionAudio("trigger");
         }
         else if(gauntletResponder.oneLoop)
         {
            gauntletResponder.invalidate = true;
         }
         else if(gauntletResponder.iteration == gauntletResponder.maxCycles)
         {
            threshold = responder.get(Threshold);
            if(!threshold)
            {
               threshold = new Threshold("y",">");
               responder.add(threshold);
            }
            gauntletResponder.invalidate = true;
            threshold.threshold = gauntletResponder.endPoint.y;
            threshold.entered.addOnce(Command.create(endLift,controller,responder));
         }
         else
         {
            gauntletResponder.iteration++;
         }
      }
      
      override protected function eventTriggered(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var dialog:Dialog = null;
         var spatial:Spatial = null;
         if(player)
         {
            dialog = player.get(Dialog);
            spatial = player.get(Spatial);
         }
         if(event == "use_soda")
         {
            if(shellApi.checkEvent("power_box_destroyed_6") && spatial.x < 900 && spatial.y > 700)
            {
               if(!shellApi.checkEvent("soda_placed_1"))
               {
                  inspectBatterySlot(getEntityById("battery1"));
               }
               else if(!shellApi.checkEvent("soda_placed_2"))
               {
                  inspectBatterySlot(getEntityById("battery2"));
               }
               else if(!shellApi.checkEvent("soda_placed_3"))
               {
                  inspectBatterySlot(getEntityById("battery3"));
               }
            }
            else
            {
               dialog.sayById("too_much_going_on_soda");
            }
         }
         super.eventTriggered(event,save,init,removeEvent);
      }
      
      private function tweekLasers() : void
      {
         var hit:Entity = null;
         var hitTest:HitTest = null;
         if(!shellApi.checkEvent("power_box_destroyed_5"))
         {
            hit = getEntityById("powerhit_5");
            hitTest = hit.get(HitTest);
            hitTest.onEnter.addOnce(meltShield);
         }
      }
      
      override protected function panBackToPlayer() : void
      {
         SceneUtil.setCameraTarget(this,this.player);
         if(!_box5Hit)
         {
            SceneUtil.lockInput(this,false);
         }
      }
      
      private function lostShield(... args) : void
      {
         var dialog:Dialog = player.get(Dialog);
         dialog.sayById("lost_shield");
         dialog.complete.addOnce(unlock);
         _box5Hit = false;
      }
      
      private function unlock(... args) : void
      {
         SceneUtil.lockInput(this,false);
         SceneUtil.setCameraTarget(this,player);
      }
      
      private function setupOmegonDialog() : void
      {
         var animations:Vector.<Class> = new <Class>[RobotDance];
         var henchbot1:Entity = getEntityById("henchbot1");
         var henchbot2:Entity = getEntityById("henchbot2");
         var omegon:Entity = getEntityById("omegon");
         var dialog:Dialog = getEntityById("omegon").get(Dialog);
         dialog.faceSpeaker = false;
         var throne:Entity = getEntityById("throne");
         if(throne.has(SpatialAddition))
         {
            omegon.add(throne.get(SpatialAddition));
         }
         ToolTipCreator.removeFromEntity(omegon);
         Display(omegon.get(Display)).moveToBack();
         Display(getEntityById("meowbot").get(Display)).moveToBack();
         ToolTipCreator.removeFromEntity(getEntityById("meowbot"));
         Display(henchbot1.get(Display)).moveToBack();
         Sleep(henchbot1.get(Sleep)).ignoreOffscreenSleep = true;
         Sleep(henchbot1.get(Sleep)).sleeping = false;
         ToolTipCreator.removeFromEntity(henchbot1);
         Display(henchbot2.get(Display)).moveToBack();
         Sleep(henchbot2.get(Sleep)).ignoreOffscreenSleep = true;
         Sleep(henchbot2.get(Sleep)).sleeping = false;
         ToolTipCreator.removeFromEntity(henchbot2);
         if(PlatformUtils.isDesktop)
         {
            CharUtils.setAnimSequence(henchbot1,animations,true);
            CharUtils.setAnimSequence(henchbot2,animations,true);
            Timeline(henchbot2.get(Timeline)).gotoAndPlay(21);
         }
         var triggerPlatform:Entity = getEntityById("triggerPlat");
         var triggerHit:TriggerHit = new TriggerHit(null,new <String>["player"]);
         triggerHit.triggered = new Signal();
         triggerHit.triggered.add(startOmegonChitChat);
         triggerPlatform.add(triggerHit);
      }
      
      private function startOmegonChitChat(... args) : void
      {
         var omegonComment:int = 0;
         var dialog:Dialog = null;
         if(omegonIdle)
         {
            SceneUtil.setCameraTarget(this,getEntityById("omegon"));
            SceneUtil.lockInput(this);
            omegonIdle = false;
            omegonComment = GeomUtils.randomInt(1,6);
            dialog = getEntityById("omegon").get(Dialog);
            dialog.sayById("chit_chat" + omegonComment);
            dialog.complete.addOnce(panBackFromOmegon);
         }
      }
      
      private function panBackFromOmegon(dialogData:DialogData) : void
      {
         SceneUtil.setCameraTarget(this,player);
         SceneUtil.lockInput(this,false);
         omegonIdle = true;
      }
      
      private function pulseForceField(force_field:Entity, toOff:Boolean = true) : void
      {
         var display:Display = force_field.get(Display);
         var tween:Tween = force_field.get(Tween);
         if(!tween)
         {
            tween = new Tween();
            force_field.add(tween);
         }
         var toAlpha:Number = toOff ? 0.3 : 1;
         tween.to(display,4 / crystalState,{
            "alpha":toAlpha,
            "onComplete":pulseForceField,
            "onCompleteParams":[force_field,!toOff]
         });
      }
      
      private function checkUpOnActor() : void
      {
         if(!shellApi.checkEvent("world_guy_spotted"))
         {
            SceneUtil.lockInput(this);
            SceneUtil.addTimedEvent(this,new TimedEvent(1,1,viewActor));
            shellApi.completeEvent("world_guy_spotted");
         }
      }
      
      private function viewActor() : void
      {
         var dialog:Dialog = null;
         var worldGuy:Entity = getEntityById("worldGuy");
         if(worldGuy)
         {
            SceneUtil.setCameraTarget(this,worldGuy);
            dialog = worldGuy.get(Dialog);
            dialog.sayById("one_appearance");
            dialog.faceSpeaker = false;
            dialog.complete.addOnce(unlock);
         }
         else
         {
            unlock();
         }
      }
      
      private function meltShield(hit:Entity, name:String) : void
      {
         var shield:Entity = SkinUtils.getSkinPartEntity(player,"item");
         SceneUtil.lockInput(this);
         var spatial:Spatial = shield.get(Spatial);
         var display:Display = shield.get(Display);
         var wrapper:BitmapWrapper = super.convertToBitmapSprite(display.displayObject,null,false);
         wrapper.sprite.x = spatial.x;
         wrapper.sprite.y = spatial.y;
         var colorTransform:ColorTransform = new ColorTransform();
         colorTransform.color = 13851274;
         wrapper.sprite.transform.colorTransform = colorTransform;
         var copy:Entity = EntityUtils.createMovingEntity(this,wrapper.sprite,display.container);
         copy.add(new Id("shieldCopy"));
         display = copy.get(Display);
         display.alpha = 0;
         var tween:Tween = new Tween();
         tween.to(display,3,{
            "alpha":1,
            "onComplete":blowShield
         });
         copy.add(tween);
         _box5Hit = true;
      }
      
      private function blowShield() : void
      {
         SkinUtils.emptySkinPart(player,"item");
         shellApi.removeItem("old_shield");
         var fsmControl:FSMControl = player.get(FSMControl);
         CharUtils.stateDrivenOn(player);
         fsmControl.setState("hurt");
         removeEntity(getEntityById("shieldCopy"));
         var motion:Motion = player.get(Motion);
         motion.velocity.x = -100;
         motion.velocity.y = -100;
         SceneUtil.addTimedEvent(this,new TimedEvent(1,1,lostShield));
         AudioUtils.play(this,"effects/sizzle_02.mp3");
      }
      
      override protected function freeActor() : void
      {
         var worldGuy:Entity = getEntityById("worldGuy");
         var dialog:Dialog = worldGuy.get(Dialog);
         dialog.allowOverwrite = true;
         dialog.faceSpeaker = true;
         DisplayUtils.moveToTop(Display(worldGuy.get(Display)).displayObject);
         var actions:ActionChain = new ActionChain(this);
         actions.lockInput = true;
         actions.addAction(new CallFunctionAction(clearAnims));
         actions.addAction(new PanAction(worldGuy));
         actions.addAction(new TalkAction(worldGuy,"back_to_broadway"));
         actions.addAction(new MoveAction(worldGuy,new Point(2550,300)));
         actions.addAction(new MoveAction(worldGuy,new Point(2700,880)));
         actions.addAction(new MoveAction(worldGuy,new Point(2080,880)));
         actions.addAction(new WaitAction(1));
         actions.addAction(new CallFunctionAction(worldGuyOut));
         actions.addAction(new PanAction(player));
         actions.execute();
      }
      
      private function clearAnims() : void
      {
         var worldGuy:Entity = getEntityById("worldGuy");
         CharUtils.setAnim(worldGuy,Stand,false,0,0,true);
      }
      
      private function worldGuyOut() : void
      {
         removeEntity(getEntityById("worldGuy"));
         shellApi.completeEvent("world_guy_rescued");
      }
      
      private function inspectBatterySlot(battery:Entity) : void
      {
         var charSpatial:Spatial = player.get(Spatial);
         var dialog:Dialog = player.get(Dialog);
         var spatial:Spatial = battery.get(Spatial);
         if(shellApi.checkHasItem("soda"))
         {
            SceneUtil.lockInput(this);
            CharUtils.moveToTarget(player,spatial.x + 40,charSpatial.y,true,Command.create(debateSoda,battery));
         }
         else if(shellApi.checkEvent("soda_placed_1") || shellApi.checkEvent("soda_placed_2") || shellApi.checkEvent("soda_placed_3"))
         {
            dialog.sayById("needs_more_soda");
         }
         else
         {
            dialog.sayById("pre_soda");
         }
      }
      
      private function debateSoda(player:Entity, battery:Entity) : void
      {
         var dialog:Dialog = null;
         if(!shellApi.checkEvent("first_soda"))
         {
            dialog = player.get(Dialog);
            dialog.sayById("try_soda");
            dialog.complete.addOnce(Command.create(addSoda,player,battery));
            shellApi.completeEvent("first_soda");
         }
         else
         {
            addSoda(null,player,battery);
         }
      }
      
      private function addSoda(data:DialogData = null, player:Entity = null, battery:Entity = null) : void
      {
         var number:String;
         var id:Id;
         switch(number = (id = battery.get(Id)).id.substr(id.id.length - 1))
         {
            case "1":
               CharUtils.setAnim(player,PlacePitcher);
               break;
            case "2":
               CharUtils.setAnim(player,FistPunch);
               break;
            case "3":
               CharUtils.setAnim(player,Sword);
         }
         if(shellApi.checkEvent("got_soda_1") && shellApi.checkEvent("has_soda_1"))
         {
            shellApi.removeEvent("has_soda_1");
            if(!shellApi.checkEvent("has_soda_2") && !shellApi.checkEvent("has_soda_3"))
            {
               shellApi.removeItem("soda");
            }
         }
         else if(shellApi.checkEvent("got_soda_2") && shellApi.checkEvent("has_soda_2"))
         {
            shellApi.removeEvent("has_soda_2");
            if(!shellApi.checkEvent("has_soda_1") && !shellApi.checkEvent("has_soda_3"))
            {
               shellApi.removeItem("soda");
            }
         }
         else if(shellApi.checkEvent("got_soda_3") && shellApi.checkEvent("has_soda_3"))
         {
            shellApi.removeEvent("has_soda_3");
            if(!shellApi.checkEvent("has_soda_1") && !shellApi.checkEvent("has_soda_2"))
            {
               shellApi.removeItem("soda");
            }
         }
         var entity:Entity = getEntityById("throne");
         var audio:Audio = getEntityById("throne").get(Audio);
         switch(crystalState)
         {
            case 1:
               audio.playCurrentAction("trigger1");
               break;
            case 2:
               audio.playCurrentAction("trigger2");
               break;
            case 3:
               audio.playCurrentAction("trigger3");
               audio.playCurrentAction("trigger4");
         }
         var timeline:Timeline = player.get(Timeline);
         timeline.labelReached.add(Command.create(insertBattery,battery));
      }
      
      private function insertBattery(label:String, battery:Entity) : void
      {
         var timeline:Timeline = null;
         var entity:* = null;
         var id:Id = battery.get(Id);
         var sodaPlacement:String = id.id.substr(id.id.length - 1);
         var audio:Audio = battery.get(Audio);
         if(label == "trigger" || label == "fistPunch" || label == "fire")
         {
            Display(battery.get(Display)).alpha = 1;
            timeline = getEntityById("wires").get(Timeline);
            timeline.play();
            audio.playCurrentAction("trigger");
            battery.remove(Interaction);
            ToolTipCreator.removeFromEntity(battery);
            shellApi.completeEvent("soda_placed_" + sodaPlacement);
         }
         else if(label == "ending")
         {
            SceneUtil.setCameraTarget(this,getEntityById("core"));
            timeline = getEntityById("core_laser" + sodaPlacement).get(Timeline);
            timeline.play();
            timeline.handleLabel("shoot",Command.create(shootLaser,sodaPlacement));
            timeline = player.get(Timeline);
            timeline.labelReached.removeAll();
         }
      }
      
      private function shootLaser(sodaPlacement:String) : void
      {
         var timeline:Timeline = null;
         var coreWires:Entity = null;
         var shakeMotion:ShakeMotion = null;
         var shakeZone:EllipseZone = null;
         var laser:Entity = getEntityById("core_laser" + sodaPlacement);
         var audio:Audio = laser.get(Audio);
         audio.playCurrentAction("trigger");
         coreWires = crystalState == 3 ? getEntityById("core_wires_front") : getEntityById("core_wires_back");
         audio = coreWires.get(Audio);
         audio.playCurrentAction("trigger");
         timeline = coreWires.get(Timeline);
         timeline.play();
         var omegon:Entity = getEntityById("omegon");
         SceneUtil.addTimedEvent(this,new TimedEvent(1,1,Command.create(showOmegon,audio)));
         timeline = getEntityById("core").get(Timeline);
         timeline.play();
         if(crystalState == 3)
         {
            audio = getEntityById("core").get(Audio);
            audio.playCurrentAction("trigger");
         }
         if(PlatformUtils.isDesktop)
         {
            shakeMotion = getEntityById("core").get(ShakeMotion);
            shakeZone = shakeMotion.shakeZone as EllipseZone;
            shakeZone.xRadius = shakeZone.yRadius = crystalState;
            shakeMotion = getEntityById("throne").get(ShakeMotion);
            shakeZone = shakeMotion.shakeZone as EllipseZone;
            shakeZone.xRadius = shakeZone.yRadius = crystalState;
         }
      }
      
      private function showOmegon(audio:Audio) : void
      {
         SceneUtil.setCameraTarget(this,getEntityById("omegon"));
         var dialog:Dialog = getEntityById("omegon").get(Dialog);
         dialog.sayById("wonder" + crystalState);
         dialog.complete.addOnce(assessCrystal);
         crystalState++;
         audio.stopActionAudio("trigger");
      }
      
      private function critiqueCrystal(crystal:Entity) : void
      {
         CharUtils.setDirection(player,false);
         var dialog:Dialog = player.get(Dialog);
         var statement:String = shellApi.checkEvent("crystal_ready_to_blow") ? "strike_back" : "needs_more_damage";
         dialog.sayById(statement);
      }
      
      private function assessCrystal(dialogData:DialogData) : void
      {
         SceneUtil.setCameraTarget(this,player);
         var dialog:Dialog = player.get(Dialog);
         var current:String = "soda" + (crystalState - 1);
         if(!shellApi.checkEvent("crystal_ready_to_blow"))
         {
            dialog.sayById(current);
            dialog.complete.addOnce(unlock);
         }
         else
         {
            CharUtils.setDirection(player,true);
            dialog.sayById("strike_back");
            dialog.complete.addOnce(unlock);
            removeEntity(getEntityById("batteryClick"));
            if(PlatformUtils.isDesktop)
            {
               crystalReady();
            }
         }
      }
      
      private function crystalReady() : void
      {
         var emitter2D:Emitter2D = new Emitter2D();
         var bitmapData:BitmapData = BitmapUtils.createBitmapData(new Droplet(3));
         emitter2D.counter = new Random(5,10);
         emitter2D.addInitializer(new BitmapImage(bitmapData,true,20));
         emitter2D.addInitializer(new ColorInit(65426,3843951));
         emitter2D.addInitializer(new Position(new EllipseZone(new Point(0,0),25,25)));
         emitter2D.addInitializer(new Lifetime(0.2));
         emitter2D.addInitializer(new Velocity(new EllipseZone(new Point(0,0),300,300)));
         emitter2D.addAction(new MutualGravity(1,10,1));
         emitter2D.addAction(new RotateToDirection());
         emitter2D.addAction(new Fade(0.75,0.55));
         emitter2D.addAction(new ScaleImage(1,0.5));
         emitter2D.addAction(new Age());
         emitter2D.addAction(new Move());
         EmitterCreator.create(this,_hitContainer,emitter2D,275,550,null,"shatterEmitter");
      }
      
      private function shatterCrystal(coreTarget:Entity) : void
      {
         var dialog:Dialog = null;
         var sceneSound:Audio = null;
         var omegon:Entity = null;
         if(shellApi.checkEvent("crystal_ready_to_blow"))
         {
            shellApi.completeEvent("hit_crystal");
            SceneUtil.setCameraPoint(this,0,0);
            sceneSound = AudioUtils.getAudio(this,"sceneSound");
            sceneSound.stop("music/reign_of_omegon.mp3");
            AudioUtils.play(this,"music/wormhole_no_strings.mp3",1,true);
            AudioUtils.play(this,"effects/electric_buzz_02a-02b.mp3",1,true);
            CharUtils.moveToTarget(player,1120,720,true,explosionStarts);
            omegon = getEntityById("omegon");
            dialog = omegon.get(Dialog);
            dialog.allowOverwrite = true;
            dialog.sayById("what_was_that");
            CharUtils.setAnim(getEntityById("henchbot1"),Stand,false,0,0,true);
            CharUtils.setAnim(getEntityById("henchbot2"),Stand,false,0,0,true);
            dialog.complete.addOnce(henchbotsToTheRescue);
         }
         else
         {
            dialog = player.get(Dialog);
            dialog.sayById("needs_more_damage");
            dialog.complete.addOnce(unlock);
         }
      }
      
      private function explosionStarts(player:Entity) : void
      {
         var display:Display = player.get(Display);
         display.alpha = 0;
      }
      
      private function henchbotsToTheRescue(dialogData:DialogData) : void
      {
         var dialog:Dialog = getEntityById("henchbot1").get(Dialog);
         dialog.sayById("no_idea");
         dialog.complete.addOnce(crystalExplodes);
         CharUtils.moveToTarget(getEntityById("henchbot1"),350,340);
         CharUtils.moveToTarget(getEntityById("henchbot2"),310,340);
      }
      
      private function crystalExplodes(dialogData:DialogData) : void
      {
         var lightOverlay:Entity = _portalGroup.lightOverlay;
         var display:Display = lightOverlay.get(Display);
         Sleep(lightOverlay.get(Sleep)).sleeping = false;
         var lightOverlaySprite:Sprite = new Sprite();
         lightOverlaySprite.mouseEnabled = false;
         lightOverlaySprite.mouseChildren = false;
         lightOverlaySprite.graphics.clear();
         lightOverlaySprite.graphics.beginFill(65426,1);
         lightOverlaySprite.graphics.drawRect(0,0,super.shellApi.viewportWidth,super.shellApi.viewportHeight);
         overlayContainer.addChild(lightOverlaySprite);
         AudioUtils.play(this,"effects/glass_break_03.mp3",2);
         display = new Display(lightOverlaySprite);
         display.isStatic = true;
         display.alpha = 0;
         lightOverlay.add(display);
         SceneUtil.setCameraTarget(this,getEntityById("core"));
         var emitter2D:Emitter2D = new Emitter2D();
         emitter2D.counter = new Blast(1);
         emitter2D.addInitializer(new ImageClass(Ring,[10,12,16777215],true,1));
         emitter2D.addInitializer(new Position(new EllipseZone(new Point(0,0),0,0)));
         emitter2D.addInitializer(new Lifetime(0.25));
         emitter2D.addAction(new ScaleImage(0.1,40));
         emitter2D.addAction(new Age());
         emitter2D.addAction(new Move());
         EmitterCreator.create(this,_hitContainer,emitter2D,275,550,null,"pulseEmitter");
         var tween:Tween = new Tween();
         tween.to(display,2,{
            "alpha":1,
            "onComplete":explosionEnsues,
            "onCompleteParams":[lightOverlay]
         });
         lightOverlay.add(tween);
         AudioUtils.stop(this,"effects/electric_buzz_02a-02b.mp3");
         AudioUtils.play(this,"effects/explosion_03.mp3",2);
         cameraShake();
      }
      
      private function cameraShake(on:Boolean = true) : void
      {
         var cameraEntity:Entity = null;
         var waveMotion:WaveMotion = null;
         var waveMotionData:WaveMotionData = null;
         var spatialAddition:SpatialAddition = null;
         if(PerformanceUtils.qualityLevel > 60)
         {
            cameraEntity = getEntityById("camera");
            if(on)
            {
               waveMotion = new WaveMotion();
               waveMotionData = new WaveMotionData();
               waveMotionData.property = "y";
               waveMotionData.magnitude = 3;
               waveMotionData.rate = 0.5;
               waveMotionData.radians = 0;
               waveMotion.data.push(waveMotionData);
               cameraEntity.add(waveMotion);
               cameraEntity.add(new SpatialAddition());
            }
            else
            {
               cameraEntity.remove(WaveMotion);
               spatialAddition = cameraEntity.get(SpatialAddition);
               spatialAddition.y = 0;
            }
         }
      }
      
      private function explosionEnsues(lightOverlay:Entity) : void
      {
         var display:Display = getEntityById("after").get(Display);
         display.visible = true;
         Sleep(getEntityById("after").get(Sleep)).sleeping = false;
         SceneUtil.setCameraPoint(this,0,0);
         var entities:Vector.<Entity> = new <Entity>[getEntityById("core"),getEntityById("wires"),getEntityById("core_laser0"),getEntityById("core_laser1"),getEntityById("core_laser2"),getEntityById("core_laser3"),getEntityById("foreground"),getEntityById("henchbot1"),getEntityById("henchbot2"),getEntityById("meowbot"),getEntityById("tab_blocker1"),getEntityById("tab_blocker2"),getEntityById("tab_blocker3"),getEntityById("core_wires_back"),getEntityById("core_wires_front"),getEntityById("tab1"),getEntityById("tab2"),getEntityById("tab3"),getEntityById("shatterEmitter"),getEntityById("force_shield"),getEntityById("force_field"),getEntityById("throne"),getEntityById("pulseEmitter")];
         for each(var entity:Entity in entities)
         {
            removeEntity(entity);
         }
         display = lightOverlay.get(Display);
         var tween:Tween = lightOverlay.get(Tween);
         tween.to(display,2.5,{
            "alpha":0,
            "ease":Quadratic.easeOut,
            "onComplete":endExplosion
         });
         _hitContainer.removeChild(_hitContainer["throne_cover"]);
         display = getEntityById("omegon").get(Display);
         display.alpha = 0;
      }
      
      private function endExplosion() : void
      {
         var display:Display = player.get(Display);
         display.alpha = 1;
         cameraShake(false);
         var lightOverlayEntity:Entity = getEntityById("lightOverlay");
         lightOverlayEntity.remove(Display);
         var lightOverlay:Sprite = new Sprite();
         lightOverlay.mouseEnabled = false;
         lightOverlay.mouseChildren = false;
         lightOverlay.graphics.clear();
         lightOverlay.graphics.beginFill(16777215,1);
         lightOverlay.graphics.drawRect(0,0,super.shellApi.viewportWidth,super.shellApi.viewportHeight);
         overlayContainer.addChild(lightOverlay);
         display = new Display(lightOverlay);
         display.isStatic = true;
         display.alpha = 0;
         lightOverlayEntity.add(display);
         var spatial:Spatial = player.get(Spatial);
         spatial.x = 1120;
         spatial.y = 720;
         CharUtils.followPath(player,new <Point>[new Point(950,511),new Point(670,300)],moveToThrone,true);
      }
      
      private function moveToThrone(player:Entity) : void
      {
         var motionControl:CharacterMotionControl = player.get(CharacterMotionControl);
         motionControl.runSpeed = 100;
         CharUtils.moveToTarget(player,450,330,true,mockOmegon);
      }
      
      private function mockOmegon(player:Entity) : void
      {
         var dialog:Dialog = player.get(Dialog);
         dialog.sayById("banished_omegon");
         dialog.complete.addOnce(proudMoment);
      }
      
      private function proudMoment(dialogData:DialogData) : void
      {
         CharUtils.setAnim(player,Proud);
         var timeline:Timeline = player.get(Timeline);
         timeline.handleLabel("ending",foolishChild);
      }
      
      private function foolishChild() : void
      {
         AudioUtils.play(this,"effects/robotic_evil_laugh_male_01.mp3");
         var omegon:Entity = getEntityById("omegon");
         var spatial:Spatial = omegon.get(Spatial);
         var dialog:Dialog = omegon.get(Dialog);
         var portalSpatial:Spatial = _portalGroup.portal.get(Spatial);
         spatial.x = portalSpatial.x;
         spatial.y = portalSpatial.y;
         dialog.sayById("foolish_child");
         dialog.balloonPath = "ui/elements/wordBalloonRadio.swf";
         dialog.complete.addOnce(openPortal);
         CharUtils.setAnim(player,Tremble);
      }
      
      private function openPortal(dialogData:DialogData) : void
      {
         cameraShake();
         var dialog:Dialog = getEntityById("omegon").get(Dialog);
         dialog.sayById("my_power");
         dialog.complete.addOnce(noMoreGames);
         AudioUtils.stop(this,"music/wormhole_no_strings");
         AudioUtils.play(this,"music/ancient_power_awakens.mp3",1,true);
      }
      
      private function noMoreGames(dialogData:DialogData) : void
      {
         cameraShake(false);
         _portalGroup.portalTransitionIn(startPull,portalClosed,"weapons_powered_up");
      }
      
      private function startPull(... args) : void
      {
         CharUtils.setAnim(player,Grief);
         var display:Display = player.get(Display);
         display.alpha = 0;
         var wrapper:BitmapWrapper = super.convertToBitmapSprite(display.displayObject);
         var tween:Tween = new Tween();
         var spatial:Spatial = player.get(Spatial);
         wrapper.sprite.x = spatial.x;
         wrapper.sprite.y = spatial.y;
         var copy:Entity = EntityUtils.createMovingEntity(this,wrapper.sprite,display.container);
         copy.add(new Id("playerCopy"));
         spatial = copy.get(Spatial);
         tween.to(spatial,2,{
            "scaleX":spatial.scaleX * 0.5,
            "scaleY":spatial.scaleY * 0.5
         });
         spatial = _portalGroup.portal.get(Spatial);
         copy.add(new InwardSpiralComponent(new Point(spatial.x,spatial.y),teleportCharacter)).add(tween);
      }
      
      private function teleportCharacter(character:Entity) : void
      {
         var display:Display = character.get(Display);
         var tween:Tween = new Tween();
         character.remove(InwardSpiralComponent);
         tween.to(display,0.4,{
            "alpha":0,
            "onComplete":playerThroughPortal
         });
         character.add(tween);
      }
      
      private function playerThroughPortal(... args) : void
      {
         shellApi.completeEvent("weapons_powered_up");
      }
      
      private function portalClosed() : void
      {
         shellApi.loadScene(Portal);
      }
   }
}

