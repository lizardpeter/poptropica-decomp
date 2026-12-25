package game.systems.actionChain.actions
{
   import ash.core.Entity;
   import engine.group.Group;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.actionChain.ActionCommand;
   import game.util.AudioUtils;
   
   public class StopAudioAction extends ActionCommand
   {
      
      private var target:Entity;
      
      private var soundUrl:String;
      
      private var group:Group;
      
      private var audioId:String;
      
      public function StopAudioAction(param1:Entity, param2:String, param3:String = null)
      {
         super();
         this.target = param1;
         this.soundUrl = param2;
         this.audioId = param3;
      }
      
      override public function preExecute(param1:Function, param2:Group, param3:SpecialAbilityNode = null) : void
      {
         this.group = param2;
         AudioUtils.stop(param2,soundUrl,audioId);
         if(Boolean(param1))
         {
            param1();
         }
      }
   }
}

