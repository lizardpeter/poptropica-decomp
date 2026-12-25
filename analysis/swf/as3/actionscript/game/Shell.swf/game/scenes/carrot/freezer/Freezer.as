package game.scenes.carrot.freezer
{
   import ash.core.Entity;
   import engine.group.TransportGroup;
   import flash.display.DisplayObjectContainer;
   import game.components.render.Reflection;
   import game.components.scene.Cold;
   import game.components.scene.SceneInteraction;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.carrot.CarrotEvents;
   
   public class Freezer extends PlatformerGameScene
   {
      
      private var _events:CarrotEvents;
      
      private var _securityConsole:SecurityConsole;
      
      public function Freezer()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/carrot/freezer/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
         _events = super.events as CarrotEvents;
      }
      
      override public function loaded() : void
      {
         var _transportGroup:TransportGroup = null;
         SceneInteraction(super.getEntityById("interaction1").get(SceneInteraction)).reached.add(sceneInteractionTriggered);
         super.loaded();
         if(super.shellApi.checkEvent("teleport"))
         {
            _transportGroup = super.addChildGroup(new TransportGroup()) as TransportGroup;
            _transportGroup.transportIn(player);
            super.shellApi.eventTriggered.add(onEventTriggered);
         }
         else
         {
            super.player.add(new Cold());
         }
         this.setupReflection();
      }
      
      private function onEventTriggered(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         if(event == "teleport_finished")
         {
            super.player.add(new Cold());
         }
      }
      
      private function setupReflection() : void
      {
         this.player.add(new Reflection());
      }
      
      private function sceneInteractionTriggered(character:Entity, interaction:Entity) : void
      {
         super.shellApi.triggerEvent("security_open_close");
         _securityConsole = super.addChildGroup(new SecurityConsole(super.overlayContainer)) as SecurityConsole;
      }
   }
}

