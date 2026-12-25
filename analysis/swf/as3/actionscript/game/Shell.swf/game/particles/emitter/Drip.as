package game.particles.emitter
{
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import org.flintparticles.common.counters.Counter;
   import org.flintparticles.common.displayObjects.Droplet;
   import org.flintparticles.common.initializers.ImageClass;
   import org.flintparticles.twoD.actions.DeathZone;
   import org.flintparticles.twoD.actions.Move;
   import org.flintparticles.twoD.emitters.Emitter2D;
   import org.flintparticles.twoD.initializers.Position;
   import org.flintparticles.twoD.initializers.RotationAbsolute;
   import org.flintparticles.twoD.initializers.Velocity;
   import org.flintparticles.twoD.zones.LineZone;
   import org.flintparticles.twoD.zones.RectangleZone;
   
   public class Drip extends Emitter2D
   {
      
      public function Drip()
      {
         super();
      }
      
      public function init(param1:Counter, param2:Number, param3:uint, param4:Rectangle, param5:Number = 0) : void
      {
         this.counter = param1;
         addInitializer(new ImageClass(Droplet,[param2,param3],true));
         addInitializer(new Position(new RectangleZone(param4.left,param4.top,param4.left + 2,param4.top + 2)));
         addInitializer(new Velocity(new LineZone(new Point(param5,300),new Point(param5,400))));
         addInitializer(new RotationAbsolute(1.5,1.5));
         addAction(new Move());
         addAction(new DeathZone(new RectangleZone(param4.left,param4.top,param4.right,param4.bottom),true));
      }
   }
}

