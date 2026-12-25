package game.components.ui
{
   import ash.core.Component;
   import ash.core.Entity;
   
   public class Button extends Component
   {
      
      public var value:*;
      
      public var invalidate:Boolean = false;
      
      public var active:Boolean = true;
      
      private var _currentState:String = "up";
      
      private var _isSelected:Boolean = false;
      
      public var _disableInvalidate:Boolean = false;
      
      private var _isDisabled:Boolean = false;
      
      public var isAnimate:Boolean = false;
      
      public function Button()
      {
         super();
      }
      
      public function get currentState() : String
      {
         return _currentState;
      }
      
      public function set state(param1:String) : void
      {
         switch(param1)
         {
            case "up":
               this.isDisabled = false;
               _currentState = "up";
               invalidate = true;
               break;
            case "down":
               this.isDisabled = false;
               _currentState = "down";
               invalidate = true;
               break;
            case "over":
               this.isDisabled = false;
               _currentState = "over";
               invalidate = true;
               break;
            case "disabled":
               this.isDisabled = true;
               break;
            case "selected":
               this.isSelected = true;
               break;
            default:
               trace("Error :: Button :: invalid state value: " + param1);
         }
      }
      
      public function get isSelected() : Boolean
      {
         return _isSelected;
      }
      
      public function set isSelected(param1:Boolean) : void
      {
         if(_isSelected != param1)
         {
            _isSelected = param1;
            invalidate = true;
         }
      }
      
      public function toggleSelected() : void
      {
         _isSelected = !_isSelected;
         invalidate = true;
      }
      
      public function get isDisabled() : Boolean
      {
         return _isDisabled;
      }
      
      public function set isDisabled(param1:Boolean) : void
      {
         if(_isDisabled != param1)
         {
            _isDisabled = param1;
            invalidate = true;
            _disableInvalidate = true;
            if(!param1)
            {
               active = true;
               _currentState = "up";
            }
            else
            {
               _currentState = "disabled";
            }
         }
      }
      
      public function downHandler(param1:Entity = null) : void
      {
         if(!isDisabled)
         {
            invalidate = true;
            _currentState = "down";
         }
      }
      
      public function overHandler(param1:Entity = null) : void
      {
         if(!isDisabled)
         {
            invalidate = true;
            _currentState = "over";
         }
      }
      
      public function upHandler(param1:Entity = null) : void
      {
         if(!isDisabled)
         {
            invalidate = true;
            _currentState = "over";
         }
      }
      
      public function outHandler(param1:Entity = null) : void
      {
         if(!isDisabled)
         {
            invalidate = true;
            _currentState = "up";
         }
      }
      
      public function clickHandler(param1:Entity = null) : void
      {
      }
   }
}

