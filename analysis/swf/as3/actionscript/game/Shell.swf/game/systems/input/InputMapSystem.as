package game.systems.input
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import game.components.input.Input;
   import game.nodes.input.InputNode;
   
   public class InputMapSystem extends System
   {
      
      private var _nodes:NodeList;
      
      public function InputMapSystem()
      {
         super();
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         _nodes = param1.getNodeList(InputNode);
         _nodes.nodeRemoved.add(nodeRemoved);
         super._defaultPriority = 2;
      }
      
      override public function update(param1:Number) : void
      {
         var _loc2_:InputNode = null;
         var _loc3_:Input = null;
         _loc2_ = _nodes.head;
         while(_loc2_)
         {
            _loc3_ = _loc2_.input;
            if(!_loc3_.lockInput)
            {
               if(_loc3_.inputStateChange)
               {
                  if(_loc3_.inputStateDown)
                  {
                     _loc3_.inputActive = true;
                     _loc3_.inputDown.dispatch(_loc3_);
                  }
                  else
                  {
                     _loc3_.inputActive = false;
                     _loc3_.inputUp.dispatch(_loc3_);
                  }
                  _loc3_.inputStateChange = false;
               }
            }
            if(!_loc3_.lockPosition)
            {
               _loc3_.target.x = _loc3_.container.mouseX;
               _loc3_.target.y = _loc3_.container.mouseY;
               if(_loc3_.container.mouseX == 5 && _loc3_.container.mouseY == 5)
               {
                  _loc3_.offscreen = true;
               }
               else
               {
                  _loc3_.offscreen = false;
               }
            }
            _loc2_ = _loc2_.next;
         }
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(InputNode);
         _nodes = null;
      }
      
      private function nodeRemoved(param1:InputNode) : void
      {
         param1.input.removeAllSignals();
      }
   }
}

