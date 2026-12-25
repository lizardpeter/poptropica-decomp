package game.scenes.carrot.smelter
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   import engine.components.Tween;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.ColorTransform;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import game.components.Emitter;
   import game.components.entity.Sleep;
   import game.components.hit.Mover;
   import game.components.hit.Wall;
   import game.components.motion.ShakeMotion;
   import game.components.timeline.Timeline;
   import game.creators.entity.EmitterCreator;
   import game.creators.scene.HitCreator;
   import game.data.TimedEvent;
   import game.data.display.BitmapWrapper;
   import game.data.scene.hit.HazardHitData;
   import game.managers.EntityPool;
   import game.scene.template.AudioGroup;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.carrot.CarrotEvents;
   import game.scenes.carrot.processing.Processing;
   import game.scenes.carrot.smelter.components.Conveyor;
   import game.scenes.carrot.smelter.components.ConveyorControlComponent;
   import game.scenes.carrot.smelter.components.Molten;
   import game.scenes.carrot.smelter.components.PressedLeadComponent;
   import game.scenes.carrot.smelter.components.Smasher;
   import game.scenes.carrot.smelter.systems.ConveyorSystem;
   import game.scenes.carrot.smelter.systems.MoltenSystem;
   import game.scenes.carrot.smelter.systems.PressedLeadSystem;
   import game.scenes.carrot.smelter.systems.SmasherSystem;
   import game.systems.motion.ShakeMotionSystem;
   import game.systems.timeline.TimelineClipSystem;
   import game.util.CharUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.MotionUtils;
   import game.util.PerformanceUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   import org.flintparticles.common.counters.TimePeriod;
   import org.flintparticles.twoD.emitters.Emitter2D;
   import org.flintparticles.twoD.zones.RectangleZone;
   import org.osflash.signals.Signal;
   
   public class Smelter extends PlatformerGameScene
   {
      
      private var _events:CarrotEvents;
      
      private var _rods:Vector.<Entity>;
      
      public var _conveyorControl:ConveyorControlComponent;
      
      private var _entityPool:EntityPool;
      
      private var _total:Dictionary;
      
      private var _cameraEntity:Entity;
      
      private var _squished:Boolean;
      
      private var _highQuality:Boolean;
      
      private var _waitForPhoto:Boolean = false;
      
      private var _canUnloadScene:Signal;
      
      public function Smelter()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/carrot/smelter/";
         super.init(container);
         _entityPool = new EntityPool();
         _total = new Dictionary();
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         var audioGroup:AudioGroup = null;
         var number:int = 0;
         var squirter:Entity = null;
         var smasher:Smasher = null;
         var i:int = 0;
         super.loaded();
         _events = super.events as CarrotEvents;
         _rods = new Vector.<Entity>();
         _conveyorControl = new ConveyorControlComponent();
         _conveyorControl.moving = false;
         _conveyorControl.stopped = false;
         _squished = false;
         setupConveyor();
         setupSmashers();
         createMolten();
         for(number = 0; number < 2; )
         {
            squirter = EntityUtils.createSpatialEntity(this,super._hitContainer["squirter" + (number + 1)]);
            squirter.add(new Id("squirter" + (number + 1)));
            audioGroup = super.getGroupById("audioGroup") as AudioGroup;
            audioGroup.addAudioToEntity(squirter);
            number++;
         }
         _highQuality = PerformanceUtils.qualityLevel < 100 ? false : true;
         if(_highQuality)
         {
            addSystem(new ShakeMotionSystem());
         }
         var smasherSystem:SmasherSystem = new SmasherSystem();
         smasherSystem._squished.add(squishPlayer);
         smasherSystem._unsquished.add(unsquishPlayer);
         super.addSystem(new TimelineClipSystem());
         super.addSystem(new ConveyorSystem(_conveyorControl));
         super.addSystem(smasherSystem);
         super.addSystem(new PressedLeadSystem(_conveyorControl,_entityPool,_total));
         super.addSystem(new MoltenSystem(_conveyorControl,_entityPool,_total));
         _total["molten"] = 0;
         _total["leadInner"] = 0;
         _total["leadOutter"] = 0;
         for(i = 0; i < _rods.length; )
         {
            smasher = _rods[i].get(Smasher);
            Timeline(_rods[i].get(Timeline)).gotoAndStop("start_up");
            smasher.state = "pause_down";
            i++;
         }
         SceneUtil.addTimedEvent(this,new TimedEvent(1,1,mainHandler));
      }
      
      private function loadProcessing(... args) : void
      {
         shellApi.loadScene(Processing,1166,1400);
      }
      
      private function setupConveyor() : void
      {
         var gear:Entity = null;
         var belt:Entity = null;
         var conveyor:Conveyor = null;
         var number:int = 0;
         for(number = 0; number < 11; )
         {
            gear = EntityUtils.createMovingEntity(this,super._hitContainer["gear" + (number + 1)]);
            conveyor = new Conveyor();
            conveyor.gears = true;
            conveyor.motion = gear.get(Motion);
            gear.add(conveyor);
            number++;
         }
         conveyor = new Conveyor();
         conveyor.gears = false;
         belt = super.getEntityById("conveyorBelt");
         belt.add(conveyor);
         conveyor.mover = belt.get(Mover);
         var audioGroup:AudioGroup = super.getGroupById("audioGroup") as AudioGroup;
         audioGroup.addAudioToEntity(belt);
      }
      
      private function setupSmashers() : void
      {
         var number:int = 0;
         var cap:Entity = null;
         var wall:Entity = null;
         var timeClipSys:TimelineClipSystem = null;
         var movieClip:MovieClip = null;
         var rod:Entity = null;
         var smasher:Smasher = null;
         var timeline:Timeline = null;
         for(number = 0; number < 2; )
         {
            timeClipSys = new TimelineClipSystem();
            movieClip = super._hitContainer["smasher" + (number + 1)] as MovieClip;
            rod = TimelineUtils.convertClip(movieClip);
            smasher = new Smasher();
            if(number == 1)
            {
               smasher.innerSmasher = false;
            }
            timeline = rod.get(Timeline);
            timeline.labelReached.add(Command.create(labelHandler,rod));
            cap = EntityUtils.createMovingEntity(this,super._hitContainer["ceiling" + (number + 1)]);
            smasher.capSpatial = cap.get(Spatial);
            smasher.capMotion = cap.get(Motion);
            wall = EntityUtils.createMovingEntity(this,super._hitContainer["wall" + (number + 1)]);
            wall.add(new Wall());
            smasher.wallSpatial = wall.get(Spatial);
            smasher.wallMotion = wall.get(Motion);
            Display(cap.get(Display)).visible = false;
            Display(wall.get(Display)).visible = false;
            rod.add(smasher);
            super.addEntity(rod);
            _rods.push(rod);
            number++;
         }
         super._hitContainer.swapChildren(Display(shellApi.player.get(Display)).displayObject,super._hitContainer["playerEmpty"]);
      }
      
      private function labelHandler(label:String, rod:Entity) : void
      {
         var entity:Entity = null;
         var lead:PressedLeadComponent = null;
         var sleep:Sleep = null;
         var timeline:Timeline = rod.get(Timeline);
         var smasher:Smasher = rod.get(Smasher);
         switch(label)
         {
            case "pause_down":
               if(timeline.paused == false)
               {
                  timeline.paused = true;
                  smasher.state = "pause_down";
                  _conveyorControl.stopped = true;
                  if(smasher.innerSmasher)
                  {
                     entity = _entityPool.request("leadInner");
                     _total["leadInner"]++;
                  }
                  else
                  {
                     entity = _entityPool.request("leadOutter");
                     _total["leadOutter"]++;
                  }
                  lead = entity.get(PressedLeadComponent);
                  sleep = entity.get(Sleep);
                  sleep.sleeping = false;
                  EntityUtils.position(entity,lead.startX,lead.startY);
                  if(_highQuality)
                  {
                     shakeScene();
                  }
               }
               break;
            case "pause_up":
               if(timeline.paused == false)
               {
                  timeline.paused = true;
                  smasher.state = "pause_up";
               }
         }
      }
      
      private function smashDown() : void
      {
         var smasher:Smasher = null;
         var i:int = 0;
         for(i = 0; i < _rods.length; )
         {
            super.shellApi.triggerEvent("smasher_hit");
            smasher = _rods[i].get(Smasher);
            smasher.state = "start_down";
            Timeline(_rods[i].get(Timeline)).paused = false;
            i++;
         }
         mainHandler("down");
      }
      
      private function squishPlayer() : void
      {
         super.shellApi.triggerEvent("squished");
         if(!super.shellApi.player.get(Tween))
         {
            super.player.add(new Tween());
         }
      }
      
      private function unsquishPlayer() : void
      {
         var spatial:Spatial = super.player.get(Spatial);
         spatial.scaleY = 0.05;
         SceneUtil.addTimedEvent(this,new TimedEvent(2,1,returnOriginal));
      }
      
      private function returnOriginal() : void
      {
         var spatial:Spatial = super.player.get(Spatial);
         var tween:Tween = player.get(Tween);
         if(tween)
         {
            trace(tween.getTweenByName("teleport"));
            if(!tween.getTweenByName("teleport"))
            {
               tween = new Tween();
               tween.to(spatial,2,{"scaleY":0.36});
               super.player.add(tween);
            }
         }
         CharUtils.lockControls(super.player,false,false);
         super.shellApi.triggerEvent("unsquished");
         _squished = false;
      }
      
      public function createMolten() : void
      {
         var clip:MovieClip = null;
         var entity:Entity = null;
         var wrapper:BitmapWrapper = null;
         var molten:Molten = null;
         var lead:PressedLeadComponent = null;
         var hitData:HazardHitData = null;
         var sleep:Sleep = null;
         var sparks:Sparks = null;
         var outter:int = 0;
         var inner:int = 0;
         var hex:uint = 0;
         var startX:Array = [797,1475];
         var startY:Number = 527;
         var hitCreator:HitCreator = new HitCreator();
         clip = _hitContainer["molten"];
         for(outter = 0; outter < 20; )
         {
            startY -= 1;
            for(inner = 0; inner < 2; )
            {
               wrapper = DisplayUtils.convertToBitmapSprite(clip,null,1,false,_hitContainer["emptyMolten"]);
               wrapper.sprite.x = startX[inner];
               wrapper.sprite.y = startY;
               if(Math.random() < 0.5)
               {
                  wrapper.sprite.scaleX = wrapper.sprite.scaleY -= Math.random() * 0.15;
               }
               else
               {
                  wrapper.sprite.scaleX = wrapper.sprite.scaleY += Math.random() * 0.15;
               }
               wrapper.sprite.alpha = 1;
               entity = EntityUtils.createMovingEntity(this,wrapper.sprite,_hitContainer["emptyMolten"]);
               entity.add(new Id("molten" + outter + "." + inner));
               sleep = new Sleep();
               sleep.sleeping = true;
               sleep.ignoreOffscreenSleep = true;
               entity.add(sleep);
               hitData = new HazardHitData();
               hitData.knockBackVelocity = new Point(1000,500);
               hitCreator.makeHit(entity,"hazard",hitData,this);
               molten = new Molten();
               molten.startX = startX[inner];
               molten.startY = startY;
               molten.originColor = wrapper.sprite.transform.colorTransform;
               hex = 12648448;
               molten.redColor = new ColorTransform(1,0,0,1,0,0);
               molten.redColor.redOffset = hex >> 16 & 0xC1;
               molten.redColor.greenOffset = hex >> 8 & 0;
               molten.redColor.blueOffset = hex & 0;
               hex = 16777215;
               molten.whiteColor = new ColorTransform(1,1,1,1,0);
               molten.whiteColor.redOffset = hex >> 16 & 0xFF;
               molten.whiteColor.greenOffset = hex >> 8 & 0xFF;
               molten.whiteColor.blueOffset = hex & 0xFF;
               entity.add(molten);
               _entityPool.release(entity,"molten");
               inner++;
            }
            outter++;
         }
         startX = [500,1130];
         startY = 753;
         clip = _hitContainer["sheetMetal"];
         for(inner = 0; inner < 5; )
         {
            wrapper = DisplayUtils.convertToBitmapSprite(clip,null,1,false,_hitContainer["leadEmpty"]);
            wrapper.sprite.x = startX[0];
            wrapper.sprite.y = startY;
            wrapper.sprite.alpha = 1;
            entity = EntityUtils.createMovingEntity(this,wrapper.sprite,_hitContainer["leadEmpty"]);
            entity.add(new Id("leadInner" + inner));
            sleep = new Sleep();
            sleep.sleeping = true;
            sleep.ignoreOffscreenSleep = true;
            entity.add(sleep);
            lead = new PressedLeadComponent();
            lead.innerSide = true;
            lead.startY = startY;
            lead.startX = startX[0];
            entity.add(lead);
            _entityPool.release(entity,"leadInner");
            inner++;
         }
         for(inner = 0; inner < 10; )
         {
            wrapper = DisplayUtils.convertToBitmapSprite(clip,null,1,false,_hitContainer["leadEmpty"]);
            wrapper.sprite.x = startX[1];
            wrapper.sprite.y = startY;
            wrapper.sprite.alpha = 1;
            entity = EntityUtils.createMovingEntity(this,wrapper.sprite,_hitContainer["leadEmpty"]);
            entity.add(new Id("leadOutter" + inner));
            sleep = new Sleep();
            sleep.sleeping = true;
            sleep.ignoreOffscreenSleep = true;
            entity.add(sleep);
            lead = new PressedLeadComponent();
            lead.innerSide = false;
            lead.startY = startY;
            lead.startX = startX[1];
            entity.add(lead);
            _entityPool.release(entity,"leadOutter");
            inner++;
         }
         for(outter = 0; outter < 2; )
         {
            sparks = new Sparks();
            sparks.init();
            entity = EmitterCreator.create(this,super._hitContainer["sparks" + outter],sparks,0,10,null,"sparks" + outter);
            outter++;
         }
      }
      
      public function spawnMolten() : void
      {
         var entity:Entity = null;
         var sleep:Sleep = null;
         var motion:Motion = null;
         var molten:Molten = null;
         var number:int = 0;
         var spatial:Spatial = null;
         for(number = 0; number < 10; )
         {
            entity = _entityPool.request("molten");
            if(entity != null)
            {
               _total["molten"]++;
               molten = entity.get(Molten);
               molten.state = "falling";
               sleep = entity.get(Sleep);
               sleep.sleeping = false;
               spatial = entity.get(Spatial);
               spatial.y = spatial.y - number * 20;
               motion = entity.get(Motion);
               motion.velocity = new Point(0,200);
               motion.acceleration.y = MotionUtils.GRAVITY / 2;
            }
            number++;
         }
         beginSparks();
      }
      
      private function shakeScene() : void
      {
         if(!_cameraEntity)
         {
            _cameraEntity = getEntityById("camera");
         }
         var shake:ShakeMotion = new ShakeMotion(new RectangleZone(-10,-10,10,10));
         _cameraEntity.add(shake).add(new SpatialAddition());
         shake.active = true;
         SceneUtil.addTimedEvent(this,new TimedEvent(1,1,endShake));
      }
      
      private function endShake() : void
      {
         if(!_cameraEntity)
         {
            _cameraEntity = getEntityById("camera");
         }
         var shake:ShakeMotion = _cameraEntity.get(ShakeMotion);
         var spatialAddition:SpatialAddition = _cameraEntity.get(SpatialAddition);
         spatialAddition.x = 0;
         spatialAddition.y = 0;
         shake.active = false;
      }
      
      public function mainHandler(label:String = "up") : void
      {
         var i:int = 0;
         var j:int = 0;
         var smasherSpatial:* = null;
         var leadSpatial:* = null;
         var smasher:Smasher = null;
         switch(label)
         {
            case "down":
               super.shellApi.triggerEvent("conveyor_stop");
               _conveyorControl.moving = false;
               SceneUtil.addTimedEvent(this,new TimedEvent(0.75,1,mainHandler));
               break;
            case "up":
               super.shellApi.triggerEvent("conveyor_start");
               for(i = 0; i < _rods.length; )
               {
                  smasher = _rods[i].get(Smasher);
                  smasher.state = "start_up";
                  Timeline(_rods[i].get(Timeline)).paused = false;
                  i++;
               }
               _conveyorControl.moving = true;
               _conveyorControl.stopped = false;
               SceneUtil.addTimedEvent(this,new TimedEvent(3,1,spawnMolten));
         }
      }
      
      private function beginSparks() : void
      {
         var sparks:Emitter2D = null;
         var emitter:Emitter = null;
         var entity:Entity = null;
         var number:int = 0;
         for(number = 0; number < 2; )
         {
            entity = getEntityById("sparks" + number);
            emitter = entity.get(Emitter);
            sparks = emitter.emitter;
            sparks.counter = new TimePeriod(20,1);
            number++;
         }
         SceneUtil.addTimedEvent(this,new TimedEvent(2,1,smashDown));
      }
   }
}

