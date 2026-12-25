package engine.components
{
   import ash.core.Component;
   
   public class Spatial extends Component
   {
      
      private var _scaleX:Number;
      
      private var _scaleY:Number;
      
      private var _width:Number;
      
      private var _height:Number;
      
      private var _scale:Number = 1;
      
      public var _x:Number;
      
      public var _y:Number;
      
      public var _rotation:Number;
      
      public var _updateWidth:Boolean = false;
      
      public var _updateHeight:Boolean = false;
      
      public var _updateX:Boolean = false;
      
      public var _updateY:Boolean = false;
      
      public var _updateRotation:Boolean = false;
      
      public var _invalidate:Boolean = true;
      
      public function Spatial(param1:Number = NaN, param2:Number = NaN)
      {
         super();
         this.x = param1;
         this.y = param2;
      }
      
      final public function set x(param1:Number) : void
      {
         _x = param1;
         _updateX = true;
         _invalidate = true;
      }
      
      final public function get x() : Number
      {
         return _x;
      }
      
      final public function set y(param1:Number) : void
      {
         _y = param1;
         _updateY = true;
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
         _updateRotation = true;
         _invalidate = true;
      }
      
      final public function get rotation() : Number
      {
         return _rotation;
      }
      
      final public function set width(param1:Number) : void
      {
         _width = param1;
         _updateWidth = true;
         _invalidate = true;
      }
      
      final public function set height(param1:Number) : void
      {
         _height = param1;
         _updateHeight = true;
         _invalidate = true;
      }
      
      final public function set scale(param1:Number) : void
      {
         _scale = param1;
         if(this.scaleX >= 0 || isNaN(this.scaleX))
         {
            this.scaleX = param1;
         }
         else
         {
            this.scaleX = -param1;
         }
         if(this.scaleY >= 0 || isNaN(this.scaleY))
         {
            this.scaleY = param1;
         }
         else
         {
            this.scaleY = -param1;
         }
         _invalidate = true;
      }
      
      final public function get width() : Number
      {
         return _width;
      }
      
      final public function get height() : Number
      {
         return _height;
      }
      
      final public function get scale() : Number
      {
         return _scale;
      }
      
      final public function reset() : void
      {
         x = y = rotation = 0;
         scale = 1;
         _width = _height = NaN;
         _updateHeight = _updateWidth = false;
         _invalidate = true;
      }
   }
}

