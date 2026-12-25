package game.data.specialAbility.character
{
   import ash.core.Entity;
   import engine.util.Command;
   import game.components.entity.character.part.item.ItemMotion;
   import game.data.animation.entity.character.Twirl;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.util.CharUtils;
   
   public class TwirlItem extends SpecialAbility
   {
      
      public var _animation:Class = Twirl;
      
      public var _animationWait:String;
      
      public var _spinSpeed:Number = 20;
      
      public var _spinNum:Number = 3;
      
      public var _spinForward:Boolean = true;
      
      private var _hadItemMotion:Boolean = false;
      
      private var _itemMotionPreviousState:String;
      
      public function TwirlItem()
      {
         super();
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         var partEntity:Entity = null;
         var itemMotion:ItemMotion = null;
         if(!super.data.isActive)
         {
            CharUtils.lockControls(entity,true,false);
            super.setActive(true);
            CharUtils.setAnim(entity,_animation);
            CharUtils.getTimeline(entity).handleLabel("ending",completed);
            partEntity = CharUtils.getPart(entity,"item");
            if(partEntity)
            {
               itemMotion = partEntity.get(ItemMotion);
               if(itemMotion != null)
               {
                  _hadItemMotion = true;
                  _itemMotionPreviousState = itemMotion.state;
               }
               else
               {
                  itemMotion = new ItemMotion();
                  partEntity.add(itemMotion);
               }
               if(!_animationWait)
               {
                  setSpin(itemMotion);
               }
               else
               {
                  CharUtils.getTimeline(entity).handleLabel(_animationWait,Command.create(setSpin,itemMotion));
               }
            }
         }
      }
      
      private function setSpin(itemMotion:ItemMotion) : void
      {
         itemMotion.state = "spin";
         itemMotion.setSpin(_spinNum,_spinSpeed,_spinForward);
      }
      
      private function completed() : void
      {
         var itemMotion:ItemMotion = null;
         super.setActive(false);
         var partEntity:Entity = CharUtils.getPart(super.entity,"item");
         if(partEntity)
         {
            itemMotion = partEntity.get(ItemMotion);
            if(_hadItemMotion)
            {
               itemMotion.state = _itemMotionPreviousState;
            }
            else
            {
               partEntity.remove(ItemMotion);
            }
         }
         CharUtils.stateDrivenOn(super.entity);
         CharUtils.lockControls(super.entity,false,false);
      }
   }
}

