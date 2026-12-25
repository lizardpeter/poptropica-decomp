package game.scenes.hub.arcade.particles
{
   import engine.components.Spatial;
   import engine.group.Group;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import game.data.TimedEvent;
   import game.util.BitmapUtils;
   import game.util.SceneUtil;
   import org.flintparticles.common.counters.Steady;
   import org.flintparticles.common.initializers.ColorInit;
   import org.flintparticles.common.initializers.ImageClass;
   import org.flintparticles.common.initializers.ImageClasses;
   import org.flintparticles.common.initializers.Lifetime;
   import org.flintparticles.twoD.actions.Accelerate;
   import org.flintparticles.twoD.actions.GravityWell;
   import org.flintparticles.twoD.actions.Move;
   import org.flintparticles.twoD.emitters.Emitter2D;
   import org.flintparticles.twoD.initializers.Position;
   import org.flintparticles.twoD.initializers.Velocity;
   import org.flintparticles.twoD.zones.EllipseZone;
   import org.flintparticles.twoD.zones.RectangleZone;
   import org.osflash.signals.Signal;
   
   public class BallParticles extends Emitter2D
   {
      
      private var _timedEvent:TimedEvent;
      
      private var _imageClass:ImageClass;
      
      private var _colorInit:ColorInit;
      
      private var _origSpatial:Spatial;
      
      private var _gravityWell:GravityWell;
      
      private var _lifetime:Lifetime;
      
      private var _group:Group;
      
      public var endParticle:Signal = new Signal();
      
      public function BallParticles()
      {
         super();
      }
      
      public function init($group:Group, $clip_red:DisplayObjectContainer, $clip_blue:DisplayObjectContainer, $clip_yellow:DisplayObjectContainer, $width:Number = 50) : void
      {
         _group = $group;
         var redBitmapData:BitmapData = BitmapUtils.createBitmapData($clip_red);
         var blueBitmapData:BitmapData = BitmapUtils.createBitmapData($clip_blue);
         var yellowBitmapData:BitmapData = BitmapUtils.createBitmapData($clip_yellow);
         super.addInitializer(new ImageClasses([[Bitmap,redBitmapData],[Bitmap,blueBitmapData],[Bitmap,yellowBitmapData]]));
         super.addInitializer(new Position(new EllipseZone(new Point(-25,-25),$width,10)));
         super.addInitializer(new Velocity(new RectangleZone(-50,-500,50,0)));
         _lifetime = new Lifetime(5,0.5);
         super.addInitializer(_lifetime);
         super.addAction(new Move());
         super.addAction(new Accelerate(0,700));
      }
      
      public function burst() : void
      {
         super.counter = new Steady(30);
         if(_timedEvent)
         {
            _timedEvent.stop();
         }
         _timedEvent = new TimedEvent(0.15,1,stopBurst);
         SceneUtil.addTimedEvent(_group,_timedEvent);
      }
      
      private function stopBurst() : void
      {
         super.counter = new Steady(0);
      }
      
      public function stream() : void
      {
         _lifetime = new Lifetime(2,0.5);
         super.counter = new Steady(10);
      }
   }
}

