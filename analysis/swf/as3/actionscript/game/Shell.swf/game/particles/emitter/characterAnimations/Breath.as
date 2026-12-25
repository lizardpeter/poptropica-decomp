package game.particles.emitter.characterAnimations
{
   import engine.components.Spatial;
   import flash.geom.Point;
   import org.flintparticles.common.actions.Age;
   import org.flintparticles.common.actions.Fade;
   import org.flintparticles.common.actions.ScaleImage;
   import org.flintparticles.common.counters.Random;
   import org.flintparticles.common.displayObjects.Dot;
   import org.flintparticles.common.easing.Quadratic;
   import org.flintparticles.common.initializers.AlphaInit;
   import org.flintparticles.common.initializers.ImageClass;
   import org.flintparticles.common.initializers.Lifetime;
   import org.flintparticles.common.initializers.ScaleImageInit;
   import org.flintparticles.twoD.actions.Accelerate;
   import org.flintparticles.twoD.actions.AntiGravity;
   import org.flintparticles.twoD.actions.Move;
   import org.flintparticles.twoD.actions.RandomDrift;
   import org.flintparticles.twoD.emitters.Emitter2D;
   import org.flintparticles.twoD.initializers.Position;
   import org.flintparticles.twoD.initializers.Velocity;
   import org.flintparticles.twoD.zones.LineZone;
   
   public class Breath extends Emitter2D
   {
      
      private var _followTarget:Spatial;
      
      private var _direction:int;
      
      private var _velocityLineZone:LineZone;
      
      private var _positionLineZone:LineZone;
      
      private var _accelerate:Accelerate;
      
      public function Breath()
      {
         super();
      }
      
      override public function update(param1:Number) : void
      {
         var _loc2_:int = _followTarget.scaleX > 0 ? 1 : -1;
         if(_loc2_ != _direction)
         {
            _direction = _loc2_;
            changeDirection();
         }
         super.update(param1);
      }
      
      public function init(param1:Spatial, param2:int = 0) : void
      {
         super.counter = new Random(6,12);
         addInitializer(new ImageClass(Dot,[3],true));
         addInitializer(new ScaleImageInit(0.6,1));
         addInitializer(new AlphaInit(0.3,0.4));
         addInitializer(new Lifetime(1,1.4));
         _positionLineZone = new LineZone(new Point(param2 - 6,2),new Point(param2 + 6,-2));
         addInitializer(new Position(_positionLineZone));
         _velocityLineZone = new LineZone(new Point(-10,10),new Point(-20,20));
         addInitializer(new Velocity(_velocityLineZone));
         addAction(new Age(Quadratic.easeOut));
         addAction(new Move());
         addAction(new RandomDrift(10,10));
         addAction(new AntiGravity(10));
         addAction(new ScaleImage(1,1.75));
         addAction(new Fade(0.4,0));
         _accelerate = new Accelerate(0,-40);
         addAction(_accelerate);
         _followTarget = param1;
         _direction = 1;
         if(_followTarget.scaleX < 0)
         {
            _direction = -1;
            changeDirection();
         }
      }
      
      private function changeDirection() : void
      {
         _velocityLineZone.startX *= -1;
         _velocityLineZone.endX *= -1;
         _positionLineZone.startX *= -1;
         _positionLineZone.endX *= -1;
         _accelerate.x *= -1;
      }
   }
}

