package game.scenes.virusHunter.lungs
{
   import ash.core.Entity;
   import engine.components.Audio;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.MotionBounds;
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   import engine.group.Group;
   import engine.systems.CameraSystem;
   import flash.display.Bitmap;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import game.components.Emitter;
   import game.components.entity.Sleep;
   import game.components.hit.Hazard;
   import game.components.hit.MovieClipHit;
   import game.components.hit.Zone;
   import game.components.motion.FollowTarget;
   import game.components.motion.MotionControlBase;
   import game.components.motion.Navigation;
   import game.components.motion.WaveMotion;
   import game.components.timeline.Timeline;
   import game.creators.entity.BitmapTimelineCreator;
   import game.creators.entity.EmitterCreator;
   import game.data.TimedEvent;
   import game.data.WaveMotionData;
   import game.data.display.BitmapWrapper;
   import game.scenes.virusHunter.VirusHunterEvents;
   import game.scenes.virusHunter.lungs.busCutScene.BusCutScene;
   import game.scenes.virusHunter.lungs.components.AirFlow;
   import game.scenes.virusHunter.lungs.components.Alveoli;
   import game.scenes.virusHunter.lungs.components.Boss;
   import game.scenes.virusHunter.lungs.components.BossArm;
   import game.scenes.virusHunter.lungs.components.BossBody;
   import game.scenes.virusHunter.lungs.components.BossClaw;
   import game.scenes.virusHunter.lungs.components.BossHead;
   import game.scenes.virusHunter.lungs.components.BossState;
   import game.scenes.virusHunter.lungs.particles.Smoke;
   import game.scenes.virusHunter.lungs.systems.AirFlowSystem;
   import game.scenes.virusHunter.lungs.systems.AlveoliSystem;
   import game.scenes.virusHunter.lungs.systems.BossArmSystem;
   import game.scenes.virusHunter.lungs.systems.BossBodySystem;
   import game.scenes.virusHunter.lungs.systems.BossClawSystem;
   import game.scenes.virusHunter.lungs.systems.BossSystem;
   import game.scenes.virusHunter.lungs.systems.SmokeSystem;
   import game.scenes.virusHunter.shared.ShipGroup;
   import game.scenes.virusHunter.shared.ShipScene;
   import game.scenes.virusHunter.shared.components.DamageTarget;
   import game.scenes.virusHunter.shared.components.EnemySpawn;
   import game.systems.motion.BoundsCheckSystem;
   import game.systems.motion.FollowTargetSystem;
   import game.systems.motion.NavigationSystem;
   import game.systems.motion.WaveMotionSystem;
   import game.systems.timeline.BitmapSequenceSystem;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.MotionUtils;
   import game.util.SceneUtil;
   import game.util.ScreenEffects;
   import game.util.TimelineUtils;
   
   public class Lungs extends ShipScene
   {
      
      public var shipGroup:ShipGroup;
      
      private var _events:VirusHunterEvents;
      
      private var lungBoss:Entity;
      
      public var screenFx:ScreenEffects = new ScreenEffects();
      
      public var explosion:Sprite;
      
      public var joeHealth:Entity;
      
      public function Lungs()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/virusHunter/lungs/";
         super.initialScale = super.minCameraScale = 0.5;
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
         setupPopups();
         setupScene();
         setupAirFlow();
         setupSmoke();
         setupAlveoli();
         setupBoss();
      }
      
      private function setupPopups() : void
      {
         if(this.shellApi.checkEvent("got_antiGrav"))
         {
            if(this.shellApi.checkEvent("lung_boss_defeated") || this.shellApi.checkEvent("bus_cutscene_played"))
            {
               return;
            }
            this.shellApi.completeEvent("bus_cutscene_played");
            SceneUtil.addTimedEvent(this,new TimedEvent(3,-1,handlePopup));
         }
      }
      
      private function handlePopup() : void
      {
         var cutscene:BusCutScene = new BusCutScene(this.overlayContainer);
         cutscene.removed.addOnce(handleRemoved);
         this.addChildGroup(cutscene);
         SceneUtil.lockInput(this);
      }
      
      private function handleRemoved(group:Group) : void
      {
         SceneUtil.lockInput(this,false);
      }
      
      private function setupScene() : void
      {
         shipGroup = this.getGroupById("shipGroup") as ShipGroup;
         shipGroup.createSceneWeaponTargets(this._hitContainer);
      }
      
      private function setupAirFlow() : void
      {
         var motion:Motion = null;
         if(!this.shellApi.checkEvent("got_antiGrav"))
         {
            this.addSystem(new AirFlowSystem(),114);
            this.shellApi.player.add(new AirFlow());
            motion = this.shellApi.player.get(Motion);
            motion.acceleration = new Point(0,300);
            SceneUtil.addTimedEvent(this,new TimedEvent(3,1,handleAirFlowWarning));
         }
         else
         {
            this.removeEntity(this.getEntityById("airflow"));
            this.removeEntity(this.getEntityById("airWall"));
         }
      }
      
      private function handleAirFlowWarning() : void
      {
         this.playMessage("air_currents",false,"antigrav_offline");
      }
      
      private function setupSmoke() : void
      {
         var sprite:Sprite = new Sprite();
         sprite.graphics.beginFill(0,0);
         sprite.graphics.drawRect(0,0,this.shellApi.viewportWidth * 4,this.shellApi.viewportHeight * 4);
         sprite.graphics.endFill();
         sprite.mouseChildren = false;
         sprite.mouseEnabled = false;
         sprite.x = -this.shellApi.viewportWidth;
         sprite.y = -this.shellApi.viewportHeight;
         this.groupContainer.addChild(sprite);
         var smoke:Smoke = new Smoke();
         var rectangle:Rectangle = new Rectangle(sprite.x,sprite.y,sprite.width,sprite.height);
         smoke.init(50,rectangle);
         var emitter:Entity = EmitterCreator.create(this,sprite,smoke,0,0,null,"smoke");
         emitter.add(new Sleep(false,true));
         this.addSystem(new SmokeSystem(this.shellApi.player.get(Spatial),emitter.get(Emitter)),114);
      }
      
      private function setupAlveoli() : void
      {
         var i:uint = 0;
         var alveolus:Entity = null;
         this.addSystem(new AlveoliSystem(),114);
         for(i = 1; i <= 6; )
         {
            alveolus = BitmapTimelineCreator.createBitmapTimeline(this._hitContainer["alveoliFront" + i]);
            alveolus.add(new Id("alveolus" + i));
            alveolus.add(new Sleep());
            Timeline(alveolus.get(Timeline)).gotoAndStop("resting");
            alveolus.add(new Alveoli());
            this.addEntity(alveolus);
            i++;
         }
      }
      
      private function setupBoss() : void
      {
         if(!this.shellApi.checkEvent("lung_boss_defeated"))
         {
            this.explosion = screenFx.createBox(super.shellApi.viewportWidth * 2,super.shellApi.viewportHeight * 2,16777215);
            this.explosion.alpha = 0;
            this.explosion.mouseEnabled = false;
            this.explosion.x = -this.shellApi.viewportWidth;
            this.explosion.y = -this.shellApi.viewportHeight;
            this.groupContainer.addChild(this.explosion);
            this.shellApi.loadFile(this.shellApi.assetPrefix + "scenes/" + this.shellApi.island + "/shared/joeLifeBar.swf",onLifeBarLoaded);
            this.getEntityById("doorJoesCondo").add(new Sleep(true,true));
            this.loadFile("boss.swf",bossLoaded);
         }
      }
      
      private function onLifeBarLoaded(clip:MovieClip) : void
      {
         this.joeHealth = new Entity();
         this.addEntity(this.joeHealth);
         var spatial:Spatial = new Spatial();
         spatial.scale = 2;
         spatial.x = super.shellApi.viewportWidth - 550;
         spatial.y = super.shellApi.viewportHeight - 170;
         this.joeHealth.add(spatial);
         var display:Display = new Display(clip,this.groupContainer);
         display.visible = false;
         this.joeHealth.add(display);
      }
      
      private function bossLoaded(clip:MovieClip) : void
      {
         var motion:Motion = null;
         var sprite:Sprite = null;
         var wrapper:BitmapWrapper = null;
         var claw:Entity = null;
         var bossClaw:BossClaw = null;
         var bitmap:Bitmap = null;
         var damage:Entity = null;
         var previous:Entity = null;
         var container:DisplayObjectContainer = null;
         var u:uint = 0;
         var dot:Sprite = null;
         var segment:Entity = null;
         var bossArm:BossArm = null;
         var hazard:Hazard = null;
         var damageTarget:DamageTarget = null;
         var followTarget:FollowTarget = null;
         var bounds:MotionBounds = null;
         clip.mouseChildren = false;
         var i:uint = 0;
         this.addSystem(new BossSystem(this,this._events),114);
         this.addSystem(new BossBodySystem(),114);
         this.addSystem(new BossArmSystem(),114);
         this.addSystem(new BossClawSystem(this),114);
         this.addSystem(new FollowTargetSystem());
         this.addSystem(new BoundsCheckSystem());
         this.addSystem(new WaveMotionSystem());
         this.addSystem(new NavigationSystem());
         lungBoss = new Entity();
         this.addEntity(lungBoss);
         lungBoss.add(new Id("boss"));
         lungBoss.add(new Display(clip,this._hitContainer));
         lungBoss.add(new Spatial(1100,3800));
         lungBoss.add(new Sleep(false,true));
         lungBoss.add(new Audio());
         lungBoss.add(new Navigation(new Point(50,50)));
         var motionControlBase:MotionControlBase = new MotionControlBase();
         motionControlBase.acceleration = 600;
         motionControlBase.maxVelocityByTargetDistance = 300;
         motionControlBase.freeMovement = true;
         lungBoss.add(motionControlBase);
         motion = new Motion();
         lungBoss.add(motion);
         motion.maxVelocity = new Point(300,300);
         motion.friction = new Point(100,100);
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
         lungBoss.add(new SpatialAddition());
         lungBoss.add(wave);
         var boss:Boss = new Boss();
         lungBoss.add(boss);
         var bossState:BossState = new BossState();
         lungBoss.add(bossState);
         var enemySpawn:EnemySpawn = shipGroup.addSpawn(lungBoss,"virus",0,new Point(0,0),new Point(0,0),new Point(0,0),0);
         enemySpawn.alwaysAquire = true;
         enemySpawn.ignoreOffScreenSleep = false;
         var body:Entity = EntityUtils.createMovingEntity(this,clip["body"]);
         var bossBody:BossBody = new BossBody(lungBoss);
         body.add(bossBody);
         body.add(bossState);
         body.add(new Id("body"));
         motion = body.get(Motion);
         motion.rotationAcceleration = 50;
         motion.rotationMaxVelocity = 100;
         EntityUtils.addParentChild(body,lungBoss);
         sprite = this.convertToBitmapSprite(clip["head"]["headBase"]).sprite;
         var head:Entity = EntityUtils.createSpatialEntity(this,sprite);
         var bossHead:BossHead = new BossHead();
         head.add(bossHead);
         head.add(bossState);
         head.add(new Id("head"));
         bossHead.damage = BitmapTimelineCreator.createBitmapTimeline(clip["head"]["damage"]);
         bossHead.damage.get(Display).visible = false;
         this.addEntity(bossHead.damage);
         bossHead.damage.get(Timeline).gotoAndStop("start");
         bossHead.crack = EntityUtils.createSpatialEntity(this,clip["head"]["crack"]);
         Display(bossHead.crack.get(Display)).moveToFront();
         TimelineUtils.convertClip(clip["head"]["crack"],this,bossHead.crack,head);
         bossHead.crack.get(Timeline).gotoAndStop("start");
         EntityUtils.addParentChild(head,lungBoss);
         for(i = 1; i <= 4; )
         {
            wrapper = this.convertToBitmapSprite(clip["body"]["arm" + i]["claw"]);
            claw = EntityUtils.createSpatialEntity(this,wrapper.sprite);
            bossClaw = new BossClaw();
            claw.add(bossClaw);
            claw.add(bossState);
            claw.add(new Id("claw" + i));
            EntityUtils.addParentChild(claw,lungBoss);
            motion = new Motion();
            claw.add(motion);
            motion.maxVelocity = new Point(400,400);
            motion.friction = new Point(100,100);
            i++;
         }
         for(i = 1; i <= 4; )
         {
            bitmap = this.convertToBitmap(clip["body"]["arm" + i]["armMask"]).bitmap;
            bitmap = this.convertToBitmap(clip["body"]["arm" + i]["arm"]).bitmap;
            damage = BitmapTimelineCreator.createBitmapTimeline(clip["body"]["arm" + i]["damage"]);
            damage.get(Display).visible = false;
            this.addEntity(damage);
            damage.get(Timeline).gotoAndStop("start");
            damage.add(new Id("arm" + i + "damage"));
            previous = null;
            container = clip["body"]["arm" + i];
            for(u = 1; u <= 6; )
            {
               dot = new Sprite();
               dot.graphics.beginFill(16645688);
               dot.graphics.drawEllipse(-50,-70,100,140);
               dot.graphics.endFill();
               sprite = this.convertToBitmapSprite(dot).sprite;
               container.addChildAt(sprite,1);
               segment = EntityUtils.createSpatialEntity(this,sprite);
               bossArm = new BossArm();
               segment.add(bossArm);
               segment.add(bossState);
               hazard = new Hazard();
               hazard.damage = 0.01;
               hazard.coolDown = 1;
               segment.add(hazard);
               segment.add(new MovieClipHit("enemyHit","ship"));
               damageTarget = new DamageTarget();
               damageTarget.damageFactor = new Dictionary();
               damageTarget.maxDamage = 12;
               damageTarget.damageFactor["basicGun"] = 1;
               damageTarget.damageFactor["scalpel"] = 1;
               segment.add(damageTarget);
               EntityUtils.addParentChild(segment,lungBoss);
               segment.add(new Sleep(true,true));
               segment.add(new Id("segment" + i + u));
               followTarget = new FollowTarget();
               followTarget.offset = new Point(0,30);
               followTarget.properties = new <String>["x","y"];
               followTarget.rate = 0.1;
               if(previous == null)
               {
                  followTarget.target = this.getEntityById("claw" + i).get(Spatial);
                  segment.add(followTarget);
                  previous = segment;
               }
               else
               {
                  followTarget.target = previous.get(Spatial);
                  segment.add(followTarget);
                  previous = segment;
               }
               bounds = new MotionBounds();
               if(u == 6)
               {
                  bounds.box = new Rectangle(-10,-300,10,300);
               }
               else
               {
                  bounds.box = new Rectangle(-50,-600,50,300);
               }
               segment.add(bounds);
               u++;
            }
            i++;
         }
         var zone:Entity = super.getEntityById("bossTriggerZone");
         Zone(zone.get(Zone)).entered.addOnce(startIntro);
      }
      
      private function startIntro(... args) : void
      {
         var j:uint = 0;
         var i:uint = 0;
         var segment:Entity = null;
         var display:DisplayObjectContainer = null;
         SceneUtil.lockInput(this,true,false);
         CharUtils.lockControls(this.shellApi.player,true,true);
         MotionUtils.zeroMotion(this.shellApi.player);
         this.getEntityById("doorHeart").add(new Sleep(true,true));
         for(j = 1; j <= 4; )
         {
            this.getEntityById("claw" + j).get(BossClaw).isActive = true;
            for(i = 1; i <= 6; )
            {
               segment = this.getEntityById("segment" + j + i);
               display = Display(segment.get(Display)).displayObject;
               Display(segment.get(Display)).container.setChildIndex(display,1);
               segment.get(BossArm).isActive = true;
               segment.get(Sleep).sleeping = false;
               i++;
            }
            j++;
         }
         this.shellApi.triggerEvent("boss_battle_started");
         this.playMessage("virus_attack",false);
         var camera:CameraSystem = this.getSystem(CameraSystem) as CameraSystem;
         camera.target = lungBoss.get(Spatial);
         camera.rate = 0.06;
         BossState(lungBoss.get(BossState)).state = "intro_state";
      }
   }
}

