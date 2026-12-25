package game.components.hit
{
   import ash.core.Component;
   import flash.utils.Dictionary;
   
   public class ValidHit extends Component
   {
      
      public var inverse:Boolean;
      
      public var hitIds:Dictionary;
      
      public function ValidHit(... rest)
      {
         var _loc2_:int = 0;
         super();
         hitIds = new Dictionary();
         _loc2_ = 0;
         while(_loc2_ < rest.length)
         {
            hitIds[rest[_loc2_]] = true;
            _loc2_++;
         }
         inverse = false;
      }
      
      public function setHitValidState(param1:String, param2:Boolean = true) : void
      {
         if(inverse)
         {
            param2 = !param2;
         }
         hitIds[param1] = param2;
      }
   }
}

