package game.components.render
{
   import ash.core.Component;
   
   public class LightOverlay extends Component
   {
      
      public var darkAlpha:Number;
      
      public var loAlpha:Number;
      
      public var hiAlpha:Number;
      
      public var color:uint;
      
      public function LightOverlay(param1:Number = 0.9, param2:uint = 0)
      {
         super();
         this.darkAlpha = param1;
         this.color = param2;
      }
   }
}

