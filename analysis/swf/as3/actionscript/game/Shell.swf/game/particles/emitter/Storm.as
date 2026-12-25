package game.particles.emitter
{
   import flash.geom.Point;
   import org.flintparticles.common.counters.Counter;
   import org.flintparticles.common.initializers.AlphaInit;
   import org.flintparticles.common.initializers.ColorsInit;
   import org.flintparticles.common.initializers.ImageClass;
   import org.flintparticles.common.initializers.ScaleImageInit;
   import org.flintparticles.twoD.actions.Accelerate;
   import org.flintparticles.twoD.actions.DeathZone;
   import org.flintparticles.twoD.actions.Move;
   import org.flintparticles.twoD.actions.RandomDrift;
   import org.flintparticles.twoD.actions.RotateToDirection;
   import org.flintparticles.twoD.emitters.Emitter2D;
   import org.flintparticles.twoD.initializers.Position;
   import org.flintparticles.twoD.initializers.Velocity;
   import org.flintparticles.twoD.zones.LineZone;
   import org.flintparticles.twoD.zones.RectangleZone;
   
   public class Storm extends Emitter2D
   {
      
      public function Storm()
      {
         super();
      }
      
      public function init(param1:Counter, param2:Class, param3:Array, param4:RectangleZone, param5:RectangleZone, param6:Point = null, param7:Point = null, param8:Array = null, param9:Number = 1, param10:Boolean = false) : void
      {
         this.counter = param1;
         addInitializer(new ImageClass(param2,param3,true));
         addInitializer(new ScaleImageInit(0.5,1.5));
         addInitializer(new AlphaInit(param9));
         addInitializer(new Velocity(param5));
         if(param10)
         {
            addInitializer(new Position(param4));
         }
         else
         {
            addInitializer(new Position(new LineZone(new Point(param4.left,param4.top),new Point(param4.right,param4.top))));
         }
         if(!param8)
         {
            param8 = [4288078335,4278244095,4288065535,4278206975];
         }
         addInitializer(new ColorsInit(param8));
         addAction(new Move());
         addAction(new RotateToDirection());
         addAction(new DeathZone(param4,true));
         if(param7)
         {
            addAction(new RandomDrift(param7.x,param7.y));
         }
         if(param6)
         {
            addAction(new Accelerate(param6.x,param6.y));
         }
      }
   }
}

