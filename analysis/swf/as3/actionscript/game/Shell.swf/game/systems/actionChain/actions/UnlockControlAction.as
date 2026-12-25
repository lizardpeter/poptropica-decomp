package game.systems.actionChain.actions
{
   import ash.core.Entity;
   import engine.group.Group;
   import game.components.motion.MotionControl;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.actionChain.ActionCommand;
   
   public class UnlockControlAction extends ActionCommand
   {
      
      public var unlockControl:Boolean;
      
      public function UnlockControlAction(param1:Entity, param2:Boolean = true)
      {
         super();
         this.entity = param1;
         this.unlockControl = param2;
      }
      
      override public function preExecute(param1:Function, param2:Group, param3:SpecialAbilityNode = null) : void
      {
         var _loc4_:MotionControl = null;
         if(unlockControl)
         {
            _loc4_ = entity.get(MotionControl);
            if(_loc4_)
            {
               _loc4_.lockInput = false;
               _loc4_.moveToTarget = false;
            }
         }
         else
         {
            _loc4_ = entity.get(MotionControl);
            if(_loc4_)
            {
               _loc4_.lockInput = true;
               _loc4_.moveToTarget = false;
            }
         }
         param1();
      }
   }
}

