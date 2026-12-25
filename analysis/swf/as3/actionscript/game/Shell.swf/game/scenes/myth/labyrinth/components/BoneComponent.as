package game.scenes.myth.labyrinth.components
{
   import ash.core.Component;
   
   public class BoneComponent extends Component
   {
      
      public var keeper:Boolean;
      
      public var on:Boolean;
      
      public var transition:Boolean = false;
      
      public function BoneComponent(keeper:Boolean = false, on:Boolean = true)
      {
         super();
         this.keeper = keeper;
         this.on = on;
      }
   }
}

