package game.systems.actionChain.actions
{
   import ash.core.Entity;
   import engine.group.Group;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.scene.template.CharacterGroup;
   import game.systems.actionChain.ActionCommand;
   import game.util.SkinUtils;
   
   public class HideSkinAction extends ActionCommand
   {
      
      private var charType:String;
      
      private var partType:String;
      
      public function HideSkinAction(param1:*, param2:String)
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
         this.partType = param2;
      }
      
      override public function preExecute(param1:Function, param2:Group, param3:SpecialAbilityNode = null) : void
      {
         var _loc5_:Vector.<Entity> = undefined;
         if(charType)
         {
            _loc5_ = CharacterGroup(param2.getGroupById("characterGroup")).getNPCs(charType);
         }
         else
         {
            if(!entity)
            {
               param1();
               return;
            }
            _loc5_ = new <Entity>[entity];
         }
         for each(var _loc4_:Entity in _loc5_)
         {
            SkinUtils.hideSkinParts(_loc4_,new Array(partType));
         }
         param1();
      }
   }
}

