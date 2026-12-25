package game.scenes.virusHunter.shared.components
{
   import ash.core.Component;
   import ash.core.Entity;
   import flash.utils.Dictionary;
   
   public class WeaponSlots extends Component
   {
      
      public var active:Entity;
      
      public var slots:Dictionary = new Dictionary();
      
      public var shut:Number = 0;
      
      public function WeaponSlots()
      {
         super();
      }
   }
}

