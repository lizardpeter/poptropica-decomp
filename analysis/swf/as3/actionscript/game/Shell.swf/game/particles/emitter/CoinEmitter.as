package game.particles.emitter
{
   import flash.geom.Point;
   import org.flintparticles.common.actions.Age;
   import org.flintparticles.common.counters.TimePeriod;
   import org.flintparticles.common.initializers.ExternalImage;
   import org.flintparticles.common.initializers.Lifetime;
   import org.flintparticles.twoD.actions.Accelerate;
   import org.flintparticles.twoD.actions.Move;
   import org.flintparticles.twoD.emitters.Emitter2D;
   import org.flintparticles.twoD.initializers.Position;
   import org.flintparticles.twoD.initializers.Velocity;
   import org.flintparticles.twoD.zones.PointZone;
   
   public class CoinEmitter extends Emitter2D
   {
      
      public function CoinEmitter(param1:int, param2:Point, param3:Point)
      {
         super();
         counter = new TimePeriod(param1,1);
         addInitializer(new ExternalImage("assets/particles/coinFlip.swf",true));
         addInitializer(new Position(new PointZone(param3)));
         addInitializer(new Velocity(new PointZone(new Point(0,param2.y - param3.y))));
         addInitializer(new Lifetime(1));
         addAction(new Age());
         addAction(new Move());
         addAction(new Accelerate((param2.x - param3.x) * 2,0));
      }
   }
}

