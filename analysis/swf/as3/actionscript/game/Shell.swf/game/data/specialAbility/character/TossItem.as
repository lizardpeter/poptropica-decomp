package game.data.specialAbility.character
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Spatial;
   import game.components.specialAbility.character.Toss;
   import game.data.animation.entity.character.Tossup;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.specialAbility.character.TossSystem;
   import game.util.CharUtils;
   
   public class TossItem extends SpecialAbility
   {
      
      private var objectEntity:Entity;
      
      public function TossItem()
      {
         super();
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         var tossSystem:TossSystem = null;
         var currentState:String = null;
         if(!super.group.getSystem(TossSystem))
         {
            tossSystem = new TossSystem();
            super.group.addSystem(tossSystem);
         }
         if(!super.data.isActive)
         {
            currentState = CharUtils.getStateType(entity);
            if(currentState == "stand" || currentState == "climb")
            {
               super.setActive(true);
               CharUtils.lockControls(super.entity,true,false);
               CharUtils.setAnim(super.entity,Tossup);
               CharUtils.getTimeline(super.entity).handleLabel("ending",completed);
               CharUtils.getTimeline(super.entity).handleLabel("trigger",doToss);
            }
         }
      }
      
      private function doToss() : void
      {
         var partEntity:Entity = CharUtils.getPart(super.entity,"item");
         var partspatial:Spatial = partEntity.get(Spatial);
         objectEntity = new Entity();
         objectEntity.add(new Display(partEntity.get(Display).displayObject));
         objectEntity.add(new Spatial(partspatial.x,partspatial.y));
         objectEntity.add(new Toss(partEntity,super.entity));
         super.group.addEntity(objectEntity);
      }
      
      private function completed() : void
      {
         super.setActive(false);
         CharUtils.stateDrivenOn(super.entity);
         CharUtils.lockControls(super.entity,false,false);
         objectEntity.remove(Toss);
      }
   }
}

