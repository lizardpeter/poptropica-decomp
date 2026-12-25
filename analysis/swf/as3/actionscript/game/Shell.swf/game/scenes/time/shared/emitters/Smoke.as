package game.scenes.time.shared.emitters
{
   import engine.components.Spatial;
   import flash.geom.Point;
   import org.flintparticles.common.actions.Age;
   import org.flintparticles.common.actions.Fade;
   import org.flintparticles.common.actions.ScaleImage;
   import org.flintparticles.common.counters.Random;
   import org.flintparticles.common.displayObjects.Blob;
   import org.flintparticles.common.easing.Quadratic;
   import org.flintparticles.common.initializers.AlphaInit;
   import org.flintparticles.common.initializers.ImageClass;
   import org.flintparticles.common.initializers.Lifetime;
   import org.flintparticles.twoD.actions.Accelerate;
   import org.flintparticles.twoD.actions.Move;
   import org.flintparticles.twoD.actions.RandomDrift;
   import org.flintparticles.twoD.emitters.Emitter2D;
   import org.flintparticles.twoD.initializers.Position;
   import org.flintparticles.twoD.initializers.Velocity;
   import org.flintparticles.twoD.zones.EllipseZone;
   import org.flintparticles.twoD.zones.LineZone;
   
   public class Smoke extends Emitter2D
   {
      
      private var _followTarget:Spatial;
      
      private var _direction:int;
      
      private var _velocityLineZone:LineZone;
      
      private var _accelerate:Accelerate;
      
      public function Smoke()
      {
         super();
      }
      
      override public function update(time:Number) : void
      {
         var newDirection:int = _followTarget.scaleX > 0 ? 1 : -1;
         if(newDirection != _direction)
         {
            _direction = newDirection;
            changeDirection();
         }
         super.update(time);
      }
      
      public function init(followTarget:Spatial, __velocityLineZone:LineZone = null) : void
      {
         super.counter = new Random(10,25);
         if(__velocityLineZone)
         {
            _velocityLineZone = __velocityLineZone;
         }
         else
         {
            _velocityLineZone = new LineZone(new Point(-250,-20),new Point(-300,-40));
         }
         addInitializer(new ImageClass(Blob,[10,15658734],true));
         addInitializer(new AlphaInit(0.6,0.7));
         addInitializer(new Lifetime(1,2));
         addInitializer(new Velocity(_velocityLineZone));
         addInitializer(new Position(new EllipseZone(new Point(0,0),4,3)));
         addAction(new Age(Quadratic.easeOut));
         addAction(new Move());
         addAction(new RandomDrift(100,100));
         addAction(new ScaleImage(0.7,1.5));
         addAction(new Fade(0.7,0));
         _accelerate = new Accelerate(50,-120);
         addAction(_accelerate);
         _followTarget = followTarget;
         _direction = 1;
         if(_followTarget.scaleX < 0)
         {
            _direction = -1;
            changeDirection();
         }
      }
      
      public function changeDirection() : void
      {
         _velocityLineZone.startX *= -1;
         _velocityLineZone.endX *= -1;
         _accelerate.x *= -1;
      }
   }
}

