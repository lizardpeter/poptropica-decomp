package game.scenes.carrot.computer
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Motion;
   import engine.components.MotionBounds;
   import engine.components.Spatial;
   import engine.group.Scene;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.components.Emitter;
   import game.components.motion.Edge;
   import game.components.motion.RotateControl;
   import game.components.motion.ShakeMotion;
   import game.components.motion.SpatialToMouse;
   import game.creators.entity.EmitterCreator;
   import game.data.TimedEvent;
   import game.scenes.carrot.computer.components.Asteroid;
   import game.scenes.carrot.computer.components.Rabbot;
   import game.scenes.carrot.computer.particles.PixelCollision;
   import game.scenes.carrot.computer.particles.PixelExhaust;
   import game.scenes.carrot.computer.particles.PixelStarfield;
   import game.scenes.carrot.computer.systems.AsteroidSystem;
   import game.scenes.carrot.computer.systems.RabbotSystem;
   import game.systems.motion.BoundsCheckSystem;
   import game.systems.motion.RotateToTargetSystem;
   import game.systems.motion.ShakeMotionSystem;
   import game.systems.motion.SpatialToMouseSystem;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import org.flintparticles.twoD.zones.DiscZone;
   import org.flintparticles.twoD.zones.LineZone;
   import org.osflash.signals.Signal;
   
   public class AsteroidGame
   {
      
      private const ASTEROID_VEL_MIN:int = 225;
      
      private const ASTEROID_VEL_RANGE:int = 50;
      
      private const JOYSTICK_MIN:int = -150;
      
      private const JOYSTICK_MAX:int = -30;
      
      private const VEL_MAX:int = 250;
      
      private const HIT_MAX:int = 4;
      
      private const PIXEL_SIZE:int = 6;
      
      public var hitSignal:Signal;
      
      public var destroyed:Signal;
      
      public var complete:Signal;
      
      private var _scene:Scene;
      
      private var _screen:MovieClip;
      
      private var _hitCount:int = 0;
      
      private var _screenLayer:MovieClip;
      
      private var _screenMask:MovieClip;
      
      private var _pixelHare:Entity;
      
      private var _rabbot:Entity;
      
      private var _asteroid:Entity;
      
      private var _joystickBall:Entity;
      
      private var _joystickStick:Entity;
      
      private var _emitterExhaust:Emitter;
      
      private var _emitterStarfield:Emitter;
      
      private var _emitterCollision:Entity;
      
      public function AsteroidGame(scene:Scene, screen:MovieClip)
      {
         super();
         _scene = scene;
         _screen = screen;
         init();
      }
      
      private function init() : void
      {
         hitSignal = new Signal();
         destroyed = new Signal();
         complete = new Signal();
         _screenLayer = _screen.content.screenLayer;
         _screenMask = _screen.content.screenMask;
      }
      
      public function start() : void
      {
         initRabbot();
         initAsteroid();
         initJoystick();
         var exhaust:PixelExhaust = new PixelExhaust();
         var positionZone:LineZone = new LineZone(new Point(-18,0),new Point(6 * 3,0));
         exhaust.init(6,16098058,250,positionZone,_screenMask);
         _emitterExhaust = EmitterCreator.create(_scene,_screenLayer,exhaust,0,0,_rabbot,"pixelExhaust",_rabbot.get(Spatial)).get(Emitter);
         var starfield:PixelStarfield = new PixelStarfield();
         positionZone = new LineZone(new Point(0,0),new Point(_screenMask.width,0));
         var starContainer:Sprite = new Sprite();
         _screenLayer.addChildAt(starContainer,0);
         starfield.init(6,13499132,400,positionZone,_screenMask);
         _emitterStarfield = EmitterCreator.create(_scene,starContainer,starfield,0,0,null,"starfield").get(Emitter);
         var collision:PixelCollision = new PixelCollision();
         var velocityZone:DiscZone = new DiscZone(null,200,150);
         collision.init(6,12,velocityZone,_screenMask);
         _emitterCollision = EmitterCreator.create(_scene,_screenLayer,collision,0,0,null,"collision",null,false);
      }
      
      private function onCollision() : void
      {
         _hitCount++;
         hitSignal.dispatch(_hitCount);
         EntityUtils.positionByEntity(_emitterCollision,_asteroid);
         Emitter(_emitterCollision.get(Emitter)).start = true;
         if(_hitCount == 4)
         {
            Motion(_rabbot.get(Motion)).velocity.x = 0;
            _rabbot.remove(Rabbot);
            _emitterStarfield.pause = true;
            _emitterExhaust.emitter.counter.stop();
            _rabbot.add(new ShakeMotion(new DiscZone(null,5)));
            ShakeMotionSystem(_scene.addSystem(new ShakeMotionSystem())).configEntity(_rabbot);
         }
      }
      
      public function unpause() : void
      {
         if(_hitCount < 4)
         {
            Asteroid(_asteroid.get(Asteroid)).paused = false;
         }
         else
         {
            explode();
         }
      }
      
      private function explode() : void
      {
         _pixelHare = EntityUtils.createMovingEntity(_scene,_scene.getAsset("pixelHare.swf"),_screenLayer);
         var spatialHare:Spatial = EntityUtils.positionByEntity(_pixelHare,_rabbot);
         spatialHare.y = spatialHare.y - Spatial(_rabbot.get(Spatial)).height / 2;
         var motion:Motion = _pixelHare.get(Motion);
         motion.velocity.y = -150;
         motion.rotationAcceleration = 350;
         motion.rotationMaxVelocity = 350;
         var explosion:PixelCollision = new PixelCollision();
         var velocityZone:DiscZone = new DiscZone(null,300,150);
         explosion.init(6,30,velocityZone,_screenMask);
         EmitterCreator.create(_scene,_screenLayer,explosion,spatialHare.x,spatialHare.y);
         _scene.removeEntity(_rabbot);
         destroyed.dispatch();
         SceneUtil.addTimedEvent(_scene,new TimedEvent(2,1,onComplete,true));
      }
      
      private function onComplete() : void
      {
         complete.dispatch();
      }
      
      private function initRabbot() : void
      {
         _rabbot = EntityUtils.createMovingEntity(_scene,_scene.getAsset("rabbot.swf"),_screenLayer);
         EntityUtils.position(_rabbot,_screenMask.width / 2,_screenMask.height * 0.75);
         _rabbot.add(EntityUtils.createTargetSpatial(_scene.shellApi.inputEntity));
         var motionBounds:MotionBounds = new MotionBounds();
         motionBounds.box = _screenMask.getBounds(_screenMask) as Rectangle;
         var edge:Edge = new Edge();
         edge.unscaled.right = Display(_rabbot.get(Display)).displayObject.width / 2;
         edge.unscaled.left = -edge.unscaled.right;
         _rabbot.add(edge);
         _rabbot.add(motionBounds);
         _scene.addSystem(new BoundsCheckSystem(),15);
         var rabbot:Rabbot = new Rabbot();
         rabbot.screenCenter = _scene.shellApi.viewportWidth / 2;
         rabbot.maxSpeed = 250;
         rabbot.maxControlDelta = _screenMask.width / 2;
         _rabbot.add(rabbot);
         _scene.addSystem(new RabbotSystem(),2);
      }
      
      private function initAsteroid() : void
      {
         _asteroid = EntityUtils.createMovingEntity(_scene,_scene.getAsset("asteroid.swf"),_screenLayer);
         Display(_asteroid.get(Display)).visible = false;
         var asteroid:Asteroid = new Asteroid();
         asteroid.bounds = _screenMask.getBounds(_screenMask);
         asteroid.minWaitTime = 2;
         asteroid.rangeWaitTime = 2;
         asteroid.target = MovieClip(Display(_rabbot.get(Display)).displayObject).content.hit;
         asteroid.velYMin = 225;
         asteroid.velYRange = 50;
         asteroid.waitTime = 6;
         asteroid.hitSignal.add(onCollision);
         _asteroid.add(asteroid);
         _scene.addSystem(new AsteroidSystem(),2);
      }
      
      private function initJoystick() : void
      {
         var entity:Entity = new Entity();
         _scene.addEntity(entity);
         entity.add(new Spatial());
         entity.add(new SpatialToMouse(_screen.content));
         _scene.addSystem(new SpatialToMouseSystem());
         var stickClip:MovieClip = _screen.content.stick;
         _joystickStick = EntityUtils.createSpatialEntity(_scene,stickClip);
         _joystickStick.add(EntityUtils.createTargetSpatial(entity));
         var rotateControl:RotateControl = new RotateControl();
         rotateControl.setRange(-150,-30);
         _joystickStick.add(rotateControl);
         _scene.addSystem(new RotateToTargetSystem());
      }
   }
}

