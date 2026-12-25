package game.systems.entity.character
{
   import ash.core.Entity;
   import game.components.entity.character.Talk;
   import game.components.entity.character.part.SkinPart;
   import game.components.entity.character.part.eye.Eyes;
   import game.nodes.entity.character.TalkRigNode;
   import game.systems.GameSystem;
   import game.util.CharUtils;
   import game.util.SkinUtils;
   
   public class TalkRigSystem extends GameSystem
   {
      
      private const TALK_DELAY:int = 90;
      
      public function TalkRigSystem()
      {
         super(TalkRigNode,updateNode);
         super._defaultPriority = 2;
      }
      
      private function updateNode(param1:TalkRigNode, param2:Number) : void
      {
         var _loc4_:SkinPart = null;
         var _loc5_:* = null;
         var _loc7_:Eyes = null;
         var _loc3_:Entity = null;
         var _loc6_:Talk = param1.talk;
         if(_loc6_._active)
         {
            if(_loc6_.isStart)
            {
               _loc6_.isStart = false;
               _loc4_ = param1.skin.getSkinPart("mouth");
               _loc4_.setValue(_loc6_.talkPart,false);
               _loc4_.lock = true;
               if(_loc6_.adjustEyes)
               {
                  _loc3_ = CharUtils.getPart(param1.entity,"eyes");
                  if(_loc3_)
                  {
                     _loc7_ = _loc3_.get(Eyes);
                     if(_loc7_)
                     {
                        _loc7_.permanentState = SkinUtils.getSkinPart(param1.entity,"eyeState").permanent;
                        _loc7_.previousStore();
                        _loc7_.state = "talk";
                        _loc7_.pupilState = "front";
                        _loc7_.locked = true;
                     }
                  }
               }
            }
            else if(_loc6_.isEnd)
            {
               _loc6_._active = false;
               _loc6_.isEnd = false;
               _loc4_ = param1.skin.getSkinPart("mouth");
               if(_loc4_.value == _loc6_.talkPart)
               {
                  _loc4_.lock = false;
                  _loc4_.revertValue();
                  if(_loc6_.adjustEyes)
                  {
                     _loc3_ = CharUtils.getPart(param1.entity,"eyes");
                     if(_loc3_)
                     {
                        _loc7_ = _loc3_.get(Eyes);
                        if(_loc7_)
                        {
                           _loc7_.locked = false;
                           _loc7_.previousApply();
                        }
                     }
                  }
               }
            }
         }
      }
   }
}

