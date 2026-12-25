package game.systems.entity.character
{
   import ash.core.Engine;
   import ash.core.NodeList;
   import flash.display.DisplayObjectContainer;
   import game.nodes.entity.character.CharacterDepthNode;
   import game.nodes.entity.character.NpcNode;
   import game.systems.GameSystem;
   
   public class CharacterDepthSystem extends GameSystem
   {
      
      private var _npcs:NodeList;
      
      public function CharacterDepthSystem()
      {
         super(CharacterDepthNode,updateNode);
         super._defaultPriority = 15;
      }
      
      override public function addToEngine(param1:Engine) : void
      {
         super.addToEngine(param1);
         _npcs = param1.getNodeList(NpcNode);
      }
      
      public function updateNode(param1:CharacterDepthNode, param2:Number) : void
      {
         if(param1.collider.isHit)
         {
            if(param1.depthChecker.checkForLand)
            {
               if(param1.motion.acceleration.y == 0)
               {
                  updateDepth(param1);
                  param1.depthChecker.checkForLand = false;
               }
            }
         }
         else
         {
            param1.depthChecker.checkForLand = true;
         }
      }
      
      public function updateDepth(param1:CharacterDepthNode) : void
      {
         var _loc5_:NpcNode = null;
         var _loc7_:Vector.<NpcNode> = undefined;
         var _loc4_:Vector.<NpcNode> = undefined;
         var _loc2_:DisplayObjectContainer = null;
         var _loc8_:int = 0;
         var _loc3_:int = 0;
         var _loc6_:int = 0;
         _loc5_ = _npcs.head;
         while(_loc5_)
         {
            if(!_loc5_.npc.ignoreDepth)
            {
               if(_loc5_.display.displayObject.parent == param1.display.displayObject.parent)
               {
                  if(_loc5_.spatial.y <= param1.motion.y)
                  {
                     if(!_loc7_)
                     {
                        _loc7_ = new Vector.<NpcNode>();
                     }
                     _loc7_.push(_loc5_);
                  }
                  else
                  {
                     if(!_loc4_)
                     {
                        _loc4_ = new Vector.<NpcNode>();
                     }
                     _loc4_.push(_loc5_);
                  }
               }
            }
            _loc5_ = _loc5_.next;
         }
         if(_loc7_)
         {
            _loc2_ = param1.display.container;
            _loc8_ = _loc2_.getChildIndex(_loc7_[0].display.displayObject);
            _loc6_ = 1;
            while(_loc6_ < _loc7_.length)
            {
               _loc8_ = Math.max(_loc2_.getChildIndex(_loc7_[_loc6_].display.displayObject),_loc8_);
               _loc6_++;
            }
            _loc3_ = _loc2_.getChildIndex(param1.display.displayObject);
            if(_loc8_ >= _loc3_)
            {
               _loc2_.setChildIndex(param1.display.displayObject,_loc8_);
            }
            _loc7_ = null;
            _loc4_ = null;
         }
         else if(_loc4_)
         {
            _loc2_ = param1.display.container;
            _loc8_ = _loc2_.getChildIndex(_loc4_[0].display.displayObject);
            _loc6_ = 1;
            while(_loc6_ < _loc4_.length)
            {
               _loc8_ = Math.min(_loc2_.getChildIndex(_loc4_[_loc6_].display.displayObject),_loc8_);
               _loc6_++;
            }
            _loc3_ = _loc2_.getChildIndex(param1.display.displayObject);
            if(_loc8_ <= _loc3_)
            {
               _loc2_.setChildIndex(param1.display.displayObject,_loc8_);
            }
            _loc7_ = null;
            _loc4_ = null;
         }
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         param1.releaseNodeList(CharacterDepthNode);
         param1.releaseNodeList(NpcNode);
         _npcs = null;
         super.removeFromEngine(param1);
      }
   }
}

