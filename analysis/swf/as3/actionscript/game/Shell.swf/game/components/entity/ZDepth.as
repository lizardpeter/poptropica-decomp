package game.components.entity
{
   import ash.core.Component;
   import flash.display.DisplayObject;
   
   public class ZDepth extends Component
   {
      
      private var _z:int;
      
      public var _displayObject:DisplayObject;
      
      public var _updateDepth:Boolean = true;
      
      public var _invalidate:Boolean = true;
      
      public var fixed:Boolean = true;
      
      public var ignore:Boolean = false;
      
      public function ZDepth(param1:Number = NaN)
      {
         super();
         if(!isNaN(param1))
         {
            _z = param1;
         }
      }
      
      public function get z() : int
      {
         return _z;
      }
      
      public function set z(param1:int) : void
      {
         if(param1 != z)
         {
            _updateDepth = true;
            _z = param1;
         }
      }
   }
}

