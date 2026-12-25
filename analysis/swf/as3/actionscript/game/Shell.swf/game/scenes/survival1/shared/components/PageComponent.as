package game.scenes.survival1.shared.components
{
   import ash.core.Component;
   import ash.core.Entity;
   import engine.components.Display;
   
   public class PageComponent extends Component
   {
      
      public var isLeft:Boolean = false;
      
      public var backEntity:Entity;
      
      public var backDisplay:Display;
      
      public var frontDisplay:Display;
      
      public var frontFacing:Boolean = true;
      
      public function PageComponent()
      {
         super();
      }
   }
}

