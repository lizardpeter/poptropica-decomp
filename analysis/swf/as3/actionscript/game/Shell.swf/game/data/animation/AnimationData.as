package game.data.animation
{
   public class AnimationData
   {
      
      public var duration:Number;
      
      public var animClass:Class;
      
      public function AnimationData(param1:Class = null, param2:Number = NaN)
      {
         super();
         this.animClass = param1;
         this.duration = param2;
      }
      
      public function duplicate() : AnimationData
      {
         var _loc1_:AnimationData = new AnimationData();
         _loc1_.animClass = this.animClass;
         _loc1_.duration = this.duration;
         return _loc1_;
      }
   }
}

