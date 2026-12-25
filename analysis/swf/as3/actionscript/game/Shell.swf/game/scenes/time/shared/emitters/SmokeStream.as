package game.scenes.time.shared.emitters
{
   import fl.motion.easing.Quadratic;
   import flash.geom.Point;
   import org.flintparticles.common.actions.Age;
   import org.flintparticles.common.actions.Fade;
   import org.flintparticles.common.counters.Steady;
   import org.flintparticles.common.displayObjects.Blob;
   import org.flintparticles.common.initializers.AlphaInit;
   import org.flintparticles.common.initializers.ImageClass;
   import org.flintparticles.common.initializers.Lifetime;
   import org.flintparticles.common.initializers.ScaleImageInit;
   import org.flintparticles.twoD.actions.Accelerate;
   import org.flintparticles.twoD.actions.Move;
   import org.flintparticles.twoD.actions.RandomDrift;
   import org.flintparticles.twoD.emitters.Emitter2D;
   import org.flintparticles.twoD.initializers.Position;
   import org.flintparticles.twoD.initializers.Velocity;
   import org.flintparticles.twoD.zones.LineZone;
   import org.flintparticles.twoD.zones.RectangleZone;
   
   public class SmokeStream extends Emitter2D
   {
      
      private var _stopTime:Number = 0;
      
      private var _startTime:Number = 0;
      
      private var _stopped:Boolean = false;
      
      public function SmokeStream()
      {
         super();
      }
      
      override public function update(time:Number) : void
      {
         if(_stopped)
         {
            _stopTime += time;
            if(_stopTime >= 2)
            {
               _stopped = false;
               _startTime = 0;
               super.counter.resume();
            }
         }
         else
         {
            _startTime += time;
            if(_startTime >= 1)
            {
               _stopTime = 0;
               _stopped = true;
               super.counter.stop();
            }
         }
         super.update(time);
      }
      
      public function init(box:RectangleZone, count:Number = 10, size:Number = 8) : void
      {
         super.counter = new Steady(count);
         addInitializer(new ImageClass(Blob,[size,16777215],true));
         addInitializer(new AlphaInit(0.4));
         addInitializer(new ScaleImageInit(0.3,1));
         addInitializer(new Velocity(new LineZone(new Point(0,-40),new Point(0,-40))));
         addInitializer(new Lifetime(4.5,5));
         addInitializer(new Position(new LineZone(new Point(box.left,box.top),new Point(box.right,box.top))));
         addAction(new Move());
         addAction(new Age(Quadratic.easeOut));
         addAction(new Fade(0.4,0));
         addAction(new Accelerate(-50,0));
         addAction(new RandomDrift(0,-20));
      }
   }
}

