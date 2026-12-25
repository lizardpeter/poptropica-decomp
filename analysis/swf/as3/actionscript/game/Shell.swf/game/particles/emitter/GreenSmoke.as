package game.particles.emitter
{
   import fl.motion.easing.Quadratic;
   import flash.geom.Point;
   import org.flintparticles.common.actions.Age;
   import org.flintparticles.common.actions.Fade;
   import org.flintparticles.common.actions.ScaleImage;
   import org.flintparticles.common.counters.Random;
   import org.flintparticles.common.displayObjects.Dot;
   import org.flintparticles.common.initializers.AlphaInit;
   import org.flintparticles.common.initializers.ColorInit;
   import org.flintparticles.common.initializers.ImageClass;
   import org.flintparticles.common.initializers.Lifetime;
   import org.flintparticles.twoD.actions.Accelerate;
   import org.flintparticles.twoD.actions.Move;
   import org.flintparticles.twoD.actions.RandomDrift;
   import org.flintparticles.twoD.emitters.Emitter2D;
   import org.flintparticles.twoD.initializers.Position;
   import org.flintparticles.twoD.initializers.Velocity;
   import org.flintparticles.twoD.zones.LineZone;
   import org.flintparticles.twoD.zones.RectangleZone;
   
   public class GreenSmoke extends Emitter2D
   {
      
      public function GreenSmoke()
      {
         super();
      }
      
      public function init() : void
      {
         this.counter = new Random(25,40);
         this.addInitializer(new ImageClass(Dot,[8],true));
         this.addInitializer(new ColorInit(7326064,4295208));
         this.addInitializer(new AlphaInit(0.8,1));
         this.addInitializer(new Position(new RectangleZone(-80,-25,80,115)));
         this.addInitializer(new Velocity(new LineZone(new Point(0,-120),new Point(0,-80))));
         this.addInitializer(new Lifetime(0.5,1.5));
         this.addAction(new Age(Quadratic.easeIn));
         this.addAction(new Move());
         this.addAction(new Accelerate(0,-80));
         this.addAction(new RandomDrift(15,15));
         this.addAction(new Fade(1,0));
         this.addAction(new ScaleImage(1,0.4));
      }
   }
}

