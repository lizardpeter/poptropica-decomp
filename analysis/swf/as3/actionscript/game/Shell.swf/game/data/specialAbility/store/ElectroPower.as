package game.data.specialAbility.store
{
   import flash.filters.GlowFilter;
   import game.components.render.DisplayFilter;
   import game.components.specialAbility.Sparks;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.render.DisplayFilterSystem;
   import game.systems.specialAbility.character.SparksSystem;
   
   public class ElectroPower extends SpecialAbility
   {
      
      public var _color:uint = 0;
      
      public function ElectroPower()
      {
         super();
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         var sparks:Sparks = null;
         var filter:DisplayFilter = null;
         if(!super.data.isActive)
         {
            node.entity.group.addSystem(new SparksSystem());
            node.entity.group.addSystem(new DisplayFilterSystem());
            this.data.isActive = true;
            sparks = new Sparks();
            sparks.bounds.setTo(-60,-200,120,350);
            node.entity.add(sparks);
            filter = new DisplayFilter();
            filter.filters.push(new GlowFilter(_color,1,100,100,1,1,true));
            filter.filters.push(new GlowFilter(_color,1,20,20,1,1));
            filter.filters.push(new GlowFilter(_color,1,8,8,1,1,true));
            filter.inflate.setTo(20,20);
            node.entity.add(filter);
         }
      }
      
      override public function deactivate(node:SpecialAbilityNode) : void
      {
         node.entity.remove(Sparks);
         node.entity.remove(DisplayFilter);
      }
   }
}

