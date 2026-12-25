package game.scenes.custom
{
   import ash.core.Entity;
   import flash.display.DisplayObjectContainer;
   
   public class AdLoseQuestPopup extends AdLosePopup
   {
      
      public function AdLoseQuestPopup()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         _gameType = "Quest";
         super.init(container);
      }
      
      override protected function closePopup(button:Entity) : void
      {
         returnToInterior();
      }
   }
}

