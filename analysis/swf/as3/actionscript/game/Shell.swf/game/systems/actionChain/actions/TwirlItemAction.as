package game.systems.actionChain.actions
{
   import ash.core.Entity;
   import engine.components.Spatial;
   import engine.group.Group;
   import game.components.entity.character.part.item.ItemMotion;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.actionChain.ActionCommand;
   import game.util.CharUtils;
   
   public class TwirlItemAction extends ActionCommand
   {
      
      private var animClass:Class;
      
      private var speed:Number;
      
      private var acceleration:Number;
      
      private var reverseAtTrigger:Boolean;
      
      private var reverseRotation:Number;
      
      private var reverseAccel:Number;
      
      private var _hadItemMotion:Boolean = false;
      
      private var _partEntity:Entity;
      
      private var _partSpatial:Spatial;
      
      private var _callback:Function;
      
      public function TwirlItemAction(param1:Entity, param2:Class, param3:Number = 10, param4:Number = 0.1, param5:Boolean = true, param6:Number = 120, param7:Number = -1)
      {
         super();
         entity = param1;
         this.animClass = param2;
         this.speed = param3;
         this.acceleration = param4;
         this.reverseAtTrigger = param5;
         this.reverseRotation = param6;
         this.reverseAccel = param7;
      }
      
      override public function preExecute(param1:Function, param2:Group, param3:SpecialAbilityNode = null) : void
      {
         _callback = param1;
         _partEntity = CharUtils.getPart(entity,"item");
         if(_partEntity)
         {
            this.update = this.twirlItem;
            if(_partEntity.get(ItemMotion))
            {
               _hadItemMotion = true;
               _partEntity.remove(ItemMotion);
            }
            _partSpatial = _partEntity.get(Spatial);
         }
         CharUtils.lockControls(entity,true,false);
         CharUtils.setAnim(entity,animClass);
         if(reverseAtTrigger)
         {
            CharUtils.getTimeline(entity).handleLabel("trigger",reverseSpin);
         }
         CharUtils.getTimeline(entity).handleLabel("ending",endAnim);
      }
      
      public function twirlItem(param1:Number) : void
      {
         speed += acceleration;
         if(reverseAtTrigger || speed > 0)
         {
            _partSpatial.rotation -= speed;
         }
      }
      
      private function reverseSpin() : void
      {
         if(_partSpatial)
         {
            _partSpatial.rotation = reverseRotation;
            acceleration = reverseAccel;
         }
      }
      
      private function endAnim() : void
      {
         if(_partEntity && _hadItemMotion)
         {
            _partEntity.add(new ItemMotion());
         }
         CharUtils.stateDrivenOn(entity);
         CharUtils.lockControls(entity,false,false);
         this.update = null;
         _callback();
      }
   }
}

