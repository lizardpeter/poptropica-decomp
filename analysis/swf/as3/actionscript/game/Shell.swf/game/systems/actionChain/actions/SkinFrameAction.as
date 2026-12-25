package game.systems.actionChain.actions
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.group.Group;
   import flash.display.MovieClip;
   import game.components.timeline.Timeline;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.actionChain.ActionCommand;
   import game.util.SkinUtils;
   import game.util.TimelineUtils;
   
   public class SkinFrameAction extends ActionCommand
   {
      
      private var partType:String;
      
      private var startFrame:*;
      
      private var mode:String;
      
      private var endLabel:*;
      
      private var childName:String;
      
      private var _callback:Function;
      
      public function SkinFrameAction(param1:Entity, param2:String, param3:*, param4:String = "play", param5:* = "ending", param6:String = null)
      {
         super();
         entity = param1;
         this.partType = param2;
         this.startFrame = param3;
         this.mode = param4;
         this.endLabel = param5;
         this.childName = param6;
      }
      
      override public function preExecute(param1:Function, param2:Group, param3:SpecialAbilityNode = null) : void
      {
         var _loc5_:Timeline = null;
         var _loc6_:MovieClip = null;
         _callback = param1;
         var _loc4_:Entity = SkinUtils.getSkinPartEntity(entity,partType);
         if(childName)
         {
            _loc6_ = MovieClip(_loc4_.get(Display).displayObject);
            _loc4_ = TimelineUtils.convertClip(_loc6_[childName],param2);
            _loc5_ = _loc4_.get(Timeline);
         }
         else
         {
            _loc5_ = _loc4_.get(Timeline);
         }
         switch(mode)
         {
            case "gotoAndPlay":
               _loc5_.gotoAndPlay(startFrame);
               break;
            case "gotoAndStop":
               _loc5_.gotoAndStop(startFrame);
               break;
            case "stop":
               _loc5_.stop();
               break;
            case "play":
               _loc5_.play();
         }
         TimelineUtils.onLabel(_loc4_,endLabel,doneAnim);
      }
      
      private function doneAnim() : void
      {
         _callback();
      }
   }
}

