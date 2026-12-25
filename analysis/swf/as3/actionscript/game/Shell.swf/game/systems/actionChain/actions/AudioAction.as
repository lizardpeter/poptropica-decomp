package game.systems.actionChain.actions
{
   import ash.core.Entity;
   import engine.group.Group;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.actionChain.ActionCommand;
   import game.util.AudioUtils;
   
   public class AudioAction extends ActionCommand
   {
      
      private var target:Entity;
      
      private var soundUrl:String;
      
      private var radius:Number;
      
      private var minVolume:Number;
      
      private var maxVolume:Number;
      
      private var ease:Function;
      
      private var loop:Boolean;
      
      private var group:Group;
      
      public function AudioAction(param1:Entity, param2:String, param3:Number = 500, param4:Number = 0, param5:Number = 1, param6:Function = null, param7:Boolean = false)
      {
         super();
         this.target = param1;
         this.soundUrl = param2;
         this.radius = param3;
         this.minVolume = param4;
         this.maxVolume = param5;
         this.ease = param6;
         this.loop = param7;
      }
      
      override public function preExecute(param1:Function, param2:Group, param3:SpecialAbilityNode = null) : void
      {
         var _loc4_:Array = null;
         this.group = param2;
         if(soundUrl.indexOf(",") != -1)
         {
            _loc4_ = soundUrl.split(",");
            soundUrl = _loc4_[Math.floor(_loc4_.length * Math.random())];
         }
         if(radius == 0)
         {
            AudioUtils.play(param2,soundUrl,maxVolume,loop,null,null,maxVolume);
         }
         else
         {
            AudioUtils.playSoundFromEntity(target,soundUrl,radius,minVolume,maxVolume,ease,loop);
         }
         if(Boolean(param1))
         {
            param1();
         }
      }
      
      override public function cancel() : void
      {
         AudioUtils.stop(group,soundUrl);
      }
   }
}

