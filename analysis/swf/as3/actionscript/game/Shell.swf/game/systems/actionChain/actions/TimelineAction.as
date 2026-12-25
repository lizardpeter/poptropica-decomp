package game.systems.actionChain.actions
{
   import ash.core.Entity;
   import engine.group.Group;
   import game.components.timeline.Timeline;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.actionChain.ActionCommand;
   
   public class TimelineAction extends ActionCommand
   {
      
      private var startLabel:String;
      
      private var waitLabel:String;
      
      private var stopAtLabel:Boolean = true;
      
      private var _callback:Function;
      
      public function TimelineAction(param1:Entity, param2:String = null, param3:String = "ending", param4:Boolean = true)
      {
         super();
         this.entity = param1;
         this.waitLabel = param3;
         this.startLabel = param2;
         this.stopAtLabel = param4;
      }
      
      override public function preExecute(param1:Function, param2:Group, param3:SpecialAbilityNode = null) : void
      {
         var _loc4_:Timeline = entity.get(Timeline) as Timeline;
         if(_loc4_)
         {
            if(startLabel != null)
            {
               _loc4_.gotoAndPlay(startLabel);
            }
            else
            {
               _loc4_.playing = true;
            }
            if(waitLabel != null)
            {
               this._callback = param1;
               _loc4_.handleLabel(waitLabel,onLabel,true);
            }
            else
            {
               param1();
            }
         }
      }
      
      private function onLabel() : void
      {
         var _loc1_:Timeline = null;
         if(stopAtLabel)
         {
            _loc1_ = entity.get(Timeline);
            _loc1_.playing = false;
         }
         _callback();
      }
   }
}

