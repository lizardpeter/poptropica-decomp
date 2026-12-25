package game.scenes.mocktropica.cheeseInterior.nodes
{
   import ash.core.Node;
   import engine.components.Display;
   import game.components.entity.VariableTimeline;
   import game.scenes.mocktropica.cheeseInterior.components.CheeseMachine;
   
   public class CheeseMachineNode extends Node
   {
      
      public var timeline:VariableTimeline;
      
      public var machine:CheeseMachine;
      
      public var display:Display;
      
      public function CheeseMachineNode()
      {
         super();
      }
   }
}

