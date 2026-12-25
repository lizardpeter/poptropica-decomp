package game.systems.specialAbility.character
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import ash.core.System;
   import engine.components.Spatial;
   import game.components.specialAbility.character.Toss;
   import game.nodes.specialAbility.character.TossNode;
   import game.util.CharUtils;
   
   public class TossSystem extends System
   {
      
      private var _nodes:NodeList;
      
      public function TossSystem()
      {
         super();
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         _nodes = param1.getNodeList(TossNode);
         super._defaultPriority = 2;
      }
      
      override public function update(param1:Number) : void
      {
         var _loc2_:TossNode = null;
         var _loc5_:Toss = null;
         var _loc4_:Spatial = null;
         var _loc3_:Spatial = null;
         _loc2_ = _nodes.head;
         while(_loc2_)
         {
            _loc5_ = _loc2_.toss;
            _loc4_ = _loc2_.spatial;
            _loc3_ = CharUtils.getJoint(_loc5_.player,"hand1").get(Spatial);
            _loc5_.vy += _loc5_.ay;
            if(_loc5_.vy < 0)
            {
               _loc4_.y += _loc5_.vy;
               _loc4_.rotation += 7;
            }
            else if(_loc4_.y < _loc3_.y)
            {
               _loc4_.y += _loc5_.vy;
               _loc4_.rotation += 6.8;
            }
            _loc2_ = _loc2_.next;
         }
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(TossNode);
         _nodes = null;
      }
   }
}

