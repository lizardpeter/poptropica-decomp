package game.scenes.ghd.outerSpace
{
   import ash.core.Entity;
   import com.greensock.easing.Linear;
   import engine.components.Audio;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Motion;
   import engine.components.MotionBounds;
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   import engine.components.Tween;
   import engine.creators.InteractionCreator;
   import engine.util.Command;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.filters.BlurFilter;
   import flash.geom.ColorTransform;
   import flash.geom.Point;
   import game.components.audio.HitAudio;
   import game.components.entity.character.Player;
   import game.components.entity.collider.BitmapCollider;
   import game.components.entity.collider.RadialCollider;
   import game.components.entity.collider.SceneCollider;
   import game.components.entity.collider.ZoneCollider;
   import game.components.hit.CurrentHit;
   import game.components.motion.AccelerateToTargetRotation;
   import game.components.motion.Edge;
   import game.components.motion.MotionControl;
   import game.components.motion.MotionControlBase;
   import game.components.motion.MotionTarget;
   import game.components.motion.Navigation;
   import game.components.motion.TargetEntity;
   import game.components.motion.WaveMotion;
   import game.components.scene.Vehicle;
   import game.creators.entity.EmitterCreator;
   import game.creators.ui.ButtonCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.data.WaveMotionData;
   import game.scene.template.AudioGroup;
   import game.scene.template.GameScene;
   import game.scenes.ghd.GalacticHotDogEvents;
   import game.scenes.ghd.barren1.Barren1;
   import game.scenes.ghd.lostTriangle.LostTriangle;
   import game.scenes.ghd.mushroom1.Mushroom1;
   import game.scenes.ghd.prehistoric1.Prehistoric1;
   import game.scenes.ghd.shared.PlanetGenerator;
   import game.scenes.ghd.shared.RandomBMD;
   import game.scenes.ghd.shared.StarData;
   import game.scenes.ghd.shared.popups.galaxyMap.GalaxyMap;
   import game.systems.input.MotionControlInputMapSystem;
   import game.systems.motion.AccelerateToTargetRotationSystem;
   import game.systems.motion.DestinationSystem;
   import game.systems.motion.MotionControlBaseSystem;
   import game.systems.motion.MotionTargetSystem;
   import game.systems.motion.MoveToTargetSystem;
   import game.systems.motion.NavigationSystem;
   import game.systems.motion.RotateToTargetSystem;
   import game.systems.motion.TargetEntitySystem;
   import game.systems.motion.VehicleMotionSystem;
   import game.systems.motion.WaveMotionSystem;
   import game.systems.timeline.BitmapSequenceSystem;
   import game.systems.timeline.TimelineClipSystem;
   import game.systems.timeline.TimelineControlSystem;
   import game.systems.ui.ButtonSystem;
   import game.ui.hud.Hud;
   import game.util.AudioUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import game.util.Utils;
   import org.flintparticles.common.actions.Age;
   import org.flintparticles.common.actions.ColorChange;
   import org.flintparticles.common.actions.Fade;
   import org.flintparticles.common.actions.ScaleImage;
   import org.flintparticles.common.counters.Random;
   import org.flintparticles.common.displayObjects.Blob;
   import org.flintparticles.common.initializers.ImageClass;
   import org.flintparticles.common.initializers.Lifetime;
   import org.flintparticles.twoD.actions.Move;
   import org.flintparticles.twoD.actions.RandomDrift;
   import org.flintparticles.twoD.emitters.Emitter2D;
   
   public class OuterSpace extends GameScene
   {
      
      public const MIN_NUM_PLANETS:uint = 4;
      
      public const MAX_NUM_PLANETS:uint = 20;
      
      public const LAND_COLORS:Array = [4287277904,4288137426,4292784235,4292956177,4289495762,4286867767,4291284673,4283995426,4290688137,4285624405,4283983482];
      
      public const WATER_COLORS:Array = [4281296256,4286298566,4292246851,4283245077,4285880512,4284827950,4288587929,4290105412,4282231249,4288320116,4287401634];
      
      public const LAND_BLUR:BlurFilter = new BlurFilter(2,2,3);
      
      public const PLANET_DIAMETER:uint = 150;
      
      public const BASE_ORBIT_RADIUS:Number = 250;
      
      public const NUM_STARS:uint = 200;
      
      public var galaxySeed:uint;
      
      public var planetDagger:uint;
      
      public var planetHumphree:uint;
      
      public var planetCosmoe:uint;
      
      public var star:StarData;
      
      private var information:MovieClip;
      
      private var scanning:Boolean = false;
      
      private var ghdEvents:GalacticHotDogEvents;
      
      private var _events:GalacticHotDogEvents;
      
      public function OuterSpace()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/ghd/outerSpace/";
         _events = new GalacticHotDogEvents();
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         shellApi.setUserField("current_planet","OuterSpace",shellApi.island,true);
         this.ghdEvents = this.events as GalacticHotDogEvents;
         this.addSystem(new VehicleMotionSystem(),15);
         this.addSystem(new RotateToTargetSystem(),10);
         this.addSystem(new MoveToTargetSystem(super.shellApi.viewportWidth,super.shellApi.viewportHeight),7);
         this.addSystem(new MotionControlInputMapSystem(),2);
         this.addSystem(new MotionTargetSystem(),10);
         this.addSystem(new MotionControlBaseSystem(),10);
         this.addSystem(new AccelerateToTargetRotationSystem(),10);
         this.addSystem(new NavigationSystem(),2);
         this.addSystem(new DestinationSystem(),2);
         this.addSystem(new TargetEntitySystem(),2);
         this.addSystem(new ButtonSystem());
         this.addSystem(new BitmapSequenceSystem());
         this.addSystem(new TimelineControlSystem());
         this.addSystem(new TimelineClipSystem());
         this.addSystem(new WaveMotionSystem());
         this.setupHUD();
         this.setupStars();
         this.setupWisps();
         this.setupSun();
         this.setupPlanets();
         this.setupPlayerShip();
         this.setupLostTriangle();
         this.setupInformationBar();
         this.setupGalaxyMapButton();
      }
      
      private function setupHUD() : void
      {
         var hud:Hud = new shellApi.islandManager.hudGroupClass(this.overlayContainer);
         hud.ready.addOnce(this.onHUDReady);
         this.addChildGroup(hud);
      }
      
      private function onHUDReady(hud:Hud) : void
      {
         hud.disableButton("Costumizer");
         hud.disableButton("Inventory");
      }
      
      private function setupSun() : void
      {
         var color:ColorTransform = null;
         var background:MovieClip = this._hitContainer["space"]["background"];
         var sunClip:MovieClip = this._hitContainer["sun"];
         sunClip.x = background.width / 2;
         sunClip.y = background.height / 2;
         color = sunClip["circle"]["color"].transform.colorTransform;
         color.color = star ? star.color : 16777215;
         sunClip["circle"]["color"].transform.colorTransform = color;
         color = sunClip["glow"]["color"].transform.colorTransform;
         color.color = star ? star.color : 16777215;
         sunClip["glow"]["color"].transform.colorTransform = color;
         var sun:Entity = EntityUtils.createSpatialEntity(this,sunClip);
         var sunSphere:Entity = EntityUtils.createMovingEntity(this,sunClip["circle"]);
         Motion(sunSphere.get(Motion)).rotationVelocity = 20;
         var sunGlow:Entity = EntityUtils.createSpatialEntity(this,sunClip["glow"]);
         sunGlow.add(new SpatialAddition());
         var waveMotion:WaveMotion = new WaveMotion();
         waveMotion.add(new WaveMotionData("scaleX",0.05,3,"sin",0,true));
         waveMotion.add(new WaveMotionData("scaleY",0.05,3,"sin",1,true));
         waveMotion.add(new WaveMotionData("rotation",5,3,"sin",0,true));
         sunGlow.add(waveMotion);
      }
      
      private function setupLostTriangle() : void
      {
         var reference:MovieClip = null;
         var index:int = 0;
         var sprite:Sprite = null;
         var debris:Entity = null;
         var motion:Motion = null;
         var magnitude:Number = NaN;
         var radians:Number = NaN;
         var rate:Number = NaN;
         var wave:WaveMotion = null;
         var triangle:Entity = null;
         var interaction:Interaction = null;
         var triangleClip:MovieClip = this._hitContainer["triangle"];
         if(this.shellApi.checkEvent("looking_for_lost_triangle") && this.star && this.star.x == 529 && this.star.x == 529)
         {
            this.addSystem(new WaveMotionSystem());
            reference = triangleClip["debris"];
            for(index = 0; index < 8; )
            {
               reference.gotoAndStop(index + 1);
               sprite = this.createBitmapSprite(reference,1,null,true,0,null,false);
               debris = EntityUtils.createMovingEntity(this,sprite,triangleClip);
               motion = debris.get(Motion);
               motion.rotationVelocity = Utils.randNumInRange(-100,100);
               magnitude = Utils.randNumInRange(50,150);
               radians = Utils.randNumInRange(0,3.141592653589793 * 2);
               rate = Utils.randNumInRange(0.1,1);
               wave = new WaveMotion();
               wave.add(new WaveMotionData("x",magnitude,rate,"cos",radians,true));
               wave.add(new WaveMotionData("y",magnitude,rate,"sin",radians,true));
               debris.add(wave);
               debris.add(new SpatialAddition());
               index++;
            }
            triangle = EntityUtils.createSpatialEntity(this,triangleClip);
            interaction = InteractionCreator.addToEntity(triangle,["click"]);
            interaction.click.add(loadLostTriangle);
            ToolTipCreator.addToEntity(triangle);
            reference.parent.removeChild(reference);
         }
         else
         {
            triangleClip.parent.removeChild(triangleClip);
         }
      }
      
      private function loadLostTriangle(entity:Entity) : void
      {
         this.shellApi.loadScene(LostTriangle);
      }
      
      private function setupStars() : void
      {
         var index:int = 0;
         var bitmap:Bitmap = null;
         var space:MovieClip = this._hitContainer["space"];
         var background:MovieClip = space["background"];
         var stars:MovieClip = space["stars"];
         var star:MovieClip = space["star"];
         stars.mouseChildren = false;
         stars.mouseEnabled = false;
         for(index = 0; index < 200; )
         {
            star.gotoAndStop(Utils.randInRange(1,star.totalFrames));
            bitmap = this.createBitmap(star,1,null,true,0,false);
            bitmap.rotation = Utils.randNumInRange(0,360);
            bitmap.x = Utils.randNumInRange(0,background.width) - bitmap.width / 2;
            bitmap.y = Utils.randNumInRange(0,background.height) - bitmap.height / 2;
            stars.addChild(bitmap);
            index++;
         }
         star.parent.removeChild(star);
      }
      
      private function setupWisps() : void
      {
         var index:int = 0;
         var bitmap:Bitmap = null;
         var space:MovieClip = this._hitContainer["space"];
         var background:MovieClip = space["background"];
         var wisps:MovieClip = space["wisps"];
         var wisp:MovieClip = space["wisp"];
         wisps.mouseChildren = false;
         wisps.mouseEnabled = false;
         for(index = 0; index < 50; )
         {
            wisp.gotoAndStop(Utils.randInRange(1,wisp.totalFrames));
            bitmap = this.createBitmap(wisp,1,null,true,0,false);
            bitmap.rotation = Utils.randNumInRange(0,360);
            bitmap.x = Utils.randNumInRange(0,background.width) - bitmap.width / 2;
            bitmap.y = Utils.randNumInRange(0,background.height) - bitmap.height / 2;
            wisps.addChild(bitmap);
            index++;
         }
         wisp.parent.removeChild(wisp);
      }
      
      private function setupPlanets() : void
      {
         var index:int = 0;
         var radians:Number = NaN;
         var length:Number = NaN;
         var x:int = 0;
         var y:int = 0;
         var planetSeed:uint = 0;
         var sprite:Sprite = null;
         var entity:Entity = null;
         var interaction:Interaction = null;
         var space:MovieClip = this._hitContainer["space"];
         var background:MovieClip = space["background"];
         var sun:MovieClip = this._hitContainer["sun"];
         space.mouseChildren = true;
         background.mouseEnabled = false;
         background.mouseChildren = false;
         var systemSeed:uint = this.galaxySeed;
         if(this.star)
         {
            systemSeed += star.x + star.y;
         }
         var data:BitmapData = new BitmapData(20 + 1,2,false,0);
         data.noise(systemSeed);
         var numPlanets:uint = uint(RandomBMD.integer(data,20,0,4,20));
         var planetGenerator:PlanetGenerator = new PlanetGenerator();
         for(index = numPlanets - 1; index > -1; )
         {
            radians = RandomBMD.number(data,index,0,0,3.141592653589793 * 2);
            length = RandomBMD.number(data,index,1,310,1400);
            x = 1500 + length * Math.cos(radians);
            y = 1500 + length * Math.sin(radians);
            planetSeed = systemSeed + x + y;
            sprite = planetGenerator.create(planetSeed);
            sprite.x = x;
            sprite.y = y;
            space.addChild(sprite);
            this.checkPlanetForFriend(planetSeed,sprite);
            entity = EntityUtils.createSpatialEntity(this,sprite);
            interaction = InteractionCreator.addToEntity(entity,["click"]);
            interaction.click.add(onPlanetClick);
            ToolTipCreator.addToEntity(entity);
            index--;
         }
      }
      
      private function checkPlanetForFriend(planetSeed:uint, planet:Sprite) : void
      {
         if(planetSeed == this.planetCosmoe && this.shellApi.checkEvent("found_planet_prehistoric"))
         {
            highlightPlanet(planet,true);
         }
         else if(planetSeed == this.planetDagger && this.shellApi.checkEvent("found_planet_barren"))
         {
            highlightPlanet(planet,true);
         }
         else if(planetSeed == this.planetHumphree && this.shellApi.checkEvent("found_planet_mushroom"))
         {
            highlightPlanet(planet,true);
         }
      }
      
      private function highlightPlanet(planet:Sprite, foundNPC:Boolean) : void
      {
         var shape:Shape = planet.getChildByName("scanned") as Shape;
         if(!shape)
         {
            shape = new Shape();
            shape.name = "scanned";
            shape.graphics.lineStyle(5,foundNPC ? 65280 : 16711680,0.5);
            shape.graphics.drawCircle(0,0,planet.width / 2 + 10);
            planet.addChild(shape);
         }
      }
      
      private function onPlanetClick(entity:Entity) : void
      {
         var spatial:Spatial = null;
         var tween:Tween = null;
         var clip:MovieClip = null;
         var planet:Sprite = Display(entity.get(Display)).displayObject;
         if(planet.getChildByName("scanned"))
         {
            this.canTravelToPlanet(entity);
         }
         else if(!this.scanning)
         {
            this.scanning = true;
            AudioUtils.play(this,"effects/scan_01.mp3",1,false,["effects"]);
            SceneUtil.setCameraTarget(this,entity);
            spatial = entity.get(Spatial);
            trace(spatial.x,spatial.y);
            tween = this.getGroupEntityComponent(Tween);
            this.information.gotoAndStop(2);
            clip = this.information.loader;
            clip.scaleX = 0;
            tween.to(clip,2,{
               "scaleX":1,
               "ease":Linear.easeNone,
               "onComplete":onScanComplete,
               "onCompleteParams":[entity]
            });
         }
      }
      
      private function canTravelToPlanet(entity:Entity) : Boolean
      {
         var spatial:Spatial = entity.get(Spatial);
         var planet:Sprite = Display(entity.get(Display)).displayObject;
         var planetSeed:uint = this.galaxySeed;
         if(this.star)
         {
            planetSeed += this.star.x + this.star.y;
         }
         planetSeed += spatial.x + spatial.y;
         if(planetSeed == this.planetDagger)
         {
            this.shellApi.completeEvent("found_transmission_dagger");
            this.foundFriendPlanet(planet,"barren",Barren1);
            return true;
         }
         if(planetSeed == this.planetHumphree)
         {
            this.shellApi.completeEvent("found_transmission_humphree");
            this.foundFriendPlanet(planet,"mushroom",Mushroom1);
            return true;
         }
         if(planetSeed == this.planetCosmoe)
         {
            this.shellApi.completeEvent("found_transmission_cosmoe");
            this.foundFriendPlanet(planet,"prehistoric",Prehistoric1);
            return true;
         }
         return false;
      }
      
      private function onScanComplete(entity:Entity) : void
      {
         if(!this.canTravelToPlanet(entity))
         {
            this.information.gotoAndStop(3);
            this.highlightPlanet(Display(entity.get(Display)).displayObject,false);
            SceneUtil.addTimedEvent(this,new TimedEvent(2,1,selectPlanetInfo));
            AudioUtils.play(this,"effects/ping_17.mp3",1,false,["effects"]);
         }
         SceneUtil.setCameraTarget(this,this.getEntityById("ship"));
      }
      
      private function foundFriendPlanet(planet:Sprite, planetName:String, sceneClass:Class) : void
      {
         if(!this.shellApi.checkEvent("found_planet_" + planetName))
         {
            this.shellApi.completeEvent("found_planet_" + planetName);
            this.information.gotoAndStop(4);
            AudioUtils.play(this,"effects/panel_access_02.mp3",1,false,["effects"]);
            this.highlightPlanet(planet,true);
            SceneUtil.addTimedEvent(this,new TimedEvent(2,1,Command.create(this.loadPlanet,sceneClass)));
         }
         else
         {
            this.loadPlanet(sceneClass);
         }
      }
      
      private function loadPlanet(sceneClass:Class) : void
      {
         this.shellApi.loadScene(sceneClass);
      }
      
      private function selectPlanetInfo() : void
      {
         this.scanning = false;
         this.information.gotoAndStop(1);
      }
      
      private function setupPlayerShip() : void
      {
         var ship:Entity = new Entity();
         this.addEntity(ship);
         var shipClip:MovieClip = this._hitContainer["ship"];
         ship.add(new Spatial());
         EntityUtils.syncSpatial(ship.get(Spatial),shipClip);
         ship.add(new Display(shipClip));
         ship.add(new Id("ship"));
         ship.add(new Edge(-20,-20,40,40));
         ship.add(new RadialCollider());
         ship.add(new SceneCollider());
         ship.add(new ZoneCollider());
         ship.add(new CurrentHit());
         ship.add(new Audio());
         ship.add(new HitAudio());
         ship.add(new MotionControl());
         ship.add(new Player());
         ship.add(new MotionTarget());
         ship.add(new Navigation());
         ship.add(new MotionBounds(this.sceneData.bounds));
         var bitmapCollider:BitmapCollider = new BitmapCollider();
         bitmapCollider.addAccelerationToVelocityVector = true;
         ship.add(bitmapCollider);
         var motion:Motion = new Motion();
         motion.maxVelocity = new Point(300,300);
         motion.friction = new Point();
         motion.rotationFriction = 30;
         motion.rotationMaxVelocity = 100;
         ship.add(motion);
         var accelerateToTargetRotation:AccelerateToTargetRotation = new AccelerateToTargetRotation();
         accelerateToTargetRotation.rotationAcceleration = 200;
         accelerateToTargetRotation.deadZone = 10;
         ship.add(accelerateToTargetRotation);
         var motionControlBase:MotionControlBase = new MotionControlBase();
         motionControlBase.acceleration = 800;
         motionControlBase.stoppingFriction = 300;
         motionControlBase.accelerationFriction = 0;
         motionControlBase.freeMovement = true;
         motionControlBase.rotationDeterminesAcceleration = true;
         motionControlBase.moveFactor = 0.3;
         ship.add(motionControlBase);
         var targetEntity:TargetEntity = new TargetEntity();
         targetEntity.target = this.shellApi.inputEntity.get(Spatial);
         targetEntity.applyCameraOffset = true;
         ship.add(targetEntity);
         var vehicle:Vehicle = new Vehicle();
         vehicle.onlyRotateOnAccelerate = true;
         ship.add(vehicle);
         AudioGroup(this.getGroupById("audioGroup")).addAudioToEntity(ship);
         SceneUtil.setCameraTarget(this,ship);
         this.shellApi.camera.camera.scaleMotionTarget = motion;
         this.shellApi.camera.camera.scaleByMotion = true;
         this.shellApi.camera.camera.minCameraScale = 0.5;
         this.shellApi.camera.camera.maxCameraScale = 0.7;
         var emitter2D:Emitter2D = new Emitter2D();
         emitter2D.counter = new Random(4,8);
         emitter2D.addInitializer(new ImageClass(Blob,[10]));
         emitter2D.addInitializer(new Lifetime(2,3));
         emitter2D.addAction(new Age());
         emitter2D.addAction(new Move());
         emitter2D.addAction(new RandomDrift(50,50));
         emitter2D.addAction(new ScaleImage(0.5,1.5));
         emitter2D.addAction(new Fade(0.5,0));
         emitter2D.addAction(new ColorChange(65535,6710886));
         var particles:Entity = EmitterCreator.create(this,this._hitContainer,emitter2D,0,0,null,"thrusters",ship.get(Spatial));
         var shipIndex:int = shipClip.parent.getChildIndex(shipClip);
         shipClip.parent.setChildIndex(Display(particles.get(Display)).displayObject,shipIndex);
      }
      
      private function setupGalaxyMapButton() : void
      {
         var display:DisplayObjectContainer = this._hitContainer["galaxyMapButton"];
         display.x = 80;
         display.y = this.shellApi.viewportHeight - 80;
         this.overlayContainer.addChild(display);
         ButtonCreator.createButtonEntity(display,this,openGalaxyMapPopup,null,null,null,true,true);
      }
      
      private function openGalaxyMapPopup(entity:Entity) : void
      {
         this.addChildGroup(new GalaxyMap(this.overlayContainer));
      }
      
      private function setupInformationBar() : void
      {
         this.information = this._hitContainer["information"];
         this.information.gotoAndStop(1);
         this.information.x = 0;
         this.information.y = this.shellApi.viewportHeight - this.information.height + 10;
         this.overlayContainer.addChild(this.information);
      }
   }
}

