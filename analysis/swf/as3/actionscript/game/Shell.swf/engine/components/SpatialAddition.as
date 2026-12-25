package engine.components
{
   import ash.core.Component;
   
   public class SpatialAddition extends Component
   {
      
      public var _x:Number = 0;
      
      public var _y:Number = 0;
      
      public var _rotation:Number = 0;
      
      public var _scaleX:Number = 0;
      
      public var _scaleY:Number = 0;
      
      public var _invalidate:Boolean = false;
      
      public function SpatialAddition(param1:Number = 0, param2:Number = 0, param3:Number = 0)
      {
         super();
         this.x = param1;
         this.y = param2;
         this.rotation = param3;
      }
      
      final public function set x(param1:Number) : void
      {
         _x = param1;
         _invalidate = true;
      }
      
      final public function get x() : Number
      {
         return _x;
      }
      
      final public function set y(param1:Number) : void
      {
         _y = param1;
         _invalidate = true;
      }
      
      final public function get y() : Number
      {
         return _y;
      }
      
      final public function set scaleX(param1:Number) : void
      {
         _scaleX = param1;
         _invalidate = true;
      }
      
      final public function get scaleX() : Number
      {
         return _scaleX;
      }
      
      final public function set scaleY(param1:Number) : void
      {
         _scaleY = param1;
         _invalidate = true;
      }
      
      final public function get scaleY() : Number
      {
         return _scaleY;
      }
      
      final public function set rotation(param1:Number) : void
      {
         _rotation = param1;
         _invalidate = true;
      }
      
      final public function get rotation() : Number
      {
         return _rotation;
      }
      
      public function reset() : void
      {
         x = y = rotation = 0;
      }
   }
}

