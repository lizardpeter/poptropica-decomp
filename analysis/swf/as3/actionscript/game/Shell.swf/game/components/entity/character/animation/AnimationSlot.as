package game.components.entity.character.animation
{
   import ash.core.Component;
   
   public class AnimationSlot extends Component
   {
      
      public var priority:int;
      
      public var active:Boolean = false;
      
      public var reload:Boolean = false;
      
      public function AnimationSlot()
      {
         super();
      }
   }
}

