package game.particles.emitter.specialAbility
{
   import flash.geom.Point;
   import org.flintparticles.common.actions.Age;
   import org.flintparticles.common.actions.ColorChange;
   import org.flintparticles.common.actions.ScaleImage;
   import org.flintparticles.common.counters.Steady;
   import org.flintparticles.common.displayObjects.Blob;
   import org.flintparticles.common.initializers.ImageClass;
   import org.flintparticles.common.initializers.Lifetime;
   import org.flintparticles.twoD.actions.Accelerate;
   import org.flintparticles.twoD.actions.LinearDrag;
   import org.flintparticles.twoD.actions.Move;
   import org.flintparticles.twoD.actions.RotateToDirection;
   import org.flintparticles.twoD.emitters.Emitter2D;
   import org.flintparticles.twoD.initializers.Position;
   import org.flintparticles.twoD.initializers.Velocity;
   import org.flintparticles.twoD.zones.DiscSectorZone;
   import org.flintparticles.twoD.zones.DiscZone;
   
   public class Fire extends Emitter2D
   {
      
      public function Fire()
      {
         super();
      }
      
      public function init() : void
      {
         super.counter = new Steady(80);
         addInitializer(new Lifetime(1,3));
         addInitializer(new Velocity(new DiscSectorZone(new Point(0,0),16,10,-3.141592653589793,0)));
         addInitializer(new Position(new DiscZone(new Point(0,0),9)));
         addInitializer(new ImageClass(Blob,[9,16776960],true));
         addAction(new Age());
         addAction(new Move());
         addAction(new LinearDrag(1));
         addAction(new Accelerate(0,-50));
         addAction(new ColorChange(4294927872,13369344));
         addAction(new ScaleImage(0.7,0.1));
         addAction(new RotateToDirection());
      }
      
      public function set rate(rate:int) : void
      {
         Steady(super.counter).rate = rate;
      }
   }
}

