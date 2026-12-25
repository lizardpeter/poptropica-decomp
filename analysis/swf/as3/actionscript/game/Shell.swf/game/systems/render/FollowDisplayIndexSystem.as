package game.systems.render
{
   import flash.display.DisplayObjectContainer;
   import game.nodes.render.FollowDisplayIndexNode;
   import game.systems.GameSystem;
   
   public class FollowDisplayIndexSystem extends GameSystem
   {
      
      public function FollowDisplayIndexSystem()
      {
         super(FollowDisplayIndexNode,updateNode);
         this._defaultPriority = 93;
      }
      
      private function updateNode(param1:FollowDisplayIndexNode, param2:Number) : void
      {
         var _loc3_:DisplayObjectContainer = null;
         var _loc4_:int = 0;
         if(param1.follow.leader)
         {
            _loc3_ = param1.follow.leader.parent;
            if(_loc3_)
            {
               if(param1.display.displayObject.parent != _loc3_)
               {
                  _loc3_.addChild(param1.display.displayObject);
               }
               _loc4_ = _loc3_.getChildIndex(param1.follow.leader);
               _loc4_ = _loc4_ + param1.follow.indexOffset;
               if(_loc4_ < 0)
               {
                  _loc4_ = 0;
               }
               else if(_loc4_ > _loc3_.numChildren - 1)
               {
                  _loc4_ = _loc3_.numChildren - 1;
               }
               _loc3_.setChildIndex(param1.display.displayObject,_loc4_);
            }
         }
      }
   }
}

