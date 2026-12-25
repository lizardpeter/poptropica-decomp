package game.scenes.lands.shared.nodes
{
   import ash.core.Node;
   import engine.components.Audio;
   import game.scenes.lands.shared.components.LandGameComponent;
   
   public class LandGameNode extends Node
   {
      
      public var game:LandGameComponent;
      
      public var audio:Audio;
      
      public function LandGameNode()
      {
         super();
      }
   }
}

