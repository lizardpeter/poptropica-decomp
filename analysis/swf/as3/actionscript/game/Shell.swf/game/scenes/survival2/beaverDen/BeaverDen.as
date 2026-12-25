package game.scenes.survival2.beaverDen
{
   import ash.core.Entity;
   import com.greensock.easing.Linear;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Camera;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   import engine.components.Tween;
   import engine.util.Command;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import game.components.entity.Dialog;
   import game.components.entity.Sleep;
   import game.components.entity.collider.BitmapCollider;
   import game.components.entity.collider.SceneCollider;
   import game.components.entity.collider.WaterCollider;
   import game.components.hit.Item;
   import game.components.hit.Platform;
   import game.components.hit.Water;
   import game.components.hit.Zone;
   import game.components.motion.Edge;
   import game.components.motion.FollowTarget;
   import game.components.motion.MotionControl;
   import game.components.motion.SceneObjectMotion;
   import game.components.motion.ShakeMotion;
   import game.components.motion.TargetSpatial;
   import game.components.motion.WaveMotion;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.Timeline;
   import game.creators.entity.BitmapTimelineCreator;
   import game.creators.entity.EmitterCreator;
   import game.creators.scene.SceneItemCreator;
   import game.data.TimedEvent;
   import game.data.WaveMotionData;
   import game.data.scene.characterDialog.DialogData;
   import game.scene.template.AudioGroup;
   import game.scene.template.CameraGroup;
   import game.scenes.carnival.shared.ferrisWheel.components.StickyPlatform;
   import game.scenes.carnival.shared.ferrisWheel.systems.StickyPlatformSystem;
   import game.scenes.survival1.shared.components.TriggerHit;
   import game.scenes.survival1.shared.systems.TriggerHitSystem;
   import game.scenes.survival2.Survival2Events;
   import game.scenes.survival2.beaverDen.components.BeaverComponent;
   import game.scenes.survival2.beaverDen.components.DamControlComponent;
   import game.scenes.survival2.beaverDen.components.DamTriggerPlatformComponent;
   import game.scenes.survival2.beaverDen.components.LeakComponent;
   import game.scenes.survival2.beaverDen.components.TreeLogComponent;
   import game.scenes.survival2.beaverDen.systems.BeaverSystem;
   import game.scenes.survival2.beaverDen.systems.DamControlSystem;
   import game.scenes.survival2.beaverDen.systems.DamLeakSystem;
   import game.scenes.survival2.shared.Survival2Scene;
   import game.scenes.survival2.shared.flippingRocks.FlipGroup;
   import game.systems.hit.ItemHitSystem;
   import game.systems.hit.WaterHitSystem;
   import game.systems.motion.SceneObjectMotionSystem;
   import game.systems.motion.WaveMotionSystem;
   import game.systems.timeline.BitmapSequenceSystem;
   import game.util.BitmapUtils;
   import game.util.CharUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.PerformanceUtils;
   import game.util.PlatformUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   import game.util.TweenUtils;
   import org.flintparticles.common.actions.Age;
   import org.flintparticles.common.actions.Fade;
   import org.flintparticles.common.actions.ScaleImage;
   import org.flintparticles.common.counters.ZeroCounter;
   import org.flintparticles.common.displayObjects.Blob;
   import org.flintparticles.common.displayObjects.Ring;
   import org.flintparticles.common.easing.Quadratic;
   import org.flintparticles.common.initializers.AlphaInit;
   import org.flintparticles.common.initializers.BitmapImage;
   import org.flintparticles.common.initializers.Lifetime;
   import org.flintparticles.twoD.actions.Accelerate;
   import org.flintparticles.twoD.actions.DeathZone;
   import org.flintparticles.twoD.actions.Move;
   import org.flintparticles.twoD.actions.RandomDrift;
   import org.flintparticles.twoD.emitters.Emitter2D;
   import org.flintparticles.twoD.initializers.Position;
   import org.flintparticles.twoD.initializers.Velocity;
   import org.flintparticles.twoD.zones.EllipseZone;
   import org.flintparticles.twoD.zones.RectangleZone;
   
   public class BeaverDen extends Survival2Scene
   {
      
      public static const DAM_DRAINED_Y:int = 2000;
      
      private const HIT:String = "hit";
      
      private const LOG_DENSITY:Number = 0.25;
      
      private const PLAYER_WEIGHT:Number = 0.45;
      
      private const BUOYANCY_DAMPENER:Number = 0.12;
      
      private const MAX_Y_VEL:Number = 250;
      
      private const WATER_WIDTH:Number = 2350;
      
      private var _audioGroup:AudioGroup;
      
      private var _dam:Entity;
      
      private var _defaultCameraZoom:Number;
      
      private var _cameraEntity:Entity;
      
      private var _customTarget:Spatial;
      
      private var _events:Survival2Events;
      
      private var _zoomSpatial:Spatial;
      
      private var _waterEntity:Entity;
      
      private var _firstHit:Boolean = true;
      
      public function BeaverDen()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/survival2/beaverDen/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         var damControlSystem:DamControlSystem = null;
         var beaverSystem:BeaverSystem = null;
         _events = super.events as Survival2Events;
         _cameraEntity = super.getEntityById("camera");
         var camera:Camera = _cameraEntity.get(Camera);
         var cameraGroup:CameraGroup = getGroupById("cameraGroup",this) as CameraGroup;
         var zoomEntity:Entity = EntityUtils.createSpatialEntity(this,_hitContainer["zoomTarget"]);
         _zoomSpatial = zoomEntity.get(Spatial);
         _defaultCameraZoom = cameraGroup.zoomTarget;
         _audioGroup = getGroupById("audioGroup") as AudioGroup;
         setupWaterfall();
         setupScene();
         setupWater();
         setupBeavers();
         setupHook();
         setupIce();
         setupHoles();
         setupLogs();
         setupDam();
         addSystem(new BitmapSequenceSystem());
         addSystem(new TriggerHitSystem());
         addSystem(new WaveMotionSystem());
         addSystem(new StickyPlatformSystem());
         addSystem(new SceneObjectMotionSystem());
         if(!shellApi.checkEvent("dam_drained"))
         {
            WaterHitSystem(getSystem(WaterHitSystem)).playerWeight = 0.45;
            damControlSystem = new DamControlSystem();
            damControlSystem.hit.add(hitDam);
            addSystem(damControlSystem);
            addSystem(new DamLeakSystem());
            beaverSystem = new BeaverSystem();
            beaverSystem.victory.add(endPuzzle);
            addSystem(beaverSystem);
            ready.addOnce(repositionLogs);
         }
         super.loaded();
      }
      
      private function repositionLogs(... args) : void
      {
         var i:int = 0;
         var log:Entity = null;
         for(i = 1; i <= 3; )
         {
            log = getEntityById("floatingLogHit" + i);
            Spatial(log.get(Spatial)).y = 1000;
            i++;
         }
      }
      
      public function setupWaterfall() : void
      {
         var clip:MovieClip = _hitContainer["riverfall"];
         DisplayUtils.moveToTop(clip);
         var entity:Entity = BitmapTimelineCreator.createBitmapTimeline(clip);
         this.addEntity(entity);
         Timeline(entity.get(Timeline)).play();
         _audioGroup.addAudioToEntity(entity);
         entity.add(new AudioRange(600,0.03,2));
         var audio:Audio = entity.get(Audio);
         audio.playCurrentAction("loop");
      }
      
      public function setupScene() : void
      {
         var bounceEntity:Entity = null;
         var clip:MovieClip = null;
         var display:* = null;
         var entity:Entity = null;
         var flipGroup:FlipGroup = null;
         var interaction:* = null;
         var itemHitSystem:ItemHitSystem = null;
         var number:int = 0;
         var platformEntity:* = null;
         var rock:Entity = null;
         var timeline:Timeline = null;
         var sceneCreator:SceneItemCreator = null;
         flipGroup = new FlipGroup(this,_hitContainer);
         addChildGroup(flipGroup);
         rock = flipGroup.createFlippingEntity(_hitContainer["stone"],"flipstone",5,2,false,2);
         clip = _hitContainer["grubs"];
         if(!shellApi.checkHasItem("grubs"))
         {
            if(PerformanceUtils.qualityLevel < 100)
            {
               BitmapUtils.convertContainer(clip);
            }
            sceneCreator = new SceneItemCreator();
            entity = EntityUtils.createSpatialEntity(this,clip);
            TimelineUtils.convertClip(clip,this,entity);
            entity.add(new Id("grubs"));
            sceneCreator.make(entity,new Point(25,100));
            itemHitSystem = getSystem(ItemHitSystem) as ItemHitSystem;
            if(!itemHitSystem)
            {
               itemHitSystem = new ItemHitSystem();
               addSystem(itemHitSystem);
            }
            timeline = rock.get(Timeline);
            timeline.labelReached.add(rockFlip);
         }
         else
         {
            _hitContainer.removeChild(clip);
         }
         number = 1;
         while(number < 6)
         {
            clip = _hitContainer["branch" + number];
            if(PerformanceUtils.qualityLevel < 100)
            {
               BitmapUtils.convertContainer(clip);
            }
            bounceEntity = getEntityById("bounce" + number);
            entity = EntityUtils.createSpatialEntity(this,clip);
            entity.add(new Id("branch" + number));
            TimelineUtils.convertClip(clip,this,entity,null,false);
            bounceEntity.add(new TriggerHit(entity.get(Timeline)));
            clip = _hitContainer["weed" + number];
            if(shellApi.checkEvent("dam_drained") || PerformanceUtils.qualityLevel < 100)
            {
               _hitContainer.removeChild(clip);
            }
            else
            {
               if(PerformanceUtils.qualityLevel < 100)
               {
                  BitmapUtils.convertContainer(clip);
               }
               entity = EntityUtils.createSpatialEntity(this,clip);
               entity.add(new Id("weed" + number));
               TimelineUtils.convertClip(clip,this,entity);
            }
            number++;
         }
         convertCritter("chipmunk");
         convertCritter("fox");
      }
      
      private function convertCritter(critter:String) : void
      {
         var clip:MovieClip = null;
         var entity:Entity = null;
         var interactionEntity:Entity = null;
         var interaction:Interaction = null;
         var timeline:Timeline = null;
         clip = _hitContainer[critter];
         interactionEntity = getEntityById(critter + "Interaction");
         if(PerformanceUtils.qualityLevel < 100 / 2)
         {
            removeEntity(interactionEntity);
            _hitContainer.removeChild(clip);
            return;
         }
         this.convertContainer(clip);
         entity = EntityUtils.createSpatialEntity(this,clip);
         entity.add(new Id(critter));
         TimelineUtils.convertClip(clip,this,entity);
         timeline = entity.get(Timeline);
         timeline.handleLabel("trigger",Command.create(triggerSound,entity),false);
         timeline.gotoAndStop("start");
         SceneInteraction(interactionEntity.get(SceneInteraction)).triggered.removeAll();
         interactionEntity.remove(SceneInteraction);
         interaction = interactionEntity.get(Interaction);
         interaction.click.add(Command.create(playTimeline,entity));
         _audioGroup.addAudioToEntity(entity);
      }
      
      private function playTimeline(interactionEntity:Entity, critterEntity:Entity) : void
      {
         var timeline:Timeline = critterEntity.get(Timeline);
         timeline.play();
      }
      
      private function triggerSound(interactionEntity:Entity) : void
      {
         var audio:Audio = interactionEntity.get(Audio);
         audio.playCurrentAction("hit");
      }
      
      private function rockFlip(label:String) : void
      {
         var sceneCreator:SceneItemCreator = null;
         var grubs:Entity = getEntityById("grubs");
         if(grubs != null)
         {
            sceneCreator = new SceneItemCreator();
            if(label == "position2")
            {
               grubs.remove(SceneInteraction);
               grubs.remove(Item);
            }
            else if(grubs.get(Item) == null)
            {
               sceneCreator.make(grubs,new Point(25,100));
            }
         }
      }
      
      private function setupWater() : void
      {
         var waterHit:Water = null;
         var disp:Display = null;
         _waterEntity = super.getEntityById("waterHit");
         if(!shellApi.checkEvent("dam_drained"))
         {
            waterHit = _waterEntity.get(Water);
            EntityUtils.visible(_waterEntity,true);
            _waterEntity.add(new Sleep(false,true));
            disp = _waterEntity.get(Display);
            disp.isStatic = false;
            disp.moveToFront();
            BitmapUtils.convertContainer(disp.displayObject);
            Spatial(_waterEntity.get(Spatial)).scaleX = 2350;
         }
         else
         {
            super.removeEntity(_waterEntity);
            _waterEntity = null;
         }
      }
      
      private function setupBeavers() : void
      {
         var clip:MovieClip = null;
         var beaver:BeaverComponent = null;
         var beaverEntity:Entity = null;
         var sleep:Sleep = null;
         var spatial:Spatial = null;
         var timeline:Timeline = null;
         var numBeavers:uint = 2;
         var i:uint = 1;
         if(shellApi.checkEvent("dam_drained"))
         {
            for(i = 1; i <= numBeavers; )
            {
               _hitContainer.removeChild(_hitContainer["beaver" + i]);
               i++;
            }
         }
         else
         {
            i = 1;
            while(i <= numBeavers)
            {
               clip = _hitContainer["beaver" + i];
               if(PerformanceUtils.qualityLevel < 100)
               {
                  BitmapUtils.convertContainer(clip);
               }
               beaverEntity = EntityUtils.createMovingEntity(this,clip);
               spatial = beaverEntity.get(Spatial);
               beaver = new BeaverComponent();
               beaverEntity.add(new Id("beaver" + i)).add(beaver).add(new Tween());
               if(i == 1)
               {
                  beaver.subState = "fro";
               }
               TimelineUtils.convertClip(clip,this,beaverEntity);
               timeline = beaverEntity.get(Timeline);
               timeline.gotoAndPlay("startswim");
               sleep = beaverEntity.get(Sleep);
               sleep.ignoreOffscreenSleep = true;
               sleep.sleeping = false;
               _audioGroup.addAudioToEntity(beaverEntity);
               beaverEntity.add(new AudioRange(600,0.01,2));
               i++;
            }
         }
      }
      
      private function setupHook() : void
      {
         var hook:Entity = getEntityById("hook");
         var hookZone:Entity = getEntityById("hookZone");
         if(hook)
         {
            SceneInteraction(hook.get(SceneInteraction)).ignorePlatformTarget = false;
            Interaction(hook.get(Interaction)).click.add(noticeHook);
            Zone(hookZone.get(Zone)).entered.addOnce(noticeHook);
         }
         else
         {
            removeEntity(hookZone);
         }
      }
      
      private function setupIce() : void
      {
         var i:uint = 0;
         var clip:Sprite = null;
         var entity:Entity = null;
         var waveMotionData:WaveMotionData = null;
         var waveMotion:WaveMotion = null;
         var waterCollider:WaterCollider = null;
         for(i = 1; i < 6; )
         {
            clip = _hitContainer["ice" + i] as Sprite;
            if(PerformanceUtils.qualityLevel < 100 || shellApi.checkEvent("dam_drained"))
            {
               _hitContainer.removeChild(clip);
            }
            else
            {
               if(!PlatformUtils.inBrowser || true)
               {
                  clip = super.convertToBitmapSprite(clip,null,true,PerformanceUtils.defaultBitmapQuality).sprite;
               }
               entity = EntityUtils.createSpatialEntity(this,clip);
               entity.add(new Id("ice" + i));
               waveMotionData = new WaveMotionData();
               waveMotionData.property = "rotation";
               waveMotionData.magnitude = 2;
               waveMotionData.rate = 0.05;
               waveMotionData.radians = 0;
               waveMotion = new WaveMotion();
               waveMotion.data.push(waveMotionData);
               entity.add(waveMotion);
               entity.add(new SpatialAddition());
               entity.add(new Motion());
               entity.add(new Edge(-15,-15,30,50));
               waterCollider = new WaterCollider();
               waterCollider.density = 0.9;
               entity.add(waterCollider);
               entity.add(new SceneObjectMotion());
               EntityUtils.addParentChild(entity,_waterEntity);
            }
            i++;
         }
      }
      
      private function setupHoles() : void
      {
         var clip:MovieClip = null;
         var container:DisplayObjectContainer = null;
         var emitter:Emitter2D = null;
         var holeEntity:Entity = null;
         var leak:LeakComponent = null;
         var bubble:BitmapData = null;
         var blob:BitmapData = null;
         var waterTop:int = 0;
         var emitterRateUnit:int = 0;
         var deathZone:DeathZone = null;
         var i:uint = 1;
         if(shellApi.checkEvent("dam_drained"))
         {
            i;
            while(i < 4)
            {
               clip = _hitContainer["hole" + i];
               _hitContainer.removeChild(clip);
               i++;
            }
         }
         else
         {
            bubble = BitmapUtils.createBitmapData(new Ring(5,7,1048575));
            blob = BitmapUtils.createBitmapData(new Blob(7,7167544));
            waterTop = int(Spatial(_waterEntity.get(Spatial)).y);
            emitterRateUnit = Math.floor(PerformanceUtils.qualityLevel / 30);
            i;
            while(i < 4)
            {
               clip = _hitContainer["hole" + i];
               if(PerformanceUtils.qualityLevel < 100)
               {
                  BitmapUtils.convertContainer(clip);
               }
               holeEntity = EntityUtils.createSpatialEntity(this,clip);
               MovieClip(EntityUtils.getDisplayObject(holeEntity)).gotoAndStop(1);
               holeEntity.add(new Id("hole" + i));
               _audioGroup.addAudioToEntity(holeEntity);
               holeEntity.add(new AudioRange(600,0.01,2));
               holeEntity.add(new Sleep(false,true));
               container = _hitContainer["bubbles" + i];
               emitter = new Emitter2D();
               emitter.counter = new ZeroCounter();
               emitter.addInitializer(new BitmapImage(bubble,true));
               emitter.addInitializer(new AlphaInit(0.5,0.75));
               emitter.addInitializer(new Lifetime(1,2));
               emitter.addInitializer(new Velocity(new RectangleZone(-150,-20,150,35)));
               emitter.addInitializer(new Position(new EllipseZone(new Point(0,0),4,3)));
               emitter.addAction(new Age(Quadratic.easeOut));
               emitter.addAction(new Move());
               emitter.addAction(new RandomDrift(130,15));
               emitter.addAction(new ScaleImage(0.7,1.5));
               emitter.addAction(new Fade(0.75,0));
               emitter.addAction(new Accelerate(0,-15));
               deathZone = new DeathZone(new RectangleZone(-40,waterTop - 1220,40,40),true);
               emitter.addAction(deathZone);
               EmitterCreator.create(this,container,emitter,0,0,holeEntity,"holeEmitter" + i);
               leak = new LeakComponent();
               leak.spawnY = holeEntity.get(Spatial).y;
               leak.bubbleEmitter = emitter;
               leak.deathZone = deathZone;
               leak.emitterRateUnit = emitterRateUnit;
               holeEntity.add(leak);
               i++;
            }
         }
      }
      
      private function setupLogs() : void
      {
         var entity:Entity = null;
         var hitEntity:Entity = null;
         var attackHitClip:DisplayObjectContainer = null;
         var edge:Edge = null;
         var followTarget:FollowTarget = null;
         var spatialAddition:SpatialAddition = null;
         var treeComponent:TreeLogComponent = null;
         var waterCollider:WaterCollider = null;
         var waveMotion:WaveMotion = null;
         var waveMotionData:WaveMotionData = null;
         var sleep:Sleep = null;
         var motion:Motion = null;
         var displayObject:DisplayObject = null;
         var stickyPlatform:StickyPlatform = null;
         var i:uint = 1;
         if(shellApi.checkEvent("dam_drained"))
         {
            i;
            while(i < 4)
            {
               _hitContainer.removeChild(_hitContainer["underHit" + i]);
               removeEntity(getEntityById("floatingLogHit" + i));
               removeEntity(getEntityById("floatingLog" + i));
               i++;
            }
         }
         else
         {
            i;
            while(i < 4)
            {
               entity = getEntityById("floatingLog" + i);
               hitEntity = getEntityById("floatingLogHit" + i);
               trace(hitEntity.getAll());
               attackHitClip = _hitContainer["underHit" + i];
               if(PerformanceUtils.qualityLevel < 100)
               {
                  BitmapUtils.createBitmapSprite(EntityUtils.getDisplayObject(entity));
               }
               hitEntity.remove(SceneCollider);
               hitEntity.remove(BitmapCollider);
               Platform(hitEntity.get(Platform)).top = true;
               waterCollider = new WaterCollider();
               waterCollider.density = 0.25;
               waterCollider.dampener = 0.12;
               hitEntity.add(waterCollider);
               if(PerformanceUtils.qualityLevel >= 100)
               {
                  waveMotionData = new WaveMotionData();
                  waveMotionData.property = "rotation";
                  waveMotionData.magnitude = 2;
                  waveMotionData.rate = 0.05;
                  waveMotionData.radians = 0;
                  waveMotion = new WaveMotion();
                  waveMotion.data.push(waveMotionData);
                  entity.add(waveMotion);
                  spatialAddition = new SpatialAddition();
                  entity.add(spatialAddition);
                  hitEntity.add(spatialAddition);
               }
               sleep = hitEntity.get(Sleep);
               sleep.sleeping = false;
               sleep.ignoreOffscreenSleep = true;
               motion = new Motion();
               motion.maxVelocity = new Point(Infinity,250);
               hitEntity.add(motion);
               edge = new Edge();
               displayObject = EntityUtils.getDisplayObject(hitEntity);
               edge.unscaled = displayObject.getBounds(displayObject);
               hitEntity.add(edge);
               stickyPlatform = new StickyPlatform();
               hitEntity.add(stickyPlatform);
               followTarget = new FollowTarget(hitEntity.get(Spatial));
               followTarget.offset = new Point(0,edge.unscaled.bottom * Spatial(hitEntity.get(Spatial)).scaleY / 2);
               EntityUtils.createSpatialEntity(this,attackHitClip).add(followTarget);
               treeComponent = new TreeLogComponent();
               treeComponent.hit = attackHitClip;
               hitEntity.add(treeComponent);
               EntityUtils.addParentChild(entity,hitEntity);
               EntityUtils.addParentChild(hitEntity,_waterEntity);
               i++;
            }
         }
      }
      
      private function setupDam() : void
      {
         var shakeMotion:ShakeMotion = null;
         var damEntity:Entity = null;
         var damControl:DamControlComponent = null;
         var damClip:DisplayObject = _hitContainer["damSide"];
         DisplayUtils.moveToTop(damClip);
         damClip = this.createBitmapSprite(damClip);
         var battleZone:Entity = getEntityById("battleZone");
         if(shellApi.checkEvent("dam_drained"))
         {
            removeEntity(getEntityById("beaverWalls"));
            removeEntity(battleZone);
         }
         else
         {
            Zone(battleZone.get(Zone)).exitted.add(restoreZoom);
            _dam = EntityUtils.createSpatialEntity(this,damClip);
            shakeMotion = new ShakeMotion(new RectangleZone(-25,-1,25,1));
            shakeMotion.active = false;
            _dam.add(shakeMotion).add(new SpatialAddition());
            damEntity = getEntityById("leakTrigger");
            damEntity.add(new DamTriggerPlatformComponent());
            _audioGroup.addAudioToEntity(damEntity);
            damControl = new DamControlComponent();
            damControl.waterSpatial = _waterEntity.get(Spatial);
            damEntity.add(damControl);
         }
      }
      
      private function noticeHook(zoneId:String = null, colliderId:String = null) : void
      {
         var audio:Audio = null;
         var beaver:Entity = null;
         var number:int = 0;
         var hook:Entity = getEntityById("hook");
         if(hook == null)
         {
            return;
         }
         var targetSpatial:TargetSpatial = _cameraEntity.get(TargetSpatial);
         targetSpatial.target = hook.get(Spatial);
         SceneUtil.lockInput(this);
         SceneUtil.addTimedEvent(this,new TimedEvent(1.5,1,niceHook));
         for(number = 1; number < 3; )
         {
            beaver = getEntityById("beaver" + number);
            if(beaver != null)
            {
               audio = beaver.get(Audio);
               audio.playCurrentAction("alert");
            }
            number++;
         }
      }
      
      private function niceHook() : void
      {
         var dialog:Dialog = player.get(Dialog);
         var targetSpatial:TargetSpatial = _cameraEntity.get(TargetSpatial);
         targetSpatial.target = player.get(Spatial);
         if(!shellApi.checkEvent("dam_drained"))
         {
            dialog.sayById("noticeHook");
            dialog.complete.addOnce(renewedPurpose);
         }
         else if(getEntityById("hook") != null)
         {
            dialog.sayById("nothingStoppingMe");
            SceneUtil.lockInput(this,false);
         }
         else
         {
            renewedPurpose();
         }
      }
      
      private function renewedPurpose(dialogData:DialogData = null) : void
      {
         SceneUtil.lockInput(this,false);
         MotionControl(player.get(MotionControl)).inputStateDown = false;
      }
      
      private function hitDam() : void
      {
         var camera:Camera = _cameraEntity.get(Camera);
         var targetSpatial:TargetSpatial = _cameraEntity.get(TargetSpatial);
         var platformEntity:Entity = getEntityById("leakTrigger");
         var audio:Audio = platformEntity.get(Audio);
         audio.playCurrentAction("hit");
         if(targetSpatial.target == player.get(Spatial))
         {
            setCameraZoom(0.75,0.025,_zoomSpatial);
         }
         var shakeMotion:ShakeMotion = _dam.get(ShakeMotion);
         shakeMotion.active = true;
         SceneUtil.addTimedEvent(this,new TimedEvent(0.25,1,endShake));
         if(_firstHit)
         {
            CharUtils.moveToTarget(player,1840,780,true,sayDialog);
            SceneUtil.lockInput(this);
         }
      }
      
      private function sayDialog(... args) : void
      {
         CharUtils.setDirection(player,true);
         var dialog:Dialog = player.get(Dialog);
         dialog.sayById("waterLeaking");
         dialog.complete.addOnce(Command.create(startBeaver,1));
         dialog.complete.addOnce(stopThem);
      }
      
      private function stopThem(... args) : void
      {
         _firstHit = false;
         var dialog:Dialog = player.get(Dialog);
         dialog.sayById("stopThem");
         dialog.complete.addOnce(Command.create(startBeaver,2));
         CharUtils.lockControls(player,false,false);
         SceneUtil.lockInput(this,false);
      }
      
      private function startBeaver(dialog:DialogData, num:int) : void
      {
         var beaverEntity:Entity = getEntityById("beaver" + num);
         Motion(beaverEntity.get(Motion)).zeroMotion();
         var beaverC:BeaverComponent = beaverEntity.get(BeaverComponent);
         beaverC.state = "idle";
      }
      
      private function endShake() : void
      {
         var shakeMotion:ShakeMotion = _dam.get(ShakeMotion);
         var spatialAddition:SpatialAddition = _dam.get(SpatialAddition);
         shakeMotion.active = false;
         spatialAddition.x = spatialAddition.y = 0;
      }
      
      private function setCameraZoom(scaleTarget:Number, rate:Number, target:Spatial) : void
      {
         var camera:Camera = _cameraEntity.get(Camera);
         var targetSpatial:TargetSpatial = _cameraEntity.get(TargetSpatial);
         camera.scaleTarget = scaleTarget;
         camera.rate = rate;
         targetSpatial.target = target;
      }
      
      private function restoreZoom(zoneId:String = null, colliderId:String = null) : void
      {
         if(!shellApi.checkEvent("dam_drained") && !_firstHit)
         {
            Zone(getEntityById("battleZone").get(Zone)).entered.add(reEnterBattle);
         }
         setCameraZoom(_defaultCameraZoom,0.2,player.get(Spatial));
      }
      
      private function reEnterBattle(zoneId:String = null, colliderId:String = null) : void
      {
         setCameraZoom(0.75,0.025,_zoomSpatial);
      }
      
      private function endPuzzle() : void
      {
         var i:int = 0;
         var weed:Entity = null;
         var weedSpatial:Spatial = null;
         var camera:Camera = _cameraEntity.get(Camera);
         var dialog:Dialog = player.get(Dialog);
         setCameraZoom(_defaultCameraZoom,0.2,player.get(Spatial));
         shellApi.triggerEvent("dam_drained",true);
         dialog.sayById("wonPuzzle");
         dialog.complete.add(renewedPurpose);
         DamControlSystem(getSystem(DamControlSystem)).drainRate = 50;
         var entity:Entity = getEntityById("beaverWalls");
         removeEntity(entity);
         var battleZoneEntity:Entity = getEntityById("battleZone");
         var battleZone:Zone = battleZoneEntity.get(Zone);
         battleZone.entered.removeAll();
         battleZone.exitted.removeAll();
         removeEntity(battleZoneEntity);
         for(i = 1; i < 6; )
         {
            if(i < 4)
            {
               removeEntity(getEntityById("hole" + i));
            }
            weed = getEntityById("weed" + i);
            if(weed != null)
            {
               weedSpatial = weed.get(Spatial);
               TweenUtils.entityTo(weed,Spatial,2,{
                  "scaleY":-1,
                  "y":weedSpatial.y + weedSpatial.height,
                  "ease":Linear.easeNone
               });
            }
            i++;
         }
         SceneUtil.addTimedEvent(this,new TimedEvent(5,1,removePuzzleEntities));
      }
      
      private function removePuzzleEntities() : void
      {
         var number:int = 0;
         removeEntity(getEntityById("waterHit"));
         for(number = 1; number < 4; )
         {
            _hitContainer.removeChild(_hitContainer["underHit" + number]);
            removeEntity(getEntityById("floatingLogHit" + number));
            removeEntity(getEntityById("floatingLog" + number));
            number++;
         }
         super.removeEntity(super.getEntityById("beaver1"));
         super.removeEntity(super.getEntityById("beaver2"));
      }
   }
}

