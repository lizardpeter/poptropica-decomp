package game.components.motion
{
   import ash.core.Component;
   import game.data.WaveMotionData;
   
   public class WaveMotion extends Component
   {
      
      public var data:Vector.<WaveMotionData> = new Vector.<WaveMotionData>();
      
      public var subside:Boolean;
      
      public function WaveMotion()
      {
         super();
      }
      
      public function add(param1:WaveMotionData) : void
      {
         data.push(param1);
      }
      
      public function dataForProperty(param1:String) : WaveMotionData
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < data.length)
         {
            if(data[_loc2_].property == param1)
            {
               return data[_loc2_];
            }
            _loc2_++;
         }
         return null;
      }
   }
}

