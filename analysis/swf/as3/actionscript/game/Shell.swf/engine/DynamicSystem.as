package engine
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   
   public class DynamicSystem extends System
   {
      
      private var _nodeTypes:Array;
      
      private var _game:Engine;
      
      public function DynamicSystem()
      {
         super();
         _nodeTypes = [];
      }
      
      public function getNodeList(param1:Engine, param2:Class) : NodeList
      {
         var _loc4_:Number = NaN;
         _game = param1;
         var _loc3_:Boolean = true;
         _loc4_ = 0;
         while(_loc4_ < _nodeTypes.length)
         {
            if(_nodeTypes[_loc4_] == param2)
            {
               _loc3_ = false;
               break;
            }
            _loc4_++;
         }
         if(_loc3_)
         {
            _nodeTypes.push(param2);
         }
         return param1.getNodeList(param2);
      }
      
      public function get active() : Boolean
      {
         var _loc1_:Number = NaN;
         _loc1_ = 0;
         while(_loc1_ < _nodeTypes.length)
         {
            if(_game.hasNodeList(_nodeTypes[_loc1_]))
            {
               return true;
            }
            _loc1_++;
         }
         return false;
      }
   }
}

