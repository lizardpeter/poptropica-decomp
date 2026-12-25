package engine.components
{
   import ash.core.Component;
   
   public class AudioRange extends Component
   {
      
      public var radius:Number;
      
      public var minVolume:Number;
      
      public var maxVolume:Number;
      
      public var tween:Function;
      
      public function AudioRange(param1:Number, param2:Number = 0, param3:Number = 1, param4:Function = null)
      {
         super();
         this.radius = param1;
         this.minVolume = Math.max(0,param2);
         this.maxVolume = Math.min(1,param3);
         this.tween = param4;
      }
   }
}

