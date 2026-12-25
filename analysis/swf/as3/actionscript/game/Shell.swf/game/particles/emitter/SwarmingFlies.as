package game.particles.emitter
{
   import flash.geom.Point;
   import org.flintparticles.common.counters.Blast;
   import org.flintparticles.common.displayObjects.Ellipse;
   import org.flintparticles.common.initializers.ColorInit;
   import org.flintparticles.common.initializers.ImageClass;
   import org.flintparticles.common.initializers.ScaleImageInit;
   import org.flintparticles.twoD.actions.ApproachNeighbours;
   import org.flintparticles.twoD.actions.BoundingBox;
   import org.flintparticles.twoD.actions.GravityWell;
   import org.flintparticles.twoD.actions.MinimumDistance;
   import org.flintparticles.twoD.actions.Move;
   import org.flintparticles.twoD.actions.RandomDrift;
   import org.flintparticles.twoD.actions.RotateToDirection;
   import org.flintparticles.twoD.actions.SpeedLimit;
   import org.flintparticles.twoD.emitters.Emitter2D;
   import org.flintparticles.twoD.initializers.Position;
   import org.flintparticles.twoD.initializers.Velocity;
   import org.flintparticles.twoD.zones.DiscZone;
   import org.flintparticles.twoD.zones.EllipseZone;
   
   public class SwarmingFlies extends Emitter2D
   {
      
      public function SwarmingFlies()
      {
         super();
      }
      
      public function init(param1:Point, param2:Number = 10) : void
      {
         counter = new Blast(param2);
         addInitializer(new ImageClass(Ellipse,[8,4],true));
         addInitializer(new Position(new EllipseZone(new Point(param1.x,param1.y),100,100)));
         addInitializer(new Velocity(new DiscZone(new Point(0,0),150,100)));
         addInitializer(new ScaleImageInit(0.5,1));
         addInitializer(new ColorInit(4278190080,4281545523));
         addAction(new ApproachNeighbours(50,100));
         addAction(new MinimumDistance(5,200));
         addAction(new SpeedLimit(100,true));
         addAction(new RotateToDirection());
         addAction(new BoundingBox(param1.x - 100,param1.y - 100,param1.x + 100,param1.y + 100));
         addAction(new SpeedLimit(200));
         addAction(new RandomDrift(500,500));
         addAction(new GravityWell(130,param1.x,param1.y,50));
         addAction(new Move());
      }
   }
}

