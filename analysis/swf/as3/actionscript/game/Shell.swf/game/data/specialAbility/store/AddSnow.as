package game.data.specialAbility.store
{
   import ash.core.Entity;
   import engine.components.Display;
   import flash.display.DisplayObjectContainer;
   import game.creators.entity.EmitterCreator;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.particles.emitter.specialAbility.Snow;
   import org.flintparticles.twoD.emitters.Emitter2D;
   
   public class AddSnow extends SpecialAbility
   {
      
      private var emitterEntity:Entity;
      
      private var emitter:Object;
      
      private var snow:Snow;
      
      public function AddSnow()
      {
         super();
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         var renderer:* = null;
         emitter = new Snow(super.shellApi.sceneManager.currentScene.sceneData.bounds.width,super.shellApi.sceneManager.currentScene.sceneData.bounds.height);
         emitter.init();
         var container:DisplayObjectContainer = super.entity.get(Display).container;
         emitterEntity = EmitterCreator.create(super.group,container,emitter as Emitter2D,0,0);
      }
      
      override public function deactivate(node:SpecialAbilityNode) : void
      {
         super.group.removeEntity(emitterEntity);
      }
      
      override public function removeSpecial(node:SpecialAbilityNode) : void
      {
         deactivate(node);
         super.removeSpecial(node);
      }
   }
}

