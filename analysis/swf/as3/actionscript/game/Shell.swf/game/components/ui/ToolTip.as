package game.components.ui
{
   import ash.core.Component;
   
   public class ToolTip extends Component
   {
      
      public var showing:Boolean;
      
      public var viewedOnce:Boolean;
      
      public var type:String;
      
      public var loadingAsset:Boolean;
      
      public var label:String;
      
      public function ToolTip()
      {
         super();
      }
   }
}

