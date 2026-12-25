package game.components.ui
{
   import ash.core.Component;
   import flash.text.TextField;
   
   public class CursorLabel extends Component
   {
      
      public var textField:TextField;
      
      public var offsetY:int = -17;
      
      public function CursorLabel(param1:TextField = null)
      {
         super();
         this.textField = param1;
      }
   }
}

