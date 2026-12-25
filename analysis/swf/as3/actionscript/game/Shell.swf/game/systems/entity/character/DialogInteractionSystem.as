package game.systems.entity.character
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Id;
   import game.components.entity.Dialog;
   import game.nodes.entity.character.DialogInteractionNode;
   import org.osflash.signals.Signal;
   
   public class DialogInteractionSystem extends System
   {
      
      private var _nodes:NodeList;
      
      private var _validStates:Vector.<String> = new <String>["stand","walk","swim"];
      
      public function DialogInteractionSystem()
      {
         super();
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         var _loc2_:DialogInteractionNode = null;
         _nodes = param1.getNodeList(DialogInteractionNode);
         _nodes.nodeAdded.add(nodeAdded);
         _loc2_ = _nodes.head;
         while(_loc2_)
         {
            nodeAdded(_loc2_);
            _loc2_ = _loc2_.next;
         }
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(DialogInteractionNode);
         _nodes = null;
      }
      
      private function nodeAdded(param1:DialogInteractionNode) : void
      {
         if(param1.sceneInteraction.reached == null)
         {
            param1.sceneInteraction.reached = new Signal(Entity);
         }
         if(param1.sceneInteraction.validCharStates == null)
         {
            param1.sceneInteraction.validCharStates = _validStates.slice();
         }
         else
         {
            param1.sceneInteraction.validCharStates.concat(_validStates);
         }
         param1.sceneInteraction.reached.add(onEntityReached);
      }
      
      private function onEntityReached(param1:Entity, param2:Entity) : void
      {
         if(param2.get(Id).id.substr(0,10) == "npc_friend")
         {
            return;
         }
         var _loc3_:Dialog = param2.get(Dialog);
         if(_loc3_ != null)
         {
            _loc3_.sayCurrent();
         }
      }
   }
}

