package game.scenes.virusHunter.day2Heart
{
   import ash.core.Entity;
   import com.greensock.easing.Quad;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   import engine.components.Tween;
   import engine.systems.CameraZoomSystem;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.utils.Dictionary;
   import game.components.entity.Sleep;
   import game.components.hit.Hazard;
   import game.components.hit.MovieClipHit;
   import game.components.hit.Zone;
   import game.components.motion.MotionControlBase;
   import game.components.motion.WaveMotion;
   import game.components.timeline.Timeline;
   import game.creators.entity.BitmapTimelineCreator;
   import game.data.WaveMotionData;
   import game.scenes.virusHunter.VirusHunterEvents;
   import game.scenes.virusHunter.day2Heart.components.WormBody;
   import game.scenes.virusHunter.day2Heart.components.WormBoss;
   import game.scenes.virusHunter.day2Heart.components.WormMass;
   import game.scenes.virusHunter.day2Heart.systems.WormBodySystem;
   import game.scenes.virusHunter.day2Heart.systems.WormBossSystem;
   import game.scenes.virusHunter.day2Heart.systems.WormMassSystem;
   import game.scenes.virusHunter.day2Heart.systems.WormTentacleSystem;
   import game.scenes.virusHunter.shared.ShipGroup;
   import game.scenes.virusHunter.shared.ShipScene;
   import game.scenes.virusHunter.shared.components.DamageTarget;
   import game.scenes.virusHunter.shared.systems.TentacleSystem;
   import game.systems.motion.FollowTargetSystem;
   import game.systems.motion.WaveMotionSystem;
   import game.systems.timeline.BitmapSequenceSystem;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.ScreenEffects;
   import game.util.Utils;
   
   public class Day2Heart extends ShipScene
   {
      
      private var _events:VirusHunterEvents;
      
      public var shipGroup:ShipGroup;
      
      public var explosion:Sprite;
      
      public var screenFx:ScreenEffects = new ScreenEffects();
      
      public function Day2Heart()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/virusHunter/day2Heart/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         _events = this.events as VirusHunterEvents;
         this.addSystem(new BitmapSequenceSystem());
         setupScene();
         setupFat();
         setupPulses();
         setupValves();
         setupBoss();
      }
      
      private function setupScene() : void
      {
         this.shipGroup = this.getGroupById("shipGroup") as ShipGroup;
         this.shipGroup.createOffscreenSpawn("redBloodCell",6,0.5,40,140,5);
         var zoom:CameraZoomSystem = this.getSystem(CameraZoomSystem) as CameraZoomSystem;
         zoom.scaleTarget = 0.5;
         zoom.scaleRate = 1;
      }
      
      private function setupFat() : void
      {
         var i:uint = 0;
         var fat:Entity = null;
         for(i = 1; i <= 11; )
         {
            fat = BitmapTimelineCreator.createBitmapTimeline(this._hitContainer["fat" + i]);
            fat.get(Timeline).gotoAndPlay(0);
            this.addEntity(fat);
            i++;
         }
      }
      
      private function setupPulses() : void
      {
         var i:uint = 0;
         var pulse:Entity = null;
         for(i = 1; i <= 8; )
         {
            pulse = BitmapTimelineCreator.createBitmapTimeline(this._hitContainer["pulse" + i]);
            pulse.get(Display).moveToBack();
            pulse.get(Timeline).gotoAndPlay(0);
            this.addEntity(pulse);
            i++;
         }
      }
      
      private function setupValves() : void
      {
         var i:uint = 0;
         var clip:MovieClip = null;
         var sprite:Sprite = null;
         for(i = 1; i <= 2; )
         {
            clip = this._hitContainer["valve" + i];
            sprite = this.convertToBitmapSprite(clip).sprite;
            DisplayUtils.moveToTop(sprite);
            i++;
         }
      }
      
      private function setupBoss() : void
      {
         this.shellApi.triggerEvent("boss_battle_ended");
         if(!this.shellApi.checkEvent("worm_boss_defeated"))
         {
            this.explosion = screenFx.createBox(super.shellApi.viewportWidth * 2,super.shellApi.viewportHeight * 2,16777215);
            this.explosion.alpha = 0;
            this.explosion.mouseEnabled = false;
            this.explosion.mouseChildren = false;
            this.explosion.x = -this.shellApi.viewportWidth;
            this.explosion.y = -this.shellApi.viewportHeight;
            this.groupContainer.addChild(this.explosion);
            this.loadFile("boss.swf",bossLoaded);
         }
         else
         {
            this.removeEntity(this.getEntityById("valve"));
            this._hitContainer["valve1"].rotation += 70;
            this._hitContainer["valve2"].rotation -= 70;
         }
      }
      
      private function bossLoaded(clip:MovieClip) : void
      {
         var sprite:Sprite = null;
         var i:uint = 0;
         var mass:Entity = null;
         var wormMass:WormMass = null;
         var hazard:Hazard = null;
         var tween:Tween = null;
         var mc:MovieClip = null;
         var object:Object = null;
         var target:DamageTarget = null;
         clip.mouseChildren = false;
         this.addSystem(new WormBossSystem(this,this._events),114);
         this.addSystem(new WormBodySystem(),114);
         this.addSystem(new WormMassSystem(),114);
         this.addSystem(new WormTentacleSystem(shipGroup.enemyCreator),114);
         this.addSystem(new TentacleSystem());
         this.addSystem(new FollowTargetSystem());
         this.addSystem(new WaveMotionSystem());
         var boss:Entity = new Entity();
         this.addEntity(boss);
         var wormBoss:WormBoss = new WormBoss();
         boss.add(wormBoss);
         boss.add(new Id("boss"));
         boss.add(new Spatial(2800,900));
         boss.add(new Display(clip,this._hitContainer));
         boss.add(new Motion());
         boss.add(new Sleep(false,true));
         boss.add(new SpatialAddition());
         var audio:Audio = new Audio();
         audio.play("effects/boss_breathing_01_L.mp3",true,["effects","position"]);
         boss.add(audio);
         boss.add(new AudioRange(3000));
         var wave:WaveMotion = new WaveMotion();
         var waveData:WaveMotionData = new WaveMotionData();
         waveData.property = "y";
         waveData.magnitude = 10;
         waveData.rate = 0.2;
         wave.data.push(waveData);
         waveData = new WaveMotionData();
         waveData.property = "x";
         waveData.magnitude = 10;
         waveData.rate = 0.1;
         wave.data.push(waveData);
         boss.add(wave);
         var motionBase:MotionControlBase = new MotionControlBase();
         motionBase.acceleration = 600;
         motionBase.maxVelocityByTargetDistance = 300;
         motionBase.freeMovement = true;
         boss.add(motionBase);
         var head:Entity = BitmapTimelineCreator.createBitmapTimeline(clip["head"]);
         var display:DisplayObjectContainer = Display(head.get(Display)).displayObject;
         display.parent.setChildIndex(display,display.parent.numChildren - 2);
         head.get(Timeline).gotoAndPlay(0);
         this.addEntity(head);
         for(i = 1; i <= 4; )
         {
            mass = BitmapTimelineCreator.createBitmapTimeline(clip["masses"]["side" + i]["mass"]);
            mass.add(new Id("mass" + i));
            wormMass = new WormMass(boss,wormBoss);
            mass.add(wormMass);
            mass.add(new Sleep(false,true));
            mass.add(new MovieClipHit("enemyHit","ship"));
            mass.add(new Audio());
            hazard = new Hazard();
            hazard.damage = 0.01;
            hazard.coolDown = 1;
            mass.add(hazard);
            tween = new Tween();
            mc = clip["masses"]["side" + i];
            object = {
               "scaleX":1.03,
               "scaleY":1.03,
               "ease":Quad.easeInOut,
               "onComplete":scaleIn,
               "onCompleteParams":[mc,tween]
            };
            tween.to(mc,Utils.randNumInRange(1,2),object);
            mass.add(tween);
            target = new DamageTarget();
            target.maxDamage = 10;
            target.damageFactor = new Dictionary();
            target.damageFactor["basicGun"] = 1;
            target.damageFactor["scalpel"] = 1;
            target.hitParticleColor1 = 3158805;
            target.hitParticleColor2 = 10924104;
            mass.add(target);
            EntityUtils.addParentChild(mass,boss);
            this.addEntity(mass);
            i++;
         }
         sprite = this.convertToBitmapSprite(clip["body"]).sprite;
         var body:Entity = EntityUtils.createMovingEntity(this,sprite);
         body.get(Display).moveToBack();
         body.add(new Id("body"));
         body.add(new WormBody(wormBoss));
         body.add(new Sleep(false,true));
         EntityUtils.addParentChild(body,boss);
         var zone:Entity = super.getEntityById("bossTriggerZone");
         Zone(zone.get(Zone)).entered.addOnce(Command.create(startIntro,boss));
      }
      
      private function startIntro(zone:String, ship:String, boss:Entity) : void
      {
         this.playMessage("heartworm_attack",false,"virus_attack");
         this.shellApi.triggerEvent("boss_battle_started");
         WormBoss(boss.get(WormBoss)).state = "setup_state";
      }
      
      private function scaleIn(clip:MovieClip, tween:Tween) : void
      {
         tween.to(clip,Utils.randNumInRange(1,2),{
            "scaleX":0.97,
            "scaleY":0.97,
            "ease":Quad.easeInOut,
            "onComplete":scaleOut,
            "onCompleteParams":[clip,tween]
         });
      }
      
      private function scaleOut(clip:MovieClip, tween:Tween) : void
      {
         tween.to(clip,Utils.randNumInRange(1,2),{
            "scaleX":1.03,
            "scaleY":1.03,
            "ease":Quad.easeInOut,
            "onComplete":scaleIn,
            "onCompleteParams":[clip,tween]
         });
      }
   }
}

