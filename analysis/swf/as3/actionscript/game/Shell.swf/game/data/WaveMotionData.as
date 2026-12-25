package game.data
{
   public class WaveMotionData
   {
      
      public var normalValue:Number;
      
      public var property:String;
      
      public var magnitude:Number;
      
      public var rate:Number;
      
      public var type:String = "sin";
      
      public var radians:Number = 0;
      
      public var useTime:Boolean = false;
      
      public function WaveMotionData(param1:String = "", param2:Number = 0, param3:Number = 1, param4:String = "sin", param5:Number = 0, param6:Boolean = false)
      {
         super();
         this.property = param1;
         this.magnitude = param2;
         this.rate = param3;
         this.type = param4;
         this.radians = param5;
         this.useTime = param6;
      }
      
      public function clone() : WaveMotionData
      {
         return new WaveMotionData(this.property,this.magnitude,this.rate,this.type,this.radians,this.useTime);
      }
   }
}

