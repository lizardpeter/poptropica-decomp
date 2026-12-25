package game.systems.actionChain.actions
{
   import ash.core.Entity;
   import engine.group.Group;
   import flash.geom.Point;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.actionChain.ActionCommand;
   import game.util.CharUtils;
   
   public class FollowAction extends ActionCommand
   {
      
      private var follower:Entity;
      
      private var leader:Entity;
      
      private var minDist:Point;
      
      public function FollowAction(param1:Entity, param2:Entity, param3:Point = null)
      {
         super();
         this.follower = param1;
         this.leader = param2;
         this.minDist = param3;
      }
      
      override public function preExecute(param1:Function, param2:Group, param3:SpecialAbilityNode = null) : void
      {
         CharUtils.followEntity(follower,leader,minDist);
         param1();
      }
   }
}

