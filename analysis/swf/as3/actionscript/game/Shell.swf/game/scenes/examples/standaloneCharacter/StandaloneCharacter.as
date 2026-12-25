package game.scenes.examples.standaloneCharacter
{
   import ash.core.Entity;
   import engine.components.Spatial;
   import engine.group.Scene;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.scene.template.CharacterGroup;
   import game.util.CharUtils;
   
   public class StandaloneCharacter extends Scene
   {
      
      public function StandaloneCharacter()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/examples/standaloneCharacter/";
         super.init(container);
         load();
      }
      
      override public function load() : void
      {
         super.shellApi.fileLoadComplete.addOnce(loaded);
         super.loadFiles(["npcs.xml","background.swf"]);
      }
      
      override public function loaded() : void
      {
         var background:MovieClip = super.groupContainer.addChild(super.getAsset("background.swf",true)) as MovieClip;
         background.width = super.shellApi.viewportWidth;
         background.height = super.shellApi.viewportHeight;
         var characterGroup:CharacterGroup = new CharacterGroup();
         characterGroup.setupScene(this,super.groupContainer,super.getData("npcs.xml"),allCharactersLoaded,false);
      }
      
      protected function allCharactersLoaded() : void
      {
         super.loaded();
         var npc:Entity = super.getEntityById("npc");
         Spatial(npc.get(Spatial)).x = super.shellApi.viewportWidth * 0.5;
         Spatial(npc.get(Spatial)).y = super.shellApi.viewportHeight * 0.5;
         CharUtils.setScale(npc,1);
      }
   }
}

