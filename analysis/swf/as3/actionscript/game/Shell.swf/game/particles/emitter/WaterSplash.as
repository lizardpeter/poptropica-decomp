package game.particles.emitter
{
   import flash.geom.Point;
   import org.flintparticles.common.actions.Age;
   import org.flintparticles.common.actions.Fade;
   import org.flintparticles.common.actions.TargetScale;
   import org.flintparticles.common.counters.Blast;
   import org.flintparticles.common.displayObjects.Dot;
   import org.flintparticles.common.easing.Quadratic;
   import org.flintparticles.common.initializers.ChooseInitializer;
   import org.flintparticles.common.initializers.ColorInit;
   import org.flintparticles.common.initializers.ImageClass;
   import org.flintparticles.common.initializers.Lifetime;
   import org.flintparticles.common.initializers.ScaleImageInit;
   import org.flintparticles.twoD.actions.Accelerate;
   import org.flintparticles.twoD.actions.Move;
   import org.flintparticles.twoD.actions.RandomDrift;
   import org.flintparticles.twoD.emitters.Emitter2D;
   import org.flintparticles.twoD.initializers.Position;
   import org.flintparticles.twoD.initializers.Velocity;
   import org.flintparticles.twoD.zones.DiscZone;
   import org.flintparticles.twoD.zones.PointZone;
   
   public class WaterSplash extends Emitter2D
   {
      
      public function WaterSplash()
      {
         super();
      }
      
      public function init(param1:Number, param2:uint = 0, param3:uint = 0, param4:int = 0, param5:Number = 3) : void
      {
         if(param4 == 0)
         {
            param4 = 18 * param1;
         }
         counter = new Blast(param4);
         addInitializer(new ImageClass(Dot,[param5],true));
         addInitializer(new Position(new DiscZone(new Point(0,0),25 * param1,10 * param1)));
         addInitializer(new ChooseInitializer([new Velocity(new PointZone(new Point(80 * param1,-150 * param1))),new Velocity(new PointZone(new Point(-80 * param1,-150 * param1))),new Velocity(new PointZone(new Point(-30 * param1,-300 * param1))),new Velocity(new PointZone(new Point(30 * param1,-300 * param1)))]));
         addInitializer(new ScaleImageInit(0.25,1));
         if(!param2)
         {
            param2 = 2573651199;
         }
         if(!param3)
         {
            param3 = param2;
         }
         addInitializer(new ColorInit(param2,param3));
         addInitializer(new Lifetime(1.2 * param1,1.5 * param1));
         addAction(new Age(Quadratic.easeIn));
         addAction(new Fade(0.8,0.1));
         addAction(new TargetScale(0,1));
         addAction(new RandomDrift(150 * param1,0));
         addAction(new Accelerate(0,600));
         addAction(new Move());
      }
   }
}

