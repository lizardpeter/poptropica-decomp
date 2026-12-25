package game.particles.emitter
{
   import flash.geom.Rectangle;
   import org.flintparticles.common.actions.Age;
   import org.flintparticles.common.actions.Fade;
   import org.flintparticles.common.counters.Steady;
   import org.flintparticles.common.counters.TimePeriod;
   import org.flintparticles.common.displayObjects.Ring;
   import org.flintparticles.common.initializers.ImageClass;
   import org.flintparticles.common.initializers.Lifetime;
   import org.flintparticles.twoD.actions.ScaleAll;
   import org.flintparticles.twoD.emitters.Emitter2D;
   import org.flintparticles.twoD.initializers.Position;
   import org.flintparticles.twoD.zones.RectangleZone;
   
   public class Ripple extends Emitter2D
   {
      
      public var ripples:int;
      
      public var lifeTime:Number;
      
      public function Ripple()
      {
         super();
      }
      
      public function init(param1:int = 1, param2:Number = 1, param3:Number = 25, param4:Number = 1, param5:Number = 1, param6:uint = 16777215, param7:Boolean = false, param8:Rectangle = null) : void
      {
         this.ripples = param1;
         this.lifeTime = param2;
         if(param7)
         {
            this.counter = new Steady(param1);
         }
         else
         {
            this.counter = new TimePeriod(param1,param2);
         }
         if(param8 == null)
         {
            param8 = new Rectangle();
         }
         this.addInitializer(new Lifetime(param2 * param1));
         this.addInitializer(new ImageClass(Ring,[param3,param3 + param4,param6]));
         this.addInitializer(new Position(new RectangleZone(param8.left,param8.top,param8.right,param8.bottom)));
         this.addAction(new Age());
         this.addAction(new ScaleAll(0,param5));
         this.addAction(new Fade(0.8,0.1));
      }
   }
}

