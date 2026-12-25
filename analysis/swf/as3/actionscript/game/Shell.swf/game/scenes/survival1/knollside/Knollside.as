package game.scenes.survival1.knollside
{
   import flash.display.DisplayObjectContainer;
   import game.scenes.survival1.Survival1Events;
   import game.scenes.survival1.shared.SurvivalScene;
   
   public class Knollside extends SurvivalScene
   {
      
      private var sur:Survival1Events;
      
      public function Knollside()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/survival1/knollside/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         sur = events as Survival1Events;
         if(shellApi.checkHasItem("wetKindling"))
         {
            removeEntity(getEntityById("wetKindling"));
         }
      }
   }
}

