package game.systems.actionChain.actions
{
   import ash.core.Entity;
   import engine.group.Group;
   import game.components.entity.character.part.MetaPart;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.actionChain.ActionCommand;
   import game.util.CharUtils;
   
   public class ActivateSpecialOnPart extends ActionCommand
   {
      
      private var _part:Entity;
      
      public function ActivateSpecialOnPart(param1:Entity, param2:String)
      {
         super();
         _part = CharUtils.getPart(param1,param2);
      }
      
      override public function preExecute(param1:Function, param2:Group, param3:SpecialAbilityNode = null) : void
      {
         var _loc4_:MetaPart = null;
         if(_part)
         {
            _loc4_ = _part.get(MetaPart);
            if(_loc4_)
            {
               if(_loc4_.currentData.special.specialAbility)
               {
                  _loc4_.currentData.special.specialAbility.activate(param3);
                  param1();
                  return;
               }
            }
         }
         trace("ActivateSpecialOnPart:: Couldn\'t find a part or special ability, therefore no action");
         param1();
      }
   }
}

