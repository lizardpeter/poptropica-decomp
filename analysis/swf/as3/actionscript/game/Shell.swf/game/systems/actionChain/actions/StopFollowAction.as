package game.systems.actionChain.actions
{
   import ash.core.Entity;
   import engine.group.Group;
   import game.components.entity.Sleep;
   import game.components.motion.Destination;
   import game.components.motion.MotionControl;
   import game.components.motion.TargetEntity;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.actionChain.ActionCommand;
   import game.util.MotionUtils;
   
   public class StopFollowAction extends ActionCommand
   {
      
      private var follower:Entity;
      
      private var unlockControl:Boolean;
      
      private var _restoreInputFollow:Boolean;
      
      private var _ignoreOffscreenSleep:Boolean = false;
      
      public function StopFollowAction(param1:Entity, param2:Boolean = false, param3:Boolean = false)
      {
         super();
         if(param2)
         {
            this._ignoreOffscreenSleep = true;
            this._restoreInputFollow = true;
         }
         this.follower = param1;
         this.unlockControl = param3;
      }
      
      override public function preExecute(param1:Function, param2:Group, param3:SpecialAbilityNode = null) : void
      {
         if(_restoreInputFollow)
         {
            MotionUtils.followInputEntity(follower,param2.shellApi.inputEntity,true);
         }
         else
         {
            follower.remove(TargetEntity);
         }
         follower.remove(Destination);
         var _loc5_:MotionControl = follower.get(MotionControl);
         if(_loc5_)
         {
            _loc5_.forceTarget = false;
            _loc5_.moveToTarget = false;
            _loc5_.lockInput = !unlockControl;
         }
         var _loc4_:Sleep = follower.get(Sleep);
         if(_loc4_)
         {
            _loc4_.ignoreOffscreenSleep = _ignoreOffscreenSleep;
         }
         param1();
      }
   }
}

