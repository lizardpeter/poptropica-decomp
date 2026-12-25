package game.scenes.lands.shared.monsters
{
   import ash.core.Entity;
   import engine.components.Interaction;
   import engine.util.Command;
   import game.components.scene.SceneInteraction;
   import game.data.character.CharacterData;
   import game.data.character.LookAspectData;
   import game.data.character.LookData;
   import game.scene.template.CharacterGroup;
   import game.scene.template.PlatformerGameScene;
   
   public class RealmsNpcBuilder
   {
      
      private var curScene:PlatformerGameScene;
      
      private var charGroup:CharacterGroup;
      
      public function RealmsNpcBuilder(scene:PlatformerGameScene)
      {
         super();
         this.curScene = scene;
         this.charGroup = this.curScene.getGroupById("characterGroup") as CharacterGroup;
      }
      
      public function loadMasterBuilder(onLoaded:Function) : Entity
      {
         var charData:CharacterData = new CharacterData();
         charData.init("masterBuilder",null,this.getMasterBuilderlook(),"left");
         charData.ignoreDepth = true;
         var charGroup:CharacterGroup = this.curScene.getGroupById("characterGroup") as CharacterGroup;
         return charGroup.createNpcFromData(charData,Command.create(this.masterBuilderLoaded,onLoaded));
      }
      
      private function masterBuilderLoaded(e:Entity, onLoaded:Function = null) : void
      {
         if(Boolean(onLoaded))
         {
            onLoaded(e);
         }
      }
      
      private function singleNpcLoaded() : void
      {
         var e:* = null;
         var monster:* = null;
         var life:* = null;
         var motionControl:* = null;
         e.remove(SceneInteraction);
         e.remove(Interaction);
         this.charGroup.addFSM(e);
      }
      
      private function getMasterBuilderlook() : LookData
      {
         var look:LookData = new LookData();
         look.id = "masterBuilder";
         look.applyAspect(new LookAspectData("skinColor",16506827));
         look.applyAspect(new LookAspectData("hairColor",15764268));
         look.applyAspect(new LookAspectData("mouth","astroGuard1"));
         look.applyAspect(new LookAspectData("marks","lands_builder"));
         look.applyAspect(new LookAspectData("facial","lands_builder"));
         look.applyAspect(new LookAspectData("hair","lands_builder"));
         look.applyAspect(new LookAspectData("shirt","lands_builder"));
         look.applyAspect(new LookAspectData("pants","biker"));
         look.applyAspect(new LookAspectData("pack","blueknight"));
         look.applyAspect(new LookAspectData("eyeState","squint"));
         return look;
      }
   }
}

