package game.scenes.virusHunter.shared.components
{
   import ash.core.Component;
   import flash.utils.Dictionary;
   
   public class KillCount extends Component
   {
      
      public var count:Dictionary;
      
      public function KillCount()
      {
         super();
         this.count = new Dictionary();
      }
   }
}

