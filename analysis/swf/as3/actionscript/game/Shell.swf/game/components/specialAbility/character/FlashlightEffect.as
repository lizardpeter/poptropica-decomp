package game.components.specialAbility.character
{
   import ash.core.Component;
   import engine.components.Display;
   
   public class FlashlightEffect extends Component
   {
      
      public var lightRadius:uint;
      
      public var darkAlpha:Number;
      
      public var display:Display;
      
      public function FlashlightEffect(param1:Display, param2:* = 100, param3:* = 0.8)
      {
         super();
         this.display = param1;
         this.lightRadius = param2;
         this.darkAlpha = param3;
      }
   }
}

