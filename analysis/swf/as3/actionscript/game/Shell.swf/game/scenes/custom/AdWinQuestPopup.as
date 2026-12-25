package game.scenes.custom
{
   import ash.core.Entity;
   import flash.display.DisplayObjectContainer;
   
   public class AdWinQuestPopup extends AdWinPopup
   {
      
      public function AdWinQuestPopup()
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
         super.shellApi.triggerEvent("WonAdQuest",false,false);
         returnToInterior();
      }
   }
}

