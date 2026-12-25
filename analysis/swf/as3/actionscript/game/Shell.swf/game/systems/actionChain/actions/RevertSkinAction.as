package game.systems.actionChain.actions
{
   import ash.core.Entity;
   import engine.group.Group;
   import game.components.entity.character.Skin;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.scene.template.CharacterGroup;
   import game.systems.actionChain.ActionCommand;
   
   public class RevertSkinAction extends ActionCommand
   {
      
      private var charType:String;
      
      public function RevertSkinAction(param1:*)
      {
         super();
         if(param1 is Entity)
         {
            this.entity = param1;
         }
         else if(param1 is String)
         {
            charType = param1;
         }
      }
      
      override public function preExecute(param1:Function, param2:Group, param3:SpecialAbilityNode = null) : void
      {
         var _loc6_:Vector.<Entity> = undefined;
         var _loc5_:Skin = null;
         if(charType)
         {
            _loc6_ = CharacterGroup(param2.getGroupById("characterGroup")).getNPCs(charType);
         }
         else
         {
            if(!entity)
            {
               param1();
               return;
            }
            _loc6_ = new <Entity>[entity];
         }
         for each(var _loc4_:Entity in _loc6_)
         {
            _loc5_ = _loc4_.get(Skin);
            if(_loc5_)
            {
               _loc5_.revertAll();
            }
         }
         param1();
      }
   }
}

