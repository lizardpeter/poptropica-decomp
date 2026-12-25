package game.systems.actionChain.actions
{
   import ash.core.Entity;
   import engine.group.Group;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.scene.template.CharacterGroup;
   import game.systems.actionChain.ActionCommand;
   import game.util.CharUtils;
   
   public class SetScaleAction extends ActionCommand
   {
      
      private var scale:Number = 0.18;
      
      private var _charType:String;
      
      public function SetScaleAction(param1:*, param2:Number = 0.18)
      {
         super();
         if(param1 is Entity)
         {
            this.entity = param1;
         }
         else if(param1 is String)
         {
            _charType = param1;
         }
         this.scale = param2;
      }
      
      override public function preExecute(param1:Function, param2:Group, param3:SpecialAbilityNode = null) : void
      {
         var _loc5_:Vector.<Entity> = undefined;
         if(_charType)
         {
            if(_charType == "[entity]")
            {
               _loc5_ = new <Entity>[param3.entity];
            }
            else
            {
               _loc5_ = CharacterGroup(param2.getGroupById("characterGroup")).getNPCs(_charType);
            }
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
            CharUtils.setScale(_loc4_,scale);
         }
         param1();
      }
      
      override public function revert(param1:Group) : void
      {
         if(entity)
         {
            CharUtils.setScale(entity,0.36);
         }
      }
   }
}

