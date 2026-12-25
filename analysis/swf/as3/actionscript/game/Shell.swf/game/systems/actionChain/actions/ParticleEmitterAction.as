package game.systems.actionChain.actions
{
   import ash.core.Entity;
   import engine.components.Spatial;
   import engine.group.Group;
   import flash.display.DisplayObjectContainer;
   import game.creators.entity.EmitterCreator;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.actionChain.ActionCommand;
   import game.util.ClassUtils;
   
   public class ParticleEmitterAction extends ActionCommand
   {
      
      private var emitter:Class;
      
      private var container:DisplayObjectContainer;
      
      private var parent:Entity;
      
      private var follow:Spatial;
      
      private var args:Array;
      
      private var _id:String;
      
      public function ParticleEmitterAction(param1:Class, param2:DisplayObjectContainer, param3:Entity = null, param4:Entity = null, param5:Array = null)
      {
         super();
         _id = ClassUtils.getNameByObject(param1);
         _id = _id.substr(_id.indexOf("::") + 2);
         this.emitter = param1;
         this.container = param2;
         this.parent = param3;
         this.follow = param4.get(Spatial);
         this.args = param5;
      }
      
      override public function preExecute(param1:Function, param2:Group, param3:SpecialAbilityNode = null) : void
      {
         var _loc4_:Class = new emitter();
         if(args)
         {
            _loc4_.init.apply(null,this.args);
         }
         else
         {
            _loc4_.init();
         }
         EmitterCreator.create(param2,container,_loc4_,0,0,parent,_id,follow,true);
      }
      
      override public function revert(param1:Group) : void
      {
         var _loc2_:Entity = param1.getEntityById(_id);
         if(_loc2_)
         {
            param1.removeEntity(_loc2_);
         }
      }
   }
}

