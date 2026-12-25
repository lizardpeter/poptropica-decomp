package game.data.specialAbility.character
{
   import ash.core.Entity;
   import game.components.entity.character.part.SkinPart;
   import game.components.specialAbility.character.Medusa;
   import game.util.SkinUtils;
   
   public class TurnNpcToMedusa extends MessWithNpcPower
   {
      
      public function TurnNpcToMedusa()
      {
         super();
      }
      
      override protected function messWithNpc(npc:Entity) : void
      {
         var partEntity:Entity = SkinUtils.getSkinPartEntity(npc,"marks");
         var part:SkinPart = partEntity.get(SkinPart);
         if(part.value == "medusa")
         {
            partEntity.remove(Medusa);
            part.revertValue();
         }
         else
         {
            SkinUtils.setSkinPart(npc,"marks","medusa",false);
         }
         super.messWithNpc(npc);
      }
   }
}

