package game.components.ui
{
   import ash.core.Component;
   import flash.ui.MouseCursorData;
   
   public class Cursor extends Component
   {
      
      public var defaultType:String;
      
      public var _invalidate:Boolean = false;
      
      public var transparent:Boolean = false;
      
      public var _cursorData:MouseCursorData;
      
      private var _type:String;
      
      public function Cursor(param1:String = null)
      {
         super();
         if(param1 != null)
         {
            this.type = this.defaultType = param1;
         }
      }
      
      public function set type(param1:String) : void
      {
         if(_type != param1)
         {
            _invalidate = true;
            _type = param1;
         }
      }
      
      public function get type() : String
      {
         return _type;
      }
   }
}

