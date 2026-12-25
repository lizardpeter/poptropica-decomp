package game.systems.actionChain.actions
{
   import ash.core.Entity;
   import engine.group.Group;
   import game.components.entity.VariableTimeline;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.actionChain.ActionCommand;
   
   public class VariableTimelineAction extends ActionCommand
   {
      
      private var startLabel:String;
      
      private var waitLabel:String;
      
      public var stopAtLabel:Boolean = true;
      
      private var _callback:Function;
      
      public var waitEnd:Boolean = false;
      
      public function VariableTimelineAction(param1:Entity, param2:String = null, param3:String = "ending")
      {
         super();
         super.entity = param1;
         this.startLabel = param2;
         this.waitLabel = param3;
      }
      
      override public function preExecute(param1:Function, param2:Group, param3:SpecialAbilityNode = null) : void
      {
         var _loc4_:VariableTimeline = super.entity.get(VariableTimeline) as VariableTimeline;
         if(this.startLabel != null)
         {
            _loc4_.gotoAndPlay(this.startLabel);
         }
         else
         {
            _loc4_.playing = true;
         }
         if(this.waitLabel != null)
         {
            this._callback = param1;
            _loc4_.handleLabel(this.waitLabel,this.onLabel,true);
         }
         else if(this.waitEnd)
         {
            _loc4_.onTimelineEnd.addOnce(this.onLabel);
         }
         else
         {
            param1();
         }
      }
      
      private function onLabel(param1:Entity, param2:VariableTimeline) : void
      {
         if(this.stopAtLabel)
         {
            param2.playing = false;
         }
         this._callback();
      }
   }
}

