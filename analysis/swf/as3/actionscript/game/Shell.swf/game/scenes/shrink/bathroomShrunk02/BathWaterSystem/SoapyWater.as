package game.scenes.shrink.bathroomShrunk02.BathWaterSystem
{
   import ash.core.Component;
   import engine.components.Spatial;
   import flash.geom.Point;
   import game.scenes.shrink.shared.data.ValueCurve.ValueCurve;
   
   public class SoapyWater extends Component
   {
      
      public var soap:Spatial;
      
      public var time:Number;
      
      public var fillTime:Number;
      
      public var drainTime:Number;
      
      public var fillDirection:Number;
      
      public var tubFilledCurve:ValueCurve;
      
      public function SoapyWater(soap:Spatial, filledHeight:Number, drainedHeight:Number, fillTime:Number = 8, drainTime:Number = 16, filled:Boolean = false)
      {
         super();
         this.soap = soap;
         this.fillTime = fillTime;
         this.drainTime = drainTime;
         time = filled ? 0.99 : 0.01;
         filling = filled;
         tubFilledCurve = new ValueCurve(null,new Point(drainedHeight,filledHeight));
      }
      
      public function get filling() : Boolean
      {
         return fillDirection > 0;
      }
      
      public function set filling(fill:Boolean) : void
      {
         fillDirection = fill ? 1 : -1;
      }
   }
}

