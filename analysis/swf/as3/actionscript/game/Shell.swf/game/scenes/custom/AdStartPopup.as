package game.scenes.custom
{
   import ash.core.Entity;
   import flash.display.DisplayObjectContainer;
   
   public class AdStartPopup extends AdBasePopup
   {
      
      public function AdStartPopup()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         _popupType = "Start";
         super.init(container);
      }
      
      override protected function setupPopup() : void
      {
         setupButton(super.screen["startButton"],startGame);
      }
      
      protected function startGame(button:Entity) : void
      {
         playGame();
      }
   }
}

