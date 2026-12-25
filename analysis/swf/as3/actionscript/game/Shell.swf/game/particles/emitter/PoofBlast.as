package game.particles.emitter
{
   import flash.geom.Point;
   import org.flintparticles.common.actions.Age;
   import org.flintparticles.common.actions.Fade;
   import org.flintparticles.common.counters.Blast;
   import org.flintparticles.common.displayObjects.Blob;
   import org.flintparticles.common.initializers.ImageClass;
   import org.flintparticles.common.initializers.Lifetime;
   import org.flintparticles.twoD.actions.Move;
   import org.flintparticles.twoD.actions.RotateToDirection;
   import org.flintparticles.twoD.emitters.Emitter2D;
   import org.flintparticles.twoD.initializers.Position;
   import org.flintparticles.twoD.initializers.Velocity;
   import org.flintparticles.twoD.zones.DiscSectorZone;
   import org.flintparticles.twoD.zones.DiscZone;
   
   public class PoofBlast extends Emitter2D
   {
      
      public function PoofBlast()
      {
         super();
      }
      
      public function init(param1:int = 20, param2:Number = 6.5, param3:uint = 16777215, param4:Number = 0.2, param5:Number = 0.3) : void
      {
         this.counter = new Blast(param1);
         this.addInitializer(new Lifetime(param4,param5));
         this.addInitializer(new Velocity(new DiscSectorZone(new Point(0,0),250,180,-3.141592653589793,3.141592653589793)));
         this.addInitializer(new Position(new DiscZone(new Point(0,0),18)));
         this.addInitializer(new ImageClass(Blob,[param2,param3],true,6));
         this.addAction(new Age());
         this.addAction(new Move());
         this.addAction(new RotateToDirection());
         this.addAction(new Fade(0.8,0.1));
      }
   }
}

