package game.data.scene.hit
{
   public class LooperHitData extends HitDataComponent
   {
      
      public var motionRate:Number = 1;
      
      public var visualHeight:Number = NaN;
      
      public var visualWidth:Number = NaN;
      
      public var event:String = null;
      
      public var active:Boolean = true;
      
      public function LooperHitData()
      {
         super();
      }
   }
}

