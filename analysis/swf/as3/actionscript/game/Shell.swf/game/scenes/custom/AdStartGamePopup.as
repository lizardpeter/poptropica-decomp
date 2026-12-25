package game.scenes.custom
{
   import flash.display.DisplayObjectContainer;
   
   public class AdStartGamePopup extends AdStartPopup
   {
      
      public function AdStartGamePopup()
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

