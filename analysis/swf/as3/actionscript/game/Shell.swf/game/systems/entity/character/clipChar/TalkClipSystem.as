package game.systems.entity.character.clipChar
{
   import ash.core.Entity;
   import game.components.entity.Children;
   import game.components.entity.character.Talk;
   import game.components.timeline.Timeline;
   import game.nodes.entity.character.clipChar.TalkClipNode;
   import game.systems.GameSystem;
   import game.util.EntityUtils;
   
   public class TalkClipSystem extends GameSystem
   {
      
      private const MOUTH_VALUE:String = "talk";
      
      private const TALK_DELAY:int = 90;
      
      public function TalkClipSystem()
      {
         super(TalkClipNode,updateNode);
         super._defaultPriority = 2;
      }
      
      private function updateNode(param1:TalkClipNode, param2:Number) : void
      {
         var _loc9_:* = null;
         var _loc10_:* = null;
         var _loc4_:Timeline = null;
         var _loc7_:Children = null;
         var _loc11_:Entity = null;
         var _loc6_:Entity = null;
         var _loc8_:Talk = param1.talk;
         if(_loc8_._active)
         {
            _loc4_ = param1.entity.get(Timeline);
            _loc7_ = param1.entity.get(Children);
            if(_loc8_.isStart)
            {
               _loc8_.isStart = false;
               if(_loc4_)
               {
                  _loc4_.gotoAndPlay(_loc8_.talkLabel);
               }
               if(_loc7_)
               {
                  for each(var _loc5_:String in _loc8_.instances)
                  {
                     _loc11_ = EntityUtils.getChildById(param1.entity,_loc5_);
                     _loc11_.get(Timeline).gotoAndPlay(_loc8_.talkLabel);
                  }
               }
            }
            else if(_loc8_.isEnd)
            {
               _loc8_._active = false;
               _loc8_.isEnd = false;
               if(_loc4_)
               {
                  _loc4_.gotoAndPlay(_loc8_.mouthDefaultLabel);
               }
               if(_loc7_)
               {
                  for each(var _loc3_:String in _loc8_.instances)
                  {
                     _loc6_ = EntityUtils.getChildById(param1.entity,_loc3_);
                     _loc6_.get(Timeline).gotoAndPlay(_loc8_.mouthDefaultLabel);
                  }
               }
            }
         }
      }
   }
}

