package game.util
{
   import flash.display.FrameLabel;
   import flash.display.MovieClip;
   
   public class MovieClipUtils
   {
      
      public function MovieClipUtils()
      {
         super();
      }
      
      public static function hasLabel(param1:MovieClip, param2:String) : Boolean
      {
         var _loc3_:int = 0;
         var _loc5_:FrameLabel = null;
         var _loc4_:int = int(param1.currentLabels.length);
         _loc3_;
         while(_loc3_ < _loc4_)
         {
            _loc5_ = param1.currentLabels[_loc3_];
            if(_loc5_.name == param2)
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
   }
}

