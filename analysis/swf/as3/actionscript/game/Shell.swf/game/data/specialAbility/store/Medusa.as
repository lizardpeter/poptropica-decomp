package game.data.specialAbility.store
{
   import ash.core.Entity;
   import game.components.entity.character.part.PartLayer;
   import game.components.specialAbility.character.Medusa;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.specialAbility.character.MedusaSystem;
   import game.util.CharUtils;
   
   public class Medusa extends SpecialAbility
   {
      
      private var medusaSystem:MedusaSystem;
      
      private var partEntity:Entity;
      
      public function Medusa()
      {
         super();
      }
      
      override public function init(node:SpecialAbilityNode) : void
      {
         super.init(node);
         if(!medusaSystem)
         {
            medusaSystem = new MedusaSystem();
            node.entity.group.addSystem(medusaSystem);
         }
         partEntity = CharUtils.getPart(node.entity,"marks");
         var partLayer:PartLayer = partEntity.get(PartLayer);
         partLayer.layer = 0;
         partEntity.add(new game.components.specialAbility.character.Medusa());
      }
      
      override public function deactivate(node:SpecialAbilityNode) : void
      {
         partEntity = CharUtils.getPart(node.entity,"marks");
         partEntity.remove(game.components.specialAbility.character.Medusa);
         var partLayer:PartLayer = partEntity.get(PartLayer);
         partLayer.layer = 16;
      }
   }
}

