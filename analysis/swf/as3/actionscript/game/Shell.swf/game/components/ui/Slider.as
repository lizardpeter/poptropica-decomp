package game.components.ui
{
   import ash.core.Component;
   
   public class Slider extends Component
   {
      
      public var inverse:Boolean;
      
      public function Slider(param1:Boolean = false)
      {
         super();
         this.inverse = param1;
      }
   }
}

