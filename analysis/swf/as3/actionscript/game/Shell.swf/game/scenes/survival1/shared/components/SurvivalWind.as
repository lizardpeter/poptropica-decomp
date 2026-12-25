package game.scenes.survival1.shared.components
{
   import ash.core.Component;
   import flash.display.BitmapData;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.scenes.survival1.shared.Wind;
   import game.scenes.survival1.shared.systems.SurvivalWindSystem;
   import game.util.BitmapUtils;
   import game.util.PerformanceUtils;
   import org.flintparticles.common.counters.Random;
   import org.flintparticles.common.displayObjects.Dot;
   import org.flintparticles.common.initializers.BitmapImage;
   import org.flintparticles.common.initializers.ScaleImageInit;
   import org.flintparticles.twoD.actions.DeathZone;
   import org.flintparticles.twoD.actions.Move;
   import org.flintparticles.twoD.actions.RandomDrift;
   import org.flintparticles.twoD.emitters.Emitter2D;
   import org.flintparticles.twoD.initializers.Position;
   import org.flintparticles.twoD.initializers.Velocity;
   import org.flintparticles.twoD.zones.LineZone;
   import org.flintparticles.twoD.zones.PointZone;
   import org.flintparticles.twoD.zones.RectangleZone;
   import org.osflash.signals.Signal;
   
   public class SurvivalWind extends Component
   {
      
      public var wind:Emitter2D;
      
      public var viewPort:Rectangle;
      
      public var maxStrongWind:Number;
      
      public var minStrongWind:Number;
      
      public var fallSpeed:Number;
      
      public var windVelocity:Number = 0;
      
      public var changeTime:Number = 0;
      
      public var windChangeTime:Number;
      
      public var windSwingPower:Number = 5;
      
      public var maxParticles:int = 15;
      
      public var strongWind:Signal;
      
      public var weakWind:Signal;
      
      public var strongWinds:Boolean;
      
      public var blowingRight:Boolean;
      
      public var ignoreMe:Boolean;
      
      private var startSide:LineZone;
      
      private var windZone:PointZone;
      
      private var windAction:Wind;
      
      private var counter:Random;
      
      private var emitterRadius:Number;
      
      private var emitterWidth:Number;
      
      private var deathRadius:Number;
      
      private var center:Point;
      
      public function SurvivalWind(viewPort:Rectangle, windSwingPower:Number = 5, directionalTime:Number = 30, maxStrongWind:Number = 500, minStrongWind:Number = 125, fallSpeed:Number = 100, buffer:Number = 0, ignoreLevel:int = 0)
      {
         var bitmapData:BitmapData = null;
         super();
         ignoreMe = PerformanceUtils.qualityLevel < ignoreLevel;
         if(!ignoreMe)
         {
            center = new Point(viewPort.width / 2,viewPort.height / 2);
            emitterRadius = Math.sqrt(Math.pow(center.x,2) + Math.pow(center.y,2)) + buffer;
            emitterWidth = Math.sqrt(Math.pow(viewPort.width,2) + Math.pow(viewPort.height,2)) + buffer;
            deathRadius = Math.sqrt(Math.pow(emitterRadius,2) + Math.pow(emitterWidth,2)) + buffer;
            wind = new Emitter2D();
            counter = new Random(5,5);
            wind.counter = counter;
            bitmapData = BitmapUtils.createBitmapData(new Dot(2));
            wind.addInitializer(new BitmapImage(bitmapData));
            wind.addInitializer(new ScaleImageInit(0.5,1.5));
            windZone = new PointZone(new Point());
            wind.addInitializer(new Velocity(windZone));
            startSide = new LineZone(new Point(),new Point());
            wind.addInitializer(new Position(startSide));
            wind.addAction(new Move());
            wind.addAction(new DeathZone(new RectangleZone(-emitterWidth,-emitterRadius,emitterWidth,emitterRadius),true));
            wind.addAction(new RandomDrift(maxStrongWind / 2,fallSpeed));
            windAction = new Wind();
            wind.addAction(windAction);
         }
         this.viewPort = viewPort;
         this.maxStrongWind = maxStrongWind;
         this.minStrongWind = minStrongWind;
         this.fallSpeed = fallSpeed;
         this.windChangeTime = directionalTime;
         this.windSwingPower = windSwingPower;
         this.strongWinds = false;
         this.blowingRight = true;
         this.strongWind = new Signal(Boolean);
         this.weakWind = new Signal(Boolean);
      }
      
      public function changeWindDirection(direction:Number) : void
      {
         var windDirection:Number = NaN;
         windVelocity = maxStrongWind * direction;
         if(!ignoreMe)
         {
            windZone.point = new Point(windVelocity,fallSpeed);
            windAction.setVelocityX(windVelocity);
            windDirection = Math.atan2(fallSpeed,-windVelocity);
            counter.maxRate = int(Math.max(counter.minRate + 1,Math.abs(windVelocity / 10 / SurvivalWindSystem.updateRatio)));
            counter.maxRate = Math.min(counter.maxRate,maxParticles);
            startSide.startX = center.x - Math.sin(windDirection) * emitterWidth / 2 + Math.cos(windDirection) * emitterRadius;
            startSide.startY = center.y - Math.sin(windDirection) * emitterRadius - Math.cos(windDirection) * emitterWidth / 2;
            startSide.endX = center.x + Math.sin(windDirection) * emitterWidth / 2 + Math.cos(windDirection) * emitterRadius;
            startSide.endY = center.y - Math.sin(windDirection) * emitterRadius + Math.cos(windDirection) * emitterWidth / 2;
         }
         var strong:Boolean = Math.abs(windVelocity) > minStrongWind;
         var right:Boolean = direction >= 0;
         if(strong && !strongWinds)
         {
            strongWind.dispatch(right);
         }
         if(!strong && strongWinds)
         {
            weakWind.dispatch(right);
         }
         if(blowingRight != right)
         {
            weakWind.dispatch(right);
         }
         strongWinds = strong;
         blowingRight = right;
      }
      
      public function getWindVelocity() : Point
      {
         return new Point(windVelocity,fallSpeed);
      }
   }
}

