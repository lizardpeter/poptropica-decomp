package game.scenes.hub.saloon
{
   import ash.core.Entity;
   import engine.components.Display;
   import flash.display.DisplayObjectContainer;
   import game.scene.template.PlatformerGameScene;
   import game.util.DisplayUtils;
   
   public class Saloon extends PlatformerGameScene
   {
      
      private var _bartender:Entity;
      
      public function Saloon()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/hub/saloon/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         _bartender = this.getEntityById("npc");
         DisplayUtils.moveToOverUnder(super._hitContainer["bar"],Display(_bartender.get(Display)).displayObject);
         shellApi.sceneManager.enableMultiplayer(false,false);
      }
   }
}

