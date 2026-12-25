package game.nodes.entity
{
   import ash.core.Node;
   import game.components.entity.MotionMaster;
   import game.components.entity.character.Player;
   
   public class MotionMasterNode extends Node
   {
      
      public var motionMaster:MotionMaster;
      
      public var player:Player;
      
      public function MotionMasterNode()
      {
         super();
      }
   }
}

