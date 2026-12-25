package game.data.specialAbility.islands.carnival
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.group.Scene;
   import flash.display.MovieClip;
   import game.components.specialAbility.character.FlashlightEffect;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.specialAbility.character.FlashlightEffectSystem;
   import game.util.EntityUtils;
   
   public class AddFlashlightEffect extends SpecialAbility
   {
      
      private var effectEntity:Entity;
      
      public function AddFlashlightEffect()
      {
         super();
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         var flashlightEffectOverlay:MovieClip = null;
         if(!super.data.isActive)
         {
            super.setActive(true);
            super.group.addSystem(new FlashlightEffectSystem(Scene(super.group)),92);
            flashlightEffectOverlay = new MovieClip();
            Scene(super.group).overlayContainer.addChildAt(flashlightEffectOverlay,0);
            effectEntity = EntityUtils.createSpatialEntity(super.group,flashlightEffectOverlay);
            effectEntity.add(new Id("flashlightEffectOverlay"));
            effectEntity.add(new FlashlightEffect(Display(effectEntity.get(Display)),150,0.8));
            Scene(super.group).overlayContainer.mouseEnabled = false;
            flashlightEffectOverlay.mouseEnabled = false;
            flashlightEffectOverlay.mouseChildren = false;
         }
      }
      
      override public function deactivate(node:SpecialAbilityNode) : void
      {
         if(effectEntity)
         {
            super.group.removeEntity(effectEntity);
         }
         super.setActive(false);
      }
   }
}

