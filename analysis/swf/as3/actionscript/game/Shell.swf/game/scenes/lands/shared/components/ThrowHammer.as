package game.scenes.lands.shared.components
{
   import ash.core.Component;
   
   public class ThrowHammer extends Component
   {
      
      public var onHammerReturn:Function;
      
      public var waitCount:int = 0;
      
      public function ThrowHammer(onReturn:Function = null)
      {
         super();
         this.onHammerReturn = onReturn;
      }
   }
}

