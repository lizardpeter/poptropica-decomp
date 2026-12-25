package game.scenes.custom
{
   import flash.display.DisplayObjectContainer;
   
   public class AdLoseGamePopup extends AdLosePopup
   {
      
      public function AdLoseGamePopup()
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

