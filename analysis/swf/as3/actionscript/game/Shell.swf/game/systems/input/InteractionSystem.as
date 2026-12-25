package game.systems.input
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Interaction;
   import game.components.input.Input;
   import game.nodes.input.InputNode;
   import game.nodes.input.InteractionNode;
   import game.util.EntityUtils;
   
   public class InteractionSystem extends System
   {
      
      private var _nodes:NodeList;
      
      private var _input:Input;
      
      public function InteractionSystem()
      {
         super();
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         _nodes = param1.getNodeList(InteractionNode);
         _nodes.nodeRemoved.add(nodeRemoved);
         var _loc2_:NodeList = param1.getNodeList(InputNode);
         var _loc3_:InputNode = _loc2_.head;
         _input = _loc3_.input;
      }
      
      override public function update(param1:Number) : void
      {
         var _loc2_:InteractionNode = null;
         var _loc3_:Interaction = null;
         _loc2_ = _nodes.head;
         while(_loc2_)
         {
            if(!EntityUtils.sleeping(_loc2_.entity))
            {
               _loc3_ = _loc2_.interaction;
               if(!_loc3_._manualLock)
               {
                  _loc3_._lock = _input.lockInput;
               }
               if(!_input.lockInput)
               {
                  if(_loc3_.invalidate)
                  {
                     _loc3_.invalidate = false;
                     if(_loc3_._keyIsDown || _loc3_.keyIsDown)
                     {
                        _loc3_.keyIsDown = _loc3_._keyIsDown;
                        if(_loc3_._keyIsDown)
                        {
                           _loc3_.keyDown.dispatch(_loc2_.entity);
                           _loc3_._keyIsDown = 0;
                           _loc3_.invalidate = true;
                        }
                        else
                        {
                           _loc3_.keyDownEvent = null;
                        }
                     }
                     if(_loc3_._keyIsUp || _loc3_.keyIsUp)
                     {
                        _loc3_.keyIsUp = _loc3_._keyIsUp;
                        if(_loc3_._keyIsUp)
                        {
                           _loc3_.keyUp.dispatch(_loc2_.entity);
                           _loc3_._keyIsUp = 0;
                           _loc3_.invalidate = true;
                        }
                        else
                        {
                           _loc3_.keyUpEvent = null;
                        }
                     }
                  }
               }
            }
            _loc2_ = _loc2_.next;
         }
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(InputNode);
         param1.releaseNodeList(InteractionNode);
         _nodes = null;
         _input = null;
      }
      
      private function nodeRemoved(param1:InteractionNode) : void
      {
         param1.interaction.removeAll();
      }
   }
}

