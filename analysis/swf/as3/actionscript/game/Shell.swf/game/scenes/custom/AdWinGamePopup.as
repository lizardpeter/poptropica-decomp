package game.scenes.custom
{
   import flash.display.DisplayObjectContainer;
   
   public class AdWinGamePopup extends AdWinPopup
   {
      
      public function AdWinGamePopup()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         _gameType = "Game";
         super.init(container);
      }
   }
}

