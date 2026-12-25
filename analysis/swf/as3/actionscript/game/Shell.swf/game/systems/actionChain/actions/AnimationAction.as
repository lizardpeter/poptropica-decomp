package game.systems.actionChain.actions
{
   import ash.core.Entity;
   import engine.group.Group;
   import engine.util.Command;
   import game.components.entity.character.animation.RigAnimation;
   import game.data.animation.Animation;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.scene.template.CharacterGroup;
   import game.systems.actionChain.ActionCommand;
   import game.util.CharUtils;
   import game.util.DataUtils;
   
   public class AnimationAction extends ActionCommand
   {
      
      private var animationClass:Class;
      
      private var waitLabel:String;
      
      private var maxFrames:int;
      
      private var stopOnLabel:Boolean;
      
      private var fsmActive:Boolean;
      
      private var _charType:String;
      
      private var _callback:Function;
      
      private var _counter:int = 0;
      
      public function AnimationAction(param1:*, param2:Class, param3:String = "", param4:int = 0, param5:Boolean = true, param6:Boolean = false)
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
         this.animationClass = param2;
         this.waitLabel = param3;
         this.maxFrames = param4;
         this.stopOnLabel = param5;
         this.fsmActive = param6;
      }
      
      override public function preExecute(param1:Function, param2:Group, param3:SpecialAbilityNode = null) : void
      {
         var _loc5_:Vector.<Entity> = undefined;
         _callback = param1;
         _counter = 0;
         if(_charType)
         {
            _loc5_ = CharacterGroup(param2.getGroupById("characterGroup")).getNPCs(_charType);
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
            _counter = _counter + 1;
            CharUtils.setAnim(_loc4_,animationClass,false,maxFrames,0,false,fsmActive);
            CharUtils.getRigAnim(_loc4_).ended.add(Command.create(_animationEnded,_loc4_));
            if(DataUtils.validString(waitLabel))
            {
               CharUtils.getTimeline(_loc4_).labelReached.add(Command.create(_labelReached,_loc4_));
            }
         }
      }
      
      private function _labelReached(param1:String, param2:Entity) : void
      {
         if(param1 == waitLabel)
         {
            if(stopOnLabel)
            {
               (param2.get(RigAnimation) as RigAnimation).manualEnd = true;
            }
            else
            {
               _animationEnded(null,param2);
            }
         }
      }
      
      private function _animationEnded(param1:Animation = null, param2:Entity = null) : void
      {
         CharUtils.getRigAnim(param2).ended.remove(_animationEnded);
         CharUtils.getTimeline(param2).labelReached.remove(_labelReached);
         _counter = _counter - 1;
         if(_counter == 0)
         {
            _callback();
         }
      }
   }
}

