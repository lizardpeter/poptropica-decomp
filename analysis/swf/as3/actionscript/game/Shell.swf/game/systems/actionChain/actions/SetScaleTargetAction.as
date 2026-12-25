package game.systems.actionChain.actions
{
   import ash.core.Component;
   import ash.core.Entity;
   import engine.group.Group;
   import game.components.motion.ScaleTarget;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.actionChain.ActionCommand;
   import game.systems.motion.ScaleSystem;
   import game.util.CharUtils;
   
   public class SetScaleTargetAction extends ActionCommand
   {
      
      public var scaleTarget:Number = 0.18;
      
      public function SetScaleTargetAction(param1:Entity, param2:Number = 0.18)
      {
         super();
         this.entity = param1;
         this.scaleTarget = param2;
      }
      
      override public function preExecute(param1:Function, param2:Group, param3:SpecialAbilityNode = null) : void
      {
         var _loc4_:Component = null;
         if(!param2.hasSystem(ScaleSystem))
         {
            param2.addSystem(new ScaleSystem());
         }
         if(!entity.has(ScaleTarget))
         {
            _loc4_ = new ScaleTarget(scaleTarget);
            entity.add(_loc4_);
         }
         else
         {
            entity.get(ScaleTarget).target = scaleTarget;
         }
         param1();
      }
      
      override public function revert(param1:Group) : void
      {
         if(entity)
         {
            entity.remove(ScaleTarget);
            CharUtils.setScale(entity,0.36);
         }
      }
   }
}

