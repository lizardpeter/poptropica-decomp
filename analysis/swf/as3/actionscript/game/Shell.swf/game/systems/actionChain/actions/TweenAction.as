package game.systems.actionChain.actions
{
   import com.greensock.TweenMax;
   import engine.group.Group;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.actionChain.ActionCommand;
   
   public class TweenAction extends ActionCommand
   {
      
      private var curTween:TweenMax;
      
      public function TweenAction(param1:TweenMax)
      {
         super();
         param1.pause();
         this.curTween = param1;
      }
      
      override public function preExecute(param1:Function, param2:Group, param3:SpecialAbilityNode = null) : void
      {
         curTween.vars.onComplete = param1;
         curTween.play();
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

