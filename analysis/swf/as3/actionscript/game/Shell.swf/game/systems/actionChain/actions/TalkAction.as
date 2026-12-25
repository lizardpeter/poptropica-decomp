package game.systems.actionChain.actions
{
   import ash.core.Entity;
   import engine.group.Group;
   import engine.util.Command;
   import game.components.entity.Dialog;
   import game.data.scene.characterDialog.DialogData;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.actionChain.ActionCommand;
   
   public class TalkAction extends ActionCommand
   {
      
      private var say_id:String;
      
      private var directSay:Boolean;
      
      private var end_id:String;
      
      private var _sayArray:Array = [];
      
      public function TalkAction(param1:Entity, param2:String, param3:Boolean = false, param4:String = null)
      {
         super();
         entity = param1;
         this.say_id = param2;
         this.directSay = param3;
         this.end_id = param4;
         if(!this.end_id)
         {
            this.end_id = param2;
         }
         if(param3)
         {
            _sayArray = param2.split("|");
         }
      }
      
      override public function preExecute(param1:Function, param2:Group, param3:SpecialAbilityNode = null) : void
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc4_:Dialog = entity.get(Dialog);
         if(_loc4_ == null)
         {
            param1();
            return;
         }
         if(!directSay)
         {
            _loc4_.sayById(say_id);
         }
         else
         {
            _loc5_ = int(_sayArray.length);
            if(_loc5_ == 1)
            {
               _loc4_.say(say_id);
            }
            else
            {
               _loc6_ = Math.floor(_loc5_ * Math.random());
               _loc4_.say(_sayArray[_loc6_]);
            }
         }
         _loc4_.complete.add(Command.create(dialogCompleted,param1));
      }
      
      private function dialogCompleted(param1:DialogData, param2:Function) : void
      {
         if(param1.id == end_id || param1.event == end_id)
         {
            entity.get(Dialog).complete.remove(dialogCompleted);
            param2();
         }
      }
   }
}

