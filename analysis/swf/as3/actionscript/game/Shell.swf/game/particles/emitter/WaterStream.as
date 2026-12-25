package game.particles.emitter
{
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import org.flintparticles.common.counters.Steady;
   import org.flintparticles.common.displayObjects.Blob;
   import org.flintparticles.common.initializers.AlphaInit;
   import org.flintparticles.common.initializers.ImageClass;
   import org.flintparticles.twoD.actions.DeathZone;
   import org.flintparticles.twoD.actions.Move;
   import org.flintparticles.twoD.actions.RandomDrift;
   import org.flintparticles.twoD.emitters.Emitter2D;
   import org.flintparticles.twoD.initializers.Position;
   import org.flintparticles.twoD.initializers.Velocity;
   import org.flintparticles.twoD.zones.LineZone;
   import org.flintparticles.twoD.zones.RectangleZone;
   
   public class WaterStream extends Emitter2D
   {
      
      public function WaterStream()
      {
         super();
      }
      
      public function init(param1:Rectangle, param2:Number = 20, param3:Number = 20, param4:uint = 65535, param5:Number = 0.3, param6:Number = 200) : void
      {
         var _loc7_:int = param1.right - param1.left;
         this.counter = new Steady(param2);
         addInitializer(new ImageClass(Blob,[param3,param4],true));
         addInitializer(new AlphaInit(param5));
         addInitializer(new Position(new RectangleZone(param1.left + _loc7_ * 0.3,param1.top,param1.right - _loc7_ * 0.3,param1.top)));
         addInitializer(new Velocity(new LineZone(new Point(0,param6),new Point(0,param6))));
         addAction(new DeathZone(new RectangleZone(param1.left,param1.top,param1.right,param1.bottom),true));
         addAction(new RandomDrift(200));
         addAction(new Move());
      }
   }
}

