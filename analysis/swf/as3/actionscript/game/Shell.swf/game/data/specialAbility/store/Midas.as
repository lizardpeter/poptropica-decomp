package game.data.specialAbility.store
{
   import ash.core.Entity;
   import flash.filters.GlowFilter;
   import game.components.render.DisplayFilter;
   import game.data.specialAbility.character.MessWithNpcPower;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.render.DisplayFilterSystem;
   
   public class Midas extends MessWithNpcPower
   {
      
      public function Midas()
      {
         super();
      }
      
      override public function init(node:SpecialAbilityNode) : void
      {
         super.init(node);
         node.entity.group.addSystem(new DisplayFilterSystem());
      }
      
      override protected function messWithNpc(npc:Entity) : void
      {
         var filter:DisplayFilter = null;
         if(!npc.get(DisplayFilter))
         {
            filter = new DisplayFilter();
            filter.inflate.setTo(20,20);
            filter.filters.push(new GlowFilter(16239159,1,100,100,1.2,1,true));
            filter.filters.push(new GlowFilter(16239159,1,20,20,1));
            filter.filters.push(new GlowFilter(16708035,1,6,6,4,1,true));
            npc.add(filter);
         }
         super.messWithNpc(npc);
      }
   }
}

