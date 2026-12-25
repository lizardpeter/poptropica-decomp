package game.components
{
   import ash.core.Component;
   import org.osflash.signals.Signal;
   
   public class Viewport extends Component
   {
      
      public var changed:Signal;
      
      private var _width:Number;
      
      private var _height:Number;
      
      public function Viewport(param1:Number = 0, param2:Number = 0)
      {
         super();
         _width = param1;
         _height = param2;
         changed = new Signal(Viewport);
      }
      
      public function get width() : Number
      {
         return _width;
      }
      
      public function set width(param1:Number) : void
      {
         if(!isNaN(param1))
         {
            _width = param1;
            changed.dispatch(this);
         }
      }
      
      public function get height() : Number
      {
         return _height;
      }
      
      public function set height(param1:Number) : void
      {
         if(!isNaN(param1))
         {
            _height = param1;
            changed.dispatch(this);
         }
      }
      
      public function setDimensions(param1:Number = NaN, param2:Number = NaN) : void
      {
         var _loc3_:Boolean = false;
         if(!isNaN(param1))
         {
            _width = param1;
            _loc3_ = true;
         }
         if(!isNaN(param2))
         {
            _height = param2;
            _loc3_ = true;
         }
         if(_loc3_)
         {
            changed.dispatch(this);
         }
      }
   }
}

