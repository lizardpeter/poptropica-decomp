package game.data.specialAbility.character
{
   import ash.core.Entity;
   import engine.components.Display;
   import flash.display.DisplayObjectContainer;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.util.SkinUtils;
   
   public class LongShorts extends SpecialAbility
   {
      
      public function LongShorts()
      {
         super();
      }
      
      override public function init(node:SpecialAbilityNode) : void
      {
         var disp:Display = null;
         super.init(node);
         var container:DisplayObjectContainer = null;
         var pants:Entity = SkinUtils.getSkinPartEntity(node.entity,"overpants");
         if(pants)
         {
            disp = pants.get(Display);
            disp.displayObject.parent.setChildIndex(disp.displayObject,disp.displayObject.parent.numChildren - 4);
         }
         super.setActive(true);
      }
      
      override public function update(node:SpecialAbilityNode, time:Number) : void
      {
         super.setActive(true);
         var pants:Entity = SkinUtils.getSkinPartEntity(node.entity,"overpants");
         var disp:Display = pants.get(Display);
         disp.displayObject.parent.setChildIndex(disp.displayObject,disp.displayObject.parent.numChildren - 4);
      }
      
      override public function deactivate(node:SpecialAbilityNode) : void
      {
         super.setActive(false);
      }
   }
}

