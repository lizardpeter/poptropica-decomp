package game.systems.actionChain.actions
{
   import ash.core.Entity;
   import com.greensock.TweenMax;
   import engine.group.Group;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.actionChain.ActionCommand;
   import game.util.TweenUtils;
   
   public class TweenEntityAction extends ActionCommand
   {
      
      private var curTween:TweenMax;
      
      private var entity:Entity;
      
      private var component:Class;
      
      private var duration:Number;
      
      private var vars:Object;
      
      private var name:String;
      
      private var delay:Number;
      
      public function TweenEntityAction(param1:Entity, param2:Class, param3:Number, param4:Object, param5:String = "", param6:Number = 0)
      {
         super();
         this.entity = param1;
         this.component = param2;
         this.duration = param3;
         this.vars = param4;
         this.name = param5;
         this.delay = param6;
      }
      
      override public function preExecute(param1:Function, param2:Group, param3:SpecialAbilityNode = null) : void
      {
         curTween = TweenUtils.entityTo(entity,component,duration,vars,name,delay);
         curTween.vars.onComplete = param1;
      }
      
      override public function cancel() : void
      {
         if(this.curTween)
         {
            this.curTween.kill();
         }
      }
   }
}

