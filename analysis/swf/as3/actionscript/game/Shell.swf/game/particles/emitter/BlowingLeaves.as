package game.particles.emitter
{
   import flash.geom.Point;
   import org.flintparticles.common.counters.Steady;
   import org.flintparticles.common.displayObjects.Ellipse;
   import org.flintparticles.common.initializers.ColorInit;
   import org.flintparticles.common.initializers.ImageClass;
   import org.flintparticles.common.initializers.ScaleImageInit;
   import org.flintparticles.twoD.actions.Accelerate;
   import org.flintparticles.twoD.actions.CircularAcceleration;
   import org.flintparticles.twoD.actions.DeathZone;
   import org.flintparticles.twoD.actions.Move;
   import org.flintparticles.twoD.actions.RandomDrift;
   import org.flintparticles.twoD.actions.RotateToDirection;
   import org.flintparticles.twoD.emitters.Emitter2D;
   import org.flintparticles.twoD.initializers.Position;
   import org.flintparticles.twoD.initializers.Velocity;
   import org.flintparticles.twoD.zones.LineZone;
   import org.flintparticles.twoD.zones.PointZone;
   import org.flintparticles.twoD.zones.RectangleZone;
   
   public class BlowingLeaves extends Emitter2D
   {
      
      public function BlowingLeaves()
      {
         super();
      }
      
      public function init(param1:LineZone = null, param2:Point = null, param3:RectangleZone = null) : void
      {
         if(param1 == null)
         {
            param1 = new LineZone(new Point(0,0),new Point(0,1000));
         }
         if(param2 == null)
         {
            param2 = new Point(300,50);
         }
         if(param3 == null)
         {
            param3 = new RectangleZone(-50,-50,1000,1000);
         }
         counter = new Steady(3);
         addInitializer(new ImageClass(Ellipse,[6,4],true));
         addInitializer(new Position(param1));
         addInitializer(new Velocity(new PointZone(param2)));
         addInitializer(new ScaleImageInit(0.5,1.5));
         addInitializer(new ColorInit(4281168200,4290423657));
         addAction(new Move());
         addAction(new DeathZone(param3,true));
         addAction(new RandomDrift(200,600));
         addAction(new RotateToDirection());
         addAction(new Accelerate(0,50));
         addAction(new CircularAcceleration(400,-3));
      }
   }
}

