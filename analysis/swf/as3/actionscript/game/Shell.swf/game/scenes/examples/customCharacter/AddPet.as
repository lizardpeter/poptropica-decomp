package game.scenes.examples.customCharacter
{
   import ash.core.Entity;
   import engine.components.Spatial;
   import flash.display.MovieClip;
   import game.components.entity.character.CharacterMotionControl;
   import game.components.motion.TargetEntity;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.scene.template.PlatformerGameScene;
   
   public class AddPet extends SpecialAbility
   {
      
      private var _pet:Entity;
      
      public function AddPet()
      {
         super();
      }
      
      override public function deactivate(node:SpecialAbilityNode) : void
      {
         if(_pet)
         {
            super.group.removeEntity(_pet);
            _pet = null;
            super.setActive(false);
         }
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         var spatial:Spatial = null;
         if(super.data.isActive)
         {
            deactivate(node);
         }
         else
         {
            super.setActive(true);
            spatial = super.entity.get(Spatial);
            createCustomCharacter(spatial.x,spatial.y,"playerPet");
         }
      }
      
      private function createCustomCharacter(x:Number, y:Number, id:String = null, target:Spatial = null) : void
      {
         super.shellApi.loadFile(super.shellApi.assetPrefix + super.data.params.getParamId("assetPath").value,customCharacterLoaded,x,y,id,target);
      }
      
      private function customCharacterLoaded(clip:MovieClip, x:Number, y:Number, id:String = null, target:Spatial = null) : void
      {
         var customCharacterCreator:CustomCharacterCreator = null;
         var targetEntity:TargetEntity = null;
         var motionControl:CharacterMotionControl = null;
         var scene:PlatformerGameScene = super.group as PlatformerGameScene;
         if(scene != null)
         {
            customCharacterCreator = new CustomCharacterCreator();
            _pet = customCharacterCreator.create(scene,scene.hitContainer,clip,x,y,target,false,id,null,true);
            scene.addEntity(_pet);
            targetEntity = _pet.get(TargetEntity);
            targetEntity.target = super.entity.get(Spatial);
            motionControl = _pet.get(CharacterMotionControl);
            motionControl.inputDeadzoneX = 150;
            motionControl.inputDeadzoneY = 100;
         }
      }
   }
}

