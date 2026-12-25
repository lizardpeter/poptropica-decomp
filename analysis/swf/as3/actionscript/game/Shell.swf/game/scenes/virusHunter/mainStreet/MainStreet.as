package game.scenes.virusHunter.mainStreet
{
   import ash.core.Entity;
   import com.greensock.easing.Quad;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.systems.CameraSystem;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.geom.Point;
   import game.components.entity.Dialog;
   import game.components.entity.Sleep;
   import game.components.entity.character.animation.AnimationControl;
   import game.components.hit.Climb;
   import game.components.hit.Zone;
   import game.components.motion.MotionControl;
   import game.components.motion.Navigation;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.Timeline;
   import game.components.timeline.TimelineClip;
   import game.creators.entity.EmitterCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.data.animation.entity.character.Drink;
   import game.data.animation.entity.character.Place;
   import game.data.animation.entity.character.Sleep;
   import game.data.animation.entity.character.Stand;
   import game.data.animation.entity.character.Stomp;
   import game.data.animation.entity.character.Think;
   import game.data.animation.entity.character.Throw;
   import game.data.scene.characterDialog.DialogData;
   import game.particles.emitter.BlowingLeaves;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.virusHunter.VirusHunterEvents;
   import game.scenes.virusHunter.backRoom.BlueprintPopup;
   import game.scenes.virusHunter.bloodStream.BloodStream;
   import game.scenes.virusHunter.day2Mouth.Day2Mouth;
   import game.systems.actionChain.ActionChain;
   import game.systems.actionChain.ActionCommand;
   import game.systems.actionChain.actions.AnimationAction;
   import game.systems.actionChain.actions.CallFunctionAction;
   import game.systems.actionChain.actions.MoveAction;
   import game.systems.actionChain.actions.TalkAction;
   import game.systems.actionChain.actions.WaitAction;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.MotionUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   import game.util.Utils;
   import org.flintparticles.twoD.zones.LineZone;
   import org.flintparticles.twoD.zones.RectangleZone;
   
   public class MainStreet extends PlatformerGameScene
   {
      
      private var _leavesEntity:Entity;
      
      private var _youngPerson:Entity;
      
      private var _citizen2:Entity;
      
      private var _notesEntity:Entity;
      
      private var _radioDialog:MovieClip;
      
      private var _notesEmitter:NotesParticleEffect;
      
      private var _radio:MovieClip;
      
      private var actionChain:ActionChain;
      
      private var action:ActionCommand;
      
      private var _hookHintZoneEntity:Entity;
      
      private var _bertShell:Entity;
      
      private var _ropeEntity:Entity;
      
      private var _ropeHit:Entity;
      
      private var _animationsLayer:Entity;
      
      private var _animationsContainer:DisplayObjectContainer;
      
      private var _bertZoneEntity:Entity;
      
      private var _inBertZone:Boolean = false;
      
      private var virusEvents:VirusHunterEvents;
      
      private var _shreddedDocumentsPopup:BlueprintPopup;
      
      private var _vanEntity:Entity;
      
      private var _vanWheel1Entity:Entity;
      
      private var _vanWheel2Entity:Entity;
      
      private var _manWithShades:Entity;
      
      private var camera:CameraSystem;
      
      private var savedCameraRate:Number;
      
      private var radioSoundEntity:Entity;
      
      private var radioAudio:Audio;
      
      private var girl:Entity;
      
      private var dog:Entity;
      
      public function MainStreet()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/virusHunter/mainStreet/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         var ropeTimeline:Timeline = null;
         var hookHintZone:Zone = null;
         var i:int = 0;
         var bird:Entity = null;
         var timeline:Timeline = null;
         super.loaded();
         virusEvents = super.events as VirusHunterEvents;
         super.shellApi.eventTriggered.add(handleEventTriggered);
         _youngPerson = super.getEntityById("youngPerson");
         _bertShell = super.getEntityById("bertShell");
         _manWithShades = super.getEntityById("manWithShades");
         _citizen2 = super.getEntityById("citizen2");
         _animationsLayer = super.getEntityById("interactive2");
         _animationsContainer = Display(_animationsLayer.get(Display)).displayObject;
         _radioDialog = MovieClip(super._hitContainer).radioDialog;
         super.convertToBitmap(_radioDialog.art);
         _radioDialog.visible = false;
         _radioDialog.scaleX = _radioDialog.scaleY = 0;
         _radioDialog.t = 0;
         _radioDialog.startY = _radioDialog.y;
         _radio = MovieClip(super._hitContainer).radio;
         super.convertToBitmap(_radio.art);
         _radio.t = 0;
         _radio.startY = _radio.y;
         super._hitContainer.addEventListener("enterFrame",moveRadio);
         var emitter:BlowingLeaves = new BlowingLeaves();
         _leavesEntity = EmitterCreator.create(this,super._hitContainer,emitter,0,0);
         emitter.init(new LineZone(new Point(0,super.sceneData.cameraLimits.bottom / 2),new Point(0,super.sceneData.cameraLimits.bottom)),new Point(300,50),new RectangleZone(super.sceneData.cameraLimits.left,super.sceneData.cameraLimits.top,super.sceneData.cameraLimits.right,super.sceneData.cameraLimits.bottom));
         _notesEmitter = new NotesParticleEffect();
         _notesEntity = EmitterCreator.create(this,super._hitContainer,_notesEmitter,_radio.x + 30,_radio.y - 30);
         _notesEmitter.init();
         var sceneInteraction:SceneInteraction = _youngPerson.get(SceneInteraction);
         sceneInteraction.reached.removeAll();
         sceneInteraction.reached.add(reachedYoungPerson);
         var ropeClip:MovieClip = MovieClip(_animationsContainer).rope;
         if(super.shellApi.checkEvent("entered_joe"))
         {
            if(!super.shellApi.checkHasItem("medalVirusHunter"))
            {
               super.shellApi.loadScene(BloodStream,0,0,null,0,0);
            }
            else if(this.shellApi.checkEvent("entered_dog") && !this.shellApi.checkEvent("worm_boss_defeated"))
            {
               this.shellApi.loadScene(Day2Mouth);
            }
         }
         if(super.shellApi.checkEvent("used_resistance_band"))
         {
            ropeClip.gotoAndStop(ropeClip.totalFrames);
         }
         else
         {
            _ropeEntity = TimelineUtils.convertClip(ropeClip,this);
            TimelineClip(_ropeEntity.get(TimelineClip)).mc.visible = false;
            _ropeHit = super.getEntityById("climb2");
            _ropeHit.remove(Climb);
            ropeTimeline = _ropeEntity.get(Timeline);
            ropeTimeline.handleLabel("land",playSnagHookSound);
            _hookHintZoneEntity = super.getEntityById("hookHintZone");
            hookHintZone = _hookHintZoneEntity.get(Zone);
            hookHintZone.pointHit = true;
            hookHintZone.entered.addOnce(doHookHint);
         }
         if(super.shellApi.checkEvent("saw_van_on_main"))
         {
            removeVan();
         }
         else
         {
            setVan();
         }
         _bertZoneEntity = super.getEntityById("bertZone");
         var bertZone:Zone = _bertZoneEntity.get(Zone);
         if(!super.shellApi.checkEvent("talked_to_bert"))
         {
            bertZone.entered.addOnce(showBertTalkingOnRadio);
         }
         bertZone.entered.add(enterBertZone);
         bertZone.exitted.add(exitBertZone);
         for(i = 1; i <= 1; )
         {
            bird = EntityUtils.createSpatialEntity(this,_animationsContainer["bird" + i]);
            TimelineUtils.convertClip(_animationsContainer["bird" + i],this,bird);
            timeline = bird.get(Timeline);
            timeline.handleLabel("chirp",Command.create(birdChirp,bird),false);
            bird.add(new Id("bird" + i));
            bird.add(new Audio());
            bird.add(new AudioRange(900));
            i++;
         }
         TimelineUtils.convertClip(MovieClip(_animationsContainer).bird2,this);
         radioSoundEntity = new Entity();
         radioAudio = new Audio();
         radioAudio.play("music/Techno_Jam_Filtered.mp3",true,["position","effects"]);
         radioSoundEntity.add(radioAudio);
         radioSoundEntity.add(new Spatial(1350,1440));
         radioSoundEntity.add(new AudioRange(600,0,1,Quad.easeIn));
         radioSoundEntity.add(new Id("soundSource"));
         super.addEntity(radioSoundEntity);
         this.setupBertRadio();
         this.setupDay2();
      }
      
      private function setupBertRadio() : void
      {
         var radio:Entity = new Entity();
         this.addEntity(radio);
         var audio:Audio = new Audio();
         radio.add(audio);
         audio.play("effects/pirate_radio_chatter_01.mp3",true,["effects","position"]);
         radio.add(new Spatial(485,360));
         radio.add(new AudioRange(600,0,0.5,Quad.easeIn));
      }
      
      private function birdChirp(bird:Entity) : void
      {
         var audio:Audio = bird.get(Audio);
         audio.play("effects/bird_chirp_single_01.mp3",false,["effects","position"]);
      }
      
      private function dogBark(player:Entity, dog:Entity) : void
      {
         var audio:Audio = dog.get(Audio);
         audio.play("effects/dog_bark_01.mp3",false,["effects","position"]);
      }
      
      private function setupDay2() : void
      {
         var sleep:game.components.entity.Sleep = null;
         var interaction:SceneInteraction = null;
         var spatial:Spatial = null;
         var lange:Entity = null;
         if(!this.shellApi.checkHasItem("medalVirusHunter"))
         {
            return;
         }
         this.girl = this.getEntityById("girl");
         this.dog = this.getEntityById("dog");
         if(this.shellApi.checkEvent("dog_in_main_street"))
         {
            sleep = this.dog.get(game.components.entity.Sleep);
            sleep.sleeping = false;
            sleep.ignoreOffscreenSleep = true;
            this.dog.add(new Audio());
            this.dog.add(new AudioRange(900));
            ToolTipCreator.addToEntity(this.dog);
            interaction = this.dog.get(SceneInteraction);
            interaction.triggered.add(dogBark);
            if(!this.shellApi.checkEvent("girl_in_main_street"))
            {
               this.dog.get(Spatial).x = 1700;
               CharUtils.setAnim(this.dog,game.data.animation.entity.character.Sleep);
               Display(this.dog.get(Display)).moveToFront();
               interaction.reached.add(handleDogRun);
            }
            else
            {
               lange = this.getEntityById("dr_lange");
               spatial = this.dog.get(Spatial);
               spatial.x = 2410;
               ToolTipCreator.addToEntity(this.dog);
               if(!this.shellApi.checkEvent("exited_dog"))
               {
                  SceneUtil.lockInput(this);
                  CharUtils.setDirection(this.player,false);
                  spatial = this.player.get(Spatial);
                  spatial.x = 2500;
                  spatial.y = 1440;
                  sleep = this.girl.get(game.components.entity.Sleep);
                  sleep.sleeping = false;
                  sleep.ignoreOffscreenSleep = true;
                  sleep = lange.get(game.components.entity.Sleep);
                  sleep.sleeping = false;
                  sleep.ignoreOffscreenSleep = true;
                  Dialog(girl.get(Dialog)).sayById("thank_you");
               }
            }
         }
      }
      
      private function handleDogRun(player:Entity, dog:Entity) : void
      {
         Dialog(player.get(Dialog)).sayById("frenzied");
         CharUtils.stateDrivenOn(dog);
         var x:Number = Utils.randNumInRange(this.sceneData.cameraLimits.left + 100,this.sceneData.cameraLimits.right - 100);
         CharUtils.followPath(dog,new <Point>[new Point(x,dog.get(Spatial).y)],handleDogRunPath);
      }
      
      private function handleDogRunPath(dog:Entity) : void
      {
         CharUtils.setAnim(dog,game.data.animation.entity.character.Sleep);
      }
      
      private function handleFalafelPlace() : void
      {
         if(!this.dog)
         {
            return;
         }
         CharUtils.stateDrivenOn(dog);
         var spatial:Spatial = this.dog.get(Spatial);
         var clip:MovieClip = this._hitContainer["falafel"];
         clip.x = this.player.get(Spatial).x;
         clip.y = 1440;
         this._hitContainer.setChildIndex(clip,this._hitContainer.numChildren - 1);
         var x:Number = clip.x;
         if(x > spatial.x)
         {
            x -= 35;
         }
         else
         {
            x += 35;
         }
         CharUtils.followPath(this.dog,new <Point>[new Point(x,clip.y)],handleDogEating,true,false);
      }
      
      private function handleDogEating(dog:Entity) : void
      {
         CharUtils.setAnim(dog,Drink);
         var dialog:Dialog = this.player.get(Dialog);
         dialog.sayById("stay");
         dialog.complete.addOnce(loadMouth);
      }
      
      private function loadMouth(data:DialogData) : void
      {
         this.shellApi.completeEvent("entered_dog");
         this.shellApi.loadScene(Day2Mouth,290,1160);
      }
      
      private function handleEventTriggered(event:String, save:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var timeline:Timeline = null;
         trace(event);
         if(event == "useResistanceBand")
         {
            if(!super.shellApi.checkEvent("used_resistance_band") && Math.abs(Spatial(super.player.get(Spatial)).x - Spatial(_hookHintZoneEntity.get(Spatial)).x) < 70 && Math.abs(Spatial(super.player.get(Spatial)).y - (Spatial(_hookHintZoneEntity.get(Spatial)).y - 40)) < 50)
            {
               useResistanceBand();
            }
            else
            {
               Dialog(super.player.get(Dialog)).sayById("cantUseResistanceBand");
            }
         }
         else if(event == "useShreddedDocuments")
         {
            if(_inBertZone)
            {
               useShreddedDocuments();
            }
            else
            {
               Dialog(super.player.get(Dialog)).sayById("cantUseShreddedDocuments");
            }
         }
         else if(event == "openShreddedDocumentsPopup")
         {
            openShreddedDocumentsPopup();
         }
         else if(event == "talkToBert")
         {
            super.shellApi.completeEvent("talked_to_bert");
         }
         else if(event == "finishRadioTalk")
         {
            finishRadioTalk();
         }
         else if(event == "gotItem_pdcIdBadge")
         {
            SceneUtil.lockInput(this,false);
         }
         else if(event == "takeCloserLook")
         {
            reopenShreds();
         }
         else if(event == "useFalafel")
         {
            CharUtils.setAnim(this.player,Place);
            timeline = this.player.get(Timeline);
            timeline.handleLabel("trigger",handleFalafelPlace);
         }
         else if(event == "exited_dog")
         {
            this.shellApi.getItem("flyingAce",null,true);
            SceneUtil.lockInput(this,false);
         }
      }
      
      private function playSnagHookSound() : void
      {
         super.shellApi.triggerEvent("playSnagSound");
      }
      
      private function removeVan() : void
      {
         super.removeEntity(_manWithShades);
         MovieClip(super._hitContainer).van.visible = false;
      }
      
      private function setVan() : void
      {
         MotionUtils.zeroMotion(super.player,"x");
         CharUtils.lockControls(super.player,true,true);
         SceneUtil.lockInput(this,true);
         SceneUtil.addTimedEvent(this,new TimedEvent(2,1,panToVan));
         game.components.entity.Sleep(_manWithShades.get(game.components.entity.Sleep)).ignoreOffscreenSleep = true;
         game.components.entity.Sleep(_manWithShades.get(game.components.entity.Sleep)).sleeping = false;
         CharUtils.stateDrivenOff(_manWithShades,99999);
         SceneInteraction(_manWithShades.get(SceneInteraction)).offsetY = 100;
         CharUtils.setDirection(_manWithShades,true);
         var vanClip:MovieClip = MovieClip(super._hitContainer).van;
         _vanEntity = EntityUtils.createMovingEntity(this,vanClip,super._hitContainer);
         var vanWheel1Clip:MovieClip = vanClip.wheel1;
         _vanWheel1Entity = EntityUtils.createMovingEntity(this,vanWheel1Clip,vanClip);
         var vanWheel2Clip:MovieClip = vanClip.wheel2;
         _vanWheel2Entity = EntityUtils.createMovingEntity(this,vanWheel2Clip,vanClip);
         super._hitContainer.setChildIndex(_vanEntity.get(Display).displayObject,0);
         super._hitContainer.setChildIndex(_manWithShades.get(Display).displayObject,0);
         super._hitContainer.setChildIndex(_radio,0);
      }
      
      private function panToVan() : void
      {
         camera = this.getSystem(CameraSystem) as CameraSystem;
         camera.jumpToTarget = false;
         savedCameraRate = camera.rate;
         camera.rate = 0.05;
         camera.target = _manWithShades.get(Spatial);
         vanLeaves();
      }
      
      private function vanLeaves() : void
      {
         _manWithShades.remove(AnimationControl);
         _manWithShades.remove(MotionControl);
         _manWithShades.remove(Navigation);
         _manWithShades.add(new Motion());
         Motion(_manWithShades.get(Motion)).velocity = new Point(600,0);
         Motion(_vanEntity.get(Motion)).velocity = new Point(600,0);
         Motion(_vanWheel1Entity.get(Motion)).rotationVelocity = -600;
         Motion(_vanWheel2Entity.get(Motion)).rotationVelocity = -600;
         SceneUtil.addTimedEvent(this,new TimedEvent(2.1,1,finishVanLeaves));
         super.shellApi.triggerEvent("playVanSound");
      }
      
      private function finishVanLeaves() : void
      {
         super.shellApi.completeEvent("saw_van_on_main");
         camera.rate = savedCameraRate;
         camera.target = super.player.get(Spatial);
         SceneUtil.lockInput(this,false);
         CharUtils.lockControls(super.player,false,false);
         Dialog(_citizen2.get(Dialog)).sayById("walkingHere");
         CharUtils.setAnim(_citizen2,Stomp);
         CharUtils.setDirection(_citizen2,false);
         SceneUtil.addTimedEvent(this,new TimedEvent(1,1,removeVan));
      }
      
      private function initRadioDialog() : void
      {
         _radioDialog.visible = true;
         _radioDialog.addEventListener("enterFrame",moveRadioDialog);
         _notesEmitter.stop();
         radioAudio.stop("music/Techno_Jam_Filtered.mp3");
         CharUtils.setDirection(_youngPerson,true);
      }
      
      private function moveRadioDialog(e:Event) : void
      {
         _radioDialog.scaleX = _radioDialog.scaleY += (1 - _radioDialog.scaleX) / 8;
         _radioDialog.t += 0.05;
         _radioDialog.y = _radioDialog.startY + 3 * Math.sin(_radioDialog.t);
      }
      
      private function moveRadio(e:Event) : void
      {
         _radio.t += 0.2;
         _radio.y = _radio.startY + 4 * Math.sin(_radio.t);
         if(_radio.y > _radio.startY)
         {
            _radio.y = _radio.startY;
         }
      }
      
      private function endRadioDialog() : void
      {
         _radioDialog.visible = false;
         _radioDialog.removeEventListener("enterFrame",moveRadioDialog);
         _notesEmitter.start();
         radioAudio.play("music/Techno_Jam_Filtered.mp3",true,"position");
         CharUtils.setDirection(_youngPerson,false);
      }
      
      private function reachedYoungPerson(player:Entity, npc:Entity) : void
      {
         CharUtils.setAnim(_youngPerson,Stand);
         actionChain = new ActionChain(this);
         actionChain.lockInput = true;
         actionChain.addAction(new CallFunctionAction(initRadioDialog));
         actionChain.addAction(new WaitAction(6));
         actionChain.addAction(new TalkAction(_youngPerson,"statement1"));
         actionChain.addAction(new WaitAction(1));
         actionChain.addAction(new CallFunctionAction(endRadioDialog));
         actionChain.addAction(new WaitAction(1));
         actionChain.addAction(new TalkAction(_youngPerson,"statement2"));
         actionChain.execute();
      }
      
      private function doHookHint(hitId:String, entityId:String) : void
      {
         MotionUtils.zeroMotion(super.player,"x");
         CharUtils.lockControls(super.player,true,true);
         actionChain = new ActionChain(this);
         actionChain.lockInput = true;
         actionChain.addAction(new WaitAction(0.5));
         actionChain.addAction(new AnimationAction(super.player,Think,"",60));
         actionChain.addAction(new TalkAction(super.player,"hookOutOfReach"));
         actionChain.addAction(new CallFunctionAction(restoreControl));
         actionChain.execute();
      }
      
      private function restoreControl() : void
      {
         CharUtils.lockControls(super.player,false,false);
         MotionUtils.zeroMotion(super.player);
      }
      
      private function useResistanceBand() : void
      {
         actionChain = new ActionChain(this);
         actionChain.lockInput = true;
         actionChain.addAction(new MoveAction(super.player,MovieClip(_animationsContainer).rope));
         actionChain.addAction(new WaitAction(0.2));
         actionChain.addAction(new AnimationAction(super.player,Throw,"",15));
         actionChain.addAction(new CallFunctionAction(showRopeAnimation));
         actionChain.addAction(new WaitAction(0.6));
         actionChain.execute();
      }
      
      private function showRopeAnimation() : void
      {
         CharUtils.setDirection(super.player,false);
         TimelineClip(_ropeEntity.get(TimelineClip)).mc.visible = true;
         Timeline(_ropeEntity.get(Timeline)).playing = true;
         _ropeHit.add(new Climb());
         super.shellApi.removeItem("resistanceBand");
         super.shellApi.completeEvent("used_resistance_band");
         super.shellApi.triggerEvent("playWhooshSound");
      }
      
      private function enterBertZone(hitId:String, entityId:String) : void
      {
         _inBertZone = true;
      }
      
      private function exitBertZone(hitId:String, entityId:String) : void
      {
         _inBertZone = false;
      }
      
      private function showBertTalkingOnRadio(hitId:String, entityId:String) : void
      {
         SceneUtil.lockInput(this,true);
         SceneUtil.setCameraTarget(this,_bertShell);
         CharUtils.lockControls(super.player,true,true);
         Dialog(_bertShell.get(Dialog)).sayById("radioTalk");
      }
      
      private function finishRadioTalk() : void
      {
         SceneUtil.lockInput(this,false);
         SceneUtil.setCameraTarget(this,player);
         CharUtils.lockControls(super.player,false,false);
      }
      
      private function useShreddedDocuments() : void
      {
         var interaction:Interaction = _bertShell.get(Interaction);
         interaction.click.dispatch(_bertShell);
      }
      
      private function walkToBert(player:Entity, npc:Entity) : void
      {
      }
      
      private function openShreddedDocumentsPopup() : void
      {
         _shreddedDocumentsPopup = super.addChildGroup(new BlueprintPopup(super.overlayContainer)) as BlueprintPopup;
         _shreddedDocumentsPopup.id = "blueprintPopup";
         _shreddedDocumentsPopup.bpFound.addOnce(assembledShreds);
      }
      
      private function assembledShreds() : void
      {
         _shreddedDocumentsPopup.hide(true);
         super.unpause();
         Dialog(_bertShell.get(Dialog)).sayById("assembledShreds");
         SceneUtil.lockInput(this,true);
      }
      
      private function reopenShreds() : void
      {
         _shreddedDocumentsPopup.hide(false);
         super.pause();
         _shreddedDocumentsPopup.unpause();
         SceneUtil.lockInput(this,false);
         _shreddedDocumentsPopup.popupRemoved.addOnce(finishedShreds);
      }
      
      private function finishedShreds() : void
      {
         super.shellApi.triggerEvent("assembled_shreds",true);
         Dialog(_bertShell.get(Dialog)).sayCurrent();
         SceneUtil.lockInput(this,true);
      }
   }
}

