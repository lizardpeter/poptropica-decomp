package game.data.specialAbility.character.objects
{
   import ash.core.Entity;
   import engine.group.Group;
   import game.components.specialAbility.character.objects.FlowerGrow;
   import game.systems.specialAbility.character.objects.FlowerGrowSystem;
   
   public class Daisy
   {
      
      private var flowerGrow:FlowerGrowSystem;
      
      public function Daisy()
      {
         super();
      }
      
      public function init(group:Group, objectEntity:Entity) : void
      {
         if(!group.getSystem(FlowerGrowSystem))
         {
            flowerGrow = new FlowerGrowSystem();
            group.addSystem(flowerGrow);
         }
         objectEntity.add(new FlowerGrow());
      }
   }
}

