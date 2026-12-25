package game.scenes.con1.alley
{
   import ash.core.Entity;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Camera;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.components.Tween;
   import engine.creators.InteractionCreator;
   import fl.motion.easing.Quadratic;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.components.animation.FSMControl;
   import game.components.animation.FSMMaster;
   import game.components.entity.AlertSound;
   import game.components.entity.Dialog;
   import game.components.entity.Sleep;
   import game.components.entity.character.CharacterMotionControl;
   import game.components.hit.Bounce;
   import game.components.hit.EntityIdList;
   import game.components.motion.Destination;
   import game.components.motion.TargetSpatial;
   import game.components.motion.Threshold;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.Timeline;
   import game.creators.entity.BitmapTimelineCreator;
   import game.creators.entity.EmitterCreator;
   import game.creators.scene.HitCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.data.animation.entity.character.Dizzy;
   import game.data.animation.entity.character.Guitar;
   import game.data.animation.entity.character.SledgeHammer;
   import game.data.animation.entity.character.Soar;
   import game.data.animation.entity.character.Stand;
   import game.data.animation.entity.character.Think;
   import game.data.scene.characterDialog.DialogData;
   import game.scenes.carrot.vent.VentDust;
   import game.scenes.con1.shared.Poptropicon1Scene;
   import game.systems.entity.AlertSoundSystem;
   import game.systems.motion.FollowTargetSystem;
   import game.systems.motion.ThresholdSystem;
   import game.ui.popup.IslandEndingPopup;
   import game.ui.showItem.ShowItem;
   import game.util.BitmapUtils;
   import game.util.CharUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.MotionUtils;
   import game.util.PerformanceUtils;
   import game.util.PlatformUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   import org.flintparticles.common.actions.Age;
   import org.flintparticles.common.counters.Blast;
   import org.flintparticles.common.initializers.BitmapImage;
   import org.flintparticles.common.initializers.Lifetime;
   import org.flintparticles.twoD.actions.Accelerate;
   import org.flintparticles.twoD.actions.Move;
   import org.flintparticles.twoD.actions.RotateToDirection;
   import org.flintparticles.twoD.emitters.Emitter2D;
   import org.flintparticles.twoD.initializers.Velocity;
   import org.flintparticles.twoD.zones.DiscZone;
   
   public class Alley extends Poptropicon1Scene
   {
      
      private var completionsUpdated:Boolean;
      
      private var endingPopupWaiting:Boolean;
      
      private const BOUNCER:String = "bouncer";
      
      private const MJOLNIR:String = "poptropicon_mjolnir";
      
      private const THOR:String = "poptropicon_thor";
      
      private const RANDOM:String = "random";
      
      private const CLICK:String = "click";
      
      private const CRANK_SPEED:Number = 1.1;
      
      private var _locked:Boolean = false;
      
      private var _currentRatchet:Number = 0;
      
      private var _alertSystem:AlertSoundSystem;
      
      private var _bitmapQuality:Number = 1;
      
      private var _catapultNest:Entity;
      
      private var _lever:Entity;
      
      private var _tossBar:Entity;
      
      private var _shardEmitter:Vector.<Emitter2D>;
      
      private var _barRotation:Vector.<Number>;
      
      private var _platformOrientation:Vector.<Object>;
      
      public function Alley()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/con1/alley/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         var npc:Entity = null;
         _bitmapQuality = PerformanceUtils.qualityLevel < 40 ? 0.5 : 1;
         _alertSystem = new AlertSoundSystem();
         var npcs:Array = new Array(getEntityById("guard1"),getEntityById("guard2"),getEntityById("bouncer"));
         if(!shellApi.checkEvent("bouncer_out"))
         {
            _alertSystem.triggered.add(getOff);
            getEntityById("wood").add(new AlertSound());
            getEntityById("tires").add(new AlertSound());
         }
         else
         {
            npcs.pop();
            _alertSystem.triggered.add(crankCatapult);
         }
         addSystem(_alertSystem);
         addSystem(new FollowTargetSystem());
         addSystem(new ThresholdSystem());
         super.loaded();
         for each(npc in npcs)
         {
            tweekDialogs(npc);
         }
         var cameraEntity:Entity = getEntityById("camera");
         var camera:Camera = cameraEntity.get(Camera);
         addAllDust();
         setupCatapult();
      }
      
      override public function handleEventTrigger(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         var bouncer:Entity = null;
         var dialog:Dialog = null;
         var camera:Camera = null;
         var cameraEntity:Entity = null;
         var cameraTarget:TargetSpatial = null;
         var timeline:Timeline = null;
         var hero:Entity = null;
         var spatial:Spatial = null;
         var bouncerSpatial:Spatial = null;
         switch(event)
         {
            case "panic":
               hero = getEntityById("hero");
               CharUtils.setDirection(hero,false);
               break;
            case "behold_mjolnir":
               spatial = player.get(Spatial);
               bouncer = getEntityById("bouncer");
               if(bouncer)
               {
                  bouncerSpatial = bouncer.get(Spatial);
                  if(spatial.x > bouncerSpatial.x - 150 && spatial.x < bouncerSpatial.x + 150 && spatial.y > 1700 && !dressedLikeThor())
                  {
                     SceneUtil.lockInput(this,true);
                     dialog = bouncer.get(Dialog);
                     dialog.sayById("showMjolnir");
                  }
               }
               break;
            case "dat_catapult":
               bouncer = getEntityById("bouncer");
               CharUtils.setDirection(bouncer,true);
               cameraEntity = super.getEntityById("camera");
               camera = cameraEntity.get(Camera);
               cameraTarget = cameraEntity.get(TargetSpatial);
               cameraTarget.target = getEntityById("catapult").get(Spatial);
               camera.rate = 0.05;
               dialog = bouncer.get(Dialog);
               dialog.faceSpeaker = false;
               dialog.sayById("catapult");
               break;
            case "inquire_further":
               bouncer = getEntityById("bouncer");
               cameraEntity = super.getEntityById("camera");
               cameraTarget = cameraEntity.get(TargetSpatial);
               cameraTarget.target = player.get(Spatial);
               dialog = bouncer.get(Dialog);
               dialog.faceSpeaker = true;
               dialog = player.get(Dialog);
               dialog.sayById("inquireFurther");
               break;
            case "flash_hammer":
               flashHammer();
               break;
            case "regain_control":
               SceneUtil.lockInput(this,false);
               cameraEntity = super.getEntityById("camera");
               camera = cameraEntity.get(Camera);
               camera.rate = 0.2;
               regainControl();
               break;
            case "thor_almighty":
               bouncer = getEntityById("bouncer");
               CharUtils.setAnim(bouncer,Dizzy);
               timeline = bouncer.get(Timeline);
               timeline.handleLabel("ending",isItTrue);
               break;
            case "bouncer_out":
               bouncer = getEntityById("bouncer");
               if(bouncer)
               {
                  CharUtils.setAnim(bouncer,Guitar);
                  timeline = bouncer.get(Timeline);
                  timeline.handleLabel("ending",exitSceneLeft);
               }
         }
         super.handleEventTrigger(event,makeCurrent,init,removeEvent);
      }
      
      private function removeBouncer(bouncer:Entity) : void
      {
         removeEntity(bouncer);
      }
      
      private function tweekDialogs(npc:Entity) : void
      {
         var sceneInteraction:SceneInteraction = npc.get(SceneInteraction);
         sceneInteraction.reached.removeAll();
         sceneInteraction.reached.add(talkToMe);
      }
      
      private function talkToMe(player:Entity, npc:Entity) : void
      {
         var dialog:Dialog = player.get(Dialog);
         var id:Id = npc.get(Id);
         if(id.id == "bouncer" && !dialog.speaking)
         {
            SceneUtil.lockInput(this);
            if(shellApi.checkEvent("gotItem_" + "mjolnir"))
            {
               if(dressedLikeThor())
               {
                  if(!SkinUtils.hasSkinValue(player,"item","poptropicon_mjolnir"))
                  {
                     SkinUtils.setSkinPart(player,"item","poptropicon_mjolnir");
                  }
                  dialog.sayById("iAmWhoAm");
               }
               else if(SkinUtils.hasSkinValue(player,"item","poptropicon_mjolnir"))
               {
                  flashHammer();
               }
               else
               {
                  dialog.sayById(id.id);
               }
            }
            else
            {
               dialog.sayById(id.id);
            }
         }
         else
         {
            dialog.sayById(id.id);
         }
      }
      
      private function getOff() : void
      {
         var bouncer:Entity = getEntityById("bouncer");
         var dialog:Dialog = bouncer.get(Dialog);
         dialog.sayById("getOff");
         dialog.complete.add(regainControl);
         var bouncerSpatial:Spatial = bouncer.get(Spatial);
         var destination:Destination = CharUtils.moveToTarget(player,bouncerSpatial.x - 100,bouncerSpatial.y,true,faceEachOther);
         destination.ignorePlatformTarget = true;
         var bounce:Entity = getEntityById("bounce");
         bounce.remove(Bounce);
      }
      
      private function faceEachOther(player:Entity) : void
      {
         CharUtils.setDirection(player,true);
         CharUtils.setDirection(getEntityById("bouncer"),false);
      }
      
      private function regainControl(dialogData:DialogData = null) : void
      {
         CharUtils.lockControls(player,false,false);
         var bounce:Entity = getEntityById("bounce");
         var bounceHit:Bounce = new Bounce();
         bounceHit.velocity = new Point(0,-1200);
         bounce.add(bounceHit);
      }
      
      private function dressedLikeThor() : Boolean
      {
         if(SkinUtils.hasSkinValue(player,"hair","poptropicon_thor") && SkinUtils.hasSkinValue(player,"marks","poptropicon_thor") && SkinUtils.hasSkinValue(player,"pack","poptropicon_thor") && SkinUtils.hasSkinValue(player,"overshirt","poptropicon_thor"))
         {
            return true;
         }
         return false;
      }
      
      private function flashHammer() : void
      {
         var timeline:Timeline = null;
         CharUtils.triggerSpecialAbility(player);
         if(dressedLikeThor())
         {
            timeline = player.get(Timeline);
            timeline.handleLabel("ending",hammerFlashHandler);
         }
      }
      
      private function hammerFlashHandler() : void
      {
         var dialog:Dialog = null;
         var bouncer:Entity = getEntityById("bouncer");
         if(bouncer)
         {
            CharUtils.setAnim(bouncer,Think,false,80);
            dialog = bouncer.get(Dialog);
            dialog.sayById("repost");
         }
      }
      
      private function isItTrue() : void
      {
         var bouncer:Entity = getEntityById("bouncer");
         CharUtils.setAnim(bouncer,Stand);
         var dialog:Dialog = bouncer.get(Dialog);
         dialog.sayById("cantBe");
      }
      
      private function exitSceneLeft() : void
      {
         getEntityById("wood").remove(AlertSound);
         getEntityById("tires").remove(AlertSound);
         _alertSystem.triggered.removeAll();
         _alertSystem.triggered.add(crankCatapult);
         var bouncer:Entity = getEntityById("bouncer");
         CharUtils.moveToTarget(bouncer,490,1790,true,removeBouncer);
         SceneUtil.lockInput(this,false);
         shellApi.completeEvent("bouncer_out");
      }
      
      private function addAllDust() : void
      {
         var number:uint = 0;
         var allDustData:Vector.<Object> = new Vector.<Object>();
         allDustData.push({
            "x":2250,
            "y":865,
            "bounds":new Rectangle(2200,570,100,300)
         });
         allDustData.push({
            "x":3290,
            "y":865,
            "bounds":new Rectangle(3240,570,100,300)
         });
         for(number = 0; number < allDustData.length; )
         {
            addDust(allDustData[number],number);
            number++;
         }
      }
      
      private function addDust(dustData:Object, number:int) : void
      {
         var dust:VentDust = new VentDust();
         var dustX:Number = dustData.bounds.x - 100;
         var dustY:Number = dustData.bounds.y - 160;
         dust.init(new Rectangle(dustX,dustY,dustX + 200,dustData.y + 10),2,4280304982,858876549);
         var entity:Entity = EmitterCreator.create(this,super._hitContainer,dust);
         var spatial:Spatial = entity.get(Spatial);
         spatial.x = dustData.x;
         spatial.y = dustData.y;
         var sleep:Sleep = new Sleep();
         sleep.zone = dustData.bounds;
         entity.add(sleep).add(new Id("vent" + number));
         _audioGroup.addAudioToEntity(entity);
         entity.add(new AudioRange(500,0,0.5));
         var audio:Audio = entity.get(Audio);
         audio.playCurrentAction("random");
      }
      
      private function setupCatapult() : void
      {
         var clip:MovieClip = null;
         var entity:Entity = null;
         var bitmapData:BitmapData = null;
         var offsetX:Number = NaN;
         var offsetY:Number = NaN;
         var shardEmitterEntity:Entity = null;
         var sceneInteraction:SceneInteraction = null;
         var creator:HitCreator = new HitCreator();
         clip = _hitContainer["catapult"];
         entity = EntityUtils.createSpatialEntity(this,clip);
         entity.add(new Id("catapult"));
         _audioGroup.addAudioToEntity(entity);
         if(!PlatformUtils.isDesktop)
         {
            DisplayUtils.bitmapDisplayComponent(entity,true,_bitmapQuality);
         }
         clip = _hitContainer["tossBar"];
         _tossBar = EntityUtils.createSpatialEntity(this,clip);
         _tossBar.add(new Id("tossBar")).add(new Tween());
         _audioGroup.addAudioToEntity(_tossBar);
         entity = EntityUtils.createSpatialEntity(this,clip["arm"]);
         entity.add(new Id("arm"));
         if(!PlatformUtils.isDesktop)
         {
            DisplayUtils.bitmapDisplayComponent(entity,true,_bitmapQuality);
         }
         _lever = EntityUtils.createSpatialEntity(this,clip["lever"]);
         _lever.add(new Id("lever")).add(new Tween());
         _audioGroup.addAudioToEntity(_lever);
         if(!PlatformUtils.isDesktop)
         {
            DisplayUtils.bitmapDisplayComponent(entity,true,_bitmapQuality);
         }
         clip = _hitContainer["catapultNest"];
         _catapultNest = EntityUtils.createSpatialEntity(this,clip);
         _catapultNest.add(new Id("catapultNest")).add(new AlertSound(true)).add(new Tween());
         var hitCreator:HitCreator = new HitCreator();
         hitCreator.addHitSoundsToEntity(_catapultNest,_audioGroup.audioData,shellApi);
         creator.makeHit(_catapultNest,"platform",null,this);
         _barRotation = new Vector.<Number>();
         _platformOrientation = new Vector.<Object>();
         _barRotation.push(-12,8,28);
         _platformOrientation.push({
            "x":3783,
            "y":1500,
            "rotation":-12
         },{
            "x":3807,
            "y":1583,
            "rotation":8
         },{
            "x":3800,
            "y":1675,
            "rotation":28
         });
         clip = _hitContainer["window"];
         var window:Entity = EntityUtils.createSpatialEntity(this,clip);
         window.add(new Id("window"));
         _audioGroup.addAudioToEntity(window);
         BitmapTimelineCreator.convertToBitmapTimeline(window,clip);
         var timeline:Timeline = window.get(Timeline);
         timeline.gotoAndStop(0);
         var number:int = 0;
         _shardEmitter = new Vector.<Emitter2D>();
         for(number = 0; number < 3; )
         {
            clip = _hitContainer["glass0" + number];
            bitmapData = BitmapUtils.createBitmapData(clip);
            _shardEmitter.push(createGlassShards(bitmapData));
            offsetX = 1200 + (Math.random() * 10 - 5);
            offsetY = 900 + (Math.random() * 10 - 5);
            if(!PlatformUtils.isMobileOS || PlatformUtils.isMobileOS && number == 0)
            {
               shardEmitterEntity = EmitterCreator.create(this,_hitContainer,_shardEmitter[number],offsetX,offsetY,null,"shardEmitter",null,false);
            }
            number++;
         }
         var poster:Entity = getEntityById("thorInteraction");
         if(!shellApi.checkEvent("viking2_quest_accepted"))
         {
            removeEntity(poster);
         }
         else
         {
            sceneInteraction = poster.get(SceneInteraction);
            sceneInteraction.reached.add(thorIsCool);
         }
      }
      
      private function thorIsCool(player:Entity, poster:Entity) : void
      {
         var dialog:Dialog = player.get(Dialog);
         dialog.sayById("bucky");
      }
      
      private function createGlassShards(bitmapData:BitmapData) : Emitter2D
      {
         var emitter:Emitter2D = new Emitter2D();
         emitter.counter = new Blast(4);
         emitter.addInitializer(new BitmapImage(bitmapData));
         emitter.addInitializer(new Lifetime(1,1.2));
         emitter.addInitializer(new Velocity(new DiscZone(new Point(0,0),400,10)));
         emitter.addAction(new Age());
         emitter.addAction(new Move());
         emitter.addAction(new RotateToDirection());
         emitter.addAction(new Accelerate(0,620));
         return emitter;
      }
      
      private function crankCatapult() : void
      {
         var spatial:Spatial = null;
         var audio:Audio = null;
         var tween:Tween = null;
         var alert:AlertSound = null;
         var rotation:Number = NaN;
         var platformPosition:Object = null;
         if(!_locked)
         {
            spatial = _tossBar.get(Spatial);
            audio = _tossBar.get(Audio);
            tween = _tossBar.get(Tween);
            alert = _catapultNest.get(AlertSound);
            _locked = true;
            if(_currentRatchet < _barRotation.length && alert.active)
            {
               rotation = _barRotation[_currentRatchet];
               platformPosition = _platformOrientation[_currentRatchet];
               audio.playCurrentAction("random");
               _currentRatchet++;
               tween.to(spatial,1.1,{
                  "rotation":rotation,
                  "ease":Quadratic.easeOut
               });
               spatial = _catapultNest.get(Spatial);
               tween = _catapultNest.get(Tween);
               tween.to(spatial,1.1,{
                  "rotation":platformPosition["rotation"],
                  "x":platformPosition["x"],
                  "y":platformPosition["y"],
                  "ease":Quadratic.easeOut,
                  "onComplete":unlockCatapult
               });
               _alertSystem.triggered.removeAll();
            }
         }
      }
      
      private function unlockCatapult() : void
      {
         _locked = false;
         if(_currentRatchet == _barRotation.length)
         {
            lockInPlace();
         }
         else
         {
            _alertSystem.triggered.add(crankCatapult);
         }
      }
      
      private function lockInPlace() : void
      {
         var spatial:Spatial = _lever.get(Spatial);
         var tween:Tween = _lever.get(Tween);
         var audio:Audio = _lever.get(Audio);
         audio.playCurrentAction("click");
         tween.to(spatial,0.25,{
            "rotation":-18,
            "onComplete":createLeverInteraction
         });
      }
      
      private function createLeverInteraction() : void
      {
         var clip:MovieClip = _hitContainer["leverTrigger"];
         var entity:Entity = EntityUtils.createSpatialEntity(this,clip);
         entity.add(new Id("leverTrigger"));
         InteractionCreator.addToEntity(entity,["click"]);
         ToolTipCreator.addToEntity(_lever);
         var sceneInteraction:SceneInteraction = new SceneInteraction();
         sceneInteraction.validCharStates = new <String>["stand","walk"];
         entity.add(sceneInteraction);
         sceneInteraction.reached.add(readyForLaunch);
         sceneInteraction.minTargetDelta.x = 30;
         sceneInteraction.offsetX = 30;
      }
      
      private function readyForLaunch(player:Entity, trigger:Entity) : void
      {
         var vents:Vector.<Entity> = undefined;
         var vent:Entity = null;
         var sleep:Sleep = null;
         var showItem:ShowItem = null;
         var idList:EntityIdList = getEntityById("catapultNest").get(EntityIdList);
         if(idList.entities.length > 0)
         {
            MotionUtils.zeroMotion(player);
            FSMControl(player.get(FSMControl)).setState("stand");
            SceneUtil.lockInput(this);
            vents = new Vector.<Entity>();
            vents.push(getEntityById("vent0"),getEntityById("vent1"));
            for each(vent in vents)
            {
               sleep = vent.get(Sleep);
               sleep.sleeping = false;
               sleep.ignoreOffscreenSleep = true;
            }
            if(!SkinUtils.hasSkinValue(player,"item","poptropicon_mjolnir"))
            {
               SkinUtils.setSkinPart(player,"item","poptropicon_mjolnir");
            }
            if(!shellApi.checkEvent("hasItem_" + "medal_con1"))
            {
               this.shellApi.completedIsland("",null);
               shellApi.getItem("medal_con1",null,true);
               showItem = getGroupById("showItemGroup") as ShowItem;
               showItem.transitionComplete.addOnce(gotMedal);
            }
            else
            {
               gotMedal();
            }
            shellApi.triggerEvent("for_glory");
         }
      }
      
      private function gotMedal() : void
      {
         var dialog:Dialog = player.get(Dialog);
         dialog.sayById("forGlory");
         dialog.complete.addOnce(forGlory);
      }
      
      private function forGlory(dialogData:DialogData) : void
      {
         var cameraEntity:Entity = super.getEntityById("camera");
         var camera:Camera = cameraEntity.get(Camera);
         camera.minCameraScale = 0.45;
         camera.scaleRate = 0.015;
         camera.scaleTarget = 0.45;
         CharUtils.setAnim(player,SledgeHammer);
         var timeline:Timeline = player.get(Timeline);
         timeline.handleLabel("trigger",hammerSmash);
      }
      
      private function hammerSmash() : void
      {
         var audio:Audio = _lever.get(Audio);
         audio.playCurrentAction("random");
         var spatial:Spatial = _lever.get(Spatial);
         var tween:Tween = _lever.get(Tween);
         tween.to(spatial,0.02,{
            "rotation":-48,
            "onComplete":launchCatapult
         });
         var timeline:Timeline = player.get(Timeline);
         timeline.labelReached.removeAll();
      }
      
      private function launchCatapult() : void
      {
         player.remove(FSMControl);
         player.remove(FSMMaster);
         player.remove(CharacterMotionControl);
         CharUtils.setAnim(player,Soar);
         var spatial:Spatial = _tossBar.get(Spatial);
         var tween:Tween = _tossBar.get(Tween);
         tween.to(spatial,0.6,{
            "rotation":-56,
            "ease":Quadratic.easeOut
         });
         tween = new Tween();
         spatial = player.get(Spatial);
         var motion:Motion = player.get(Motion);
         motion.rotationVelocity = -40;
         player.add(tween);
         tween.to(spatial,4,{"x":1000},"xTween");
         tween.to(spatial,1.6,{
            "y":380,
            "ease":Quadratic.easeOut,
            "onComplete":floatForAMoment
         },"yTween");
         var audio:Audio = getEntityById("catapult").get(Audio);
         audio.playCurrentAction("random");
      }
      
      private function floatForAMoment() : void
      {
         var threshold:Threshold = new Threshold("rotation","<");
         threshold.threshold = -130;
         threshold.entered.addOnce(stopRotation);
         player.add(threshold);
         SceneUtil.addTimedEvent(this,new TimedEvent(0.2,1,startDescent));
      }
      
      private function stopRotation() : void
      {
         var motion:Motion = player.get(Motion);
         motion.rotationVelocity = 0;
      }
      
      private function startDescent() : void
      {
         var tween:Tween = player.get(Tween);
         var spatial:Spatial = player.get(Spatial);
         tween.to(spatial,1.6,{
            "y":1500,
            "ease":Quadratic.easeIn
         });
         var threshold:Threshold = player.get(Threshold);
         threshold.property = "y";
         threshold.operator = ">";
         threshold.threshold = 870;
         threshold.entered.addOnce(breakWindow);
      }
      
      private function breakWindow() : void
      {
         var emitter:Emitter2D = null;
         var number:int = 0;
         var window:Entity = getEntityById("window");
         var audio:Audio = window.get(Audio);
         audio.playCurrentAction("random");
         var timeline:Timeline = window.get(Timeline);
         timeline.gotoAndStop(1);
         var display:Display = player.get(Display);
         var tween:Tween = new Tween();
         tween.to(display,0.15,{"alpha":0});
         player.add(tween);
         for(number = 0; number < _shardEmitter.length; )
         {
            emitter = _shardEmitter[number];
            emitter.start();
            number++;
         }
         SceneUtil.addTimedEvent(this,new TimedEvent(2,1,breakingIn));
      }
      
      private function breakingIn() : void
      {
         SceneUtil.lockInput(this,false);
         addChildGroup(new IslandEndingPopup(this.overlayContainer));
      }
   }
}

